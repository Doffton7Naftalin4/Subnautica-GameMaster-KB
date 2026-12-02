#!/usr/bin/env python3
"""Analyze a 1024x1024 Subnautica biome raster and export geometry/adjacency JSON.

Example:
  python biome_raster_analyzer.py biomeMap.bin biomes.csv --out biome_geometry.json

The tool deliberately reports grid coordinates unless a verified world origin and
axis orientation are supplied. It never guesses world X/Z offsets.
"""
from __future__ import annotations

import argparse
import csv
import json
from collections import Counter, defaultdict, deque
from pathlib import Path


def load_mapping(path: Path) -> dict[int, str]:
    mapping: dict[int, str] = {}
    with path.open("r", encoding="utf-8-sig", newline="") as f:
        rows = list(csv.reader(f))
    for row in rows:
        if len(row) < 2:
            continue
        # Accept either code,name or name,code; skip headers and malformed rows.
        a, b = row[0].strip(), row[1].strip()
        if a.isdigit():
            mapping[int(a)] = b
        elif b.isdigit():
            mapping[int(b)] = a
    if not mapping:
        raise ValueError("No numeric biome-code/name pairs found in mapping CSV")
    return mapping


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("raster", type=Path, help="Raw one-byte-per-cell biome raster")
    ap.add_argument("mapping", type=Path, help="CSV mapping biome byte codes to names")
    ap.add_argument("--out", type=Path, default=Path("biome_geometry.json"))
    ap.add_argument("--width", type=int, default=1024)
    ap.add_argument("--height", type=int, default=1024)
    ap.add_argument("--cell-m", type=float, default=4.0)
    ap.add_argument("--game", default="unknown")
    args = ap.parse_args()

    raw = args.raster.read_bytes()
    expected = args.width * args.height
    if len(raw) != expected:
        raise SystemExit(f"Raster size mismatch: got {len(raw)} bytes, expected {expected}")
    mapping = load_mapping(args.mapping)
    grid = [raw[y * args.width:(y + 1) * args.width] for y in range(args.height)]
    counts = Counter(raw)
    names = {code: mapping.get(code, f"unknown_code_{code}") for code in counts}

    # 4-neighbour boundary lengths. Every unlike horizontal/vertical pair
    # contributes one cell edge; each unordered pair is counted once.
    shared_edges: Counter[tuple[int, int]] = Counter()
    diagonal_candidates: set[tuple[int, int]] = set()
    for y in range(args.height):
        for x in range(args.width):
            a = grid[y][x]
            if x + 1 < args.width:
                b = grid[y][x + 1]
                if a != b:
                    shared_edges[tuple(sorted((a, b)))] += 1
            if y + 1 < args.height:
                b = grid[y + 1][x]
                if a != b:
                    shared_edges[tuple(sorted((a, b)))] += 1
            if x + 1 < args.width and y + 1 < args.height:
                for b in (grid[y][x + 1], grid[y + 1][x], grid[y + 1][x + 1]):
                    if a != b:
                        diagonal_candidates.add(tuple(sorted((a, b))))

    # Bounding boxes and 4-connected components per class.
    seen = bytearray(expected)
    boxes: dict[int, list[int]] = {}
    component_counts: Counter[int] = Counter()
    for y in range(args.height):
        for x in range(args.width):
            code = grid[y][x]
            if code not in boxes:
                boxes[code] = [x, x, y, y]
            else:
                box = boxes[code]
                box[0] = min(box[0], x)
                box[1] = max(box[1], x)
                box[2] = min(box[2], y)
                box[3] = max(box[3], y)
            idx = y * args.width + x
            if seen[idx] or code not in counts:
                continue
            component_counts[code] += 1
            seen[idx] = 1
            q = deque([idx])
            while q:
                p = q.popleft()
                py, px = divmod(p, args.width)
                for nx, ny in ((px-1,py),(px+1,py),(px,py-1),(px,py+1)):
                    if 0 <= nx < args.width and 0 <= ny < args.height:
                        ni = ny * args.width + nx
                        if not seen[ni] and grid[ny][nx] == code:
                            seen[ni] = 1
                            q.append(ni)

    cell_area = args.cell_m * args.cell_m
    biomes = []
    for code, count in sorted(counts.items()):
        x0, x1, y0, y1 = boxes[code]
        biomes.append({
            "class_code": code,
            "name": names[code],
            "cells": count,
            "area_m2": count * cell_area,
            "area_km2": count * cell_area / 1_000_000,
            "component_count_4_connected": component_counts[code],
            "grid_bbox_cells": {"min_column": x0, "max_column": x1,
                                "min_row": y0, "max_row": y1},
            "bbox_size_m": {
                "column_span": (x1 - x0 + 1) * args.cell_m,
                "row_span": (y1 - y0 + 1) * args.cell_m
            }
        })

    boundaries = []
    for (a, b), edges in sorted(shared_edges.items()):
        boundaries.append({
            "a": names[a], "b": names[b],
            "shared_edge_cells": edges,
            "shared_boundary_length_m": edges * args.cell_m,
            "relation": "shared_surface_boundary",
            "confidence": "verified_raster_4_connectivity"
        })
    diagonal_contacts = diagonal_candidates - set(shared_edges.keys())
    diagonals = [
        {"a": names[a], "b": names[b], "relation": "diagonal_contact_only",
         "confidence": "verified_raster_8_connectivity"}
        for a, b in sorted(diagonal_contacts)
    ]

    result = {
        "game": args.game,
        "raster": str(args.raster),
        "mapping": str(args.mapping),
        "grid": {"width": args.width, "height": args.height,
                 "cell_size_m": args.cell_m, "cell_area_m2": cell_area,
                 "coordinate_frame": "grid indices only; world origin/orientation not assumed"},
        "validation": {"byte_count": len(raw), "expected_byte_count": expected,
                       "sum_class_cells": sum(counts.values()),
                       "all_cells_accounted_for": sum(counts.values()) == expected},
        "biomes": biomes,
        "shared_boundaries": boundaries,
        "diagonal_contacts": diagonals,
        "limitations": [
            "This is a 2D biome raster, not a 3D terrain/cave model.",
            "A class bounding box can contain holes and disconnected islands; use component_count and polygonization for exact outlines.",
            "Cave, vertical-overlap and water-column connections must come from 3D game data.",
            "Grid columns/rows are not converted to world X/Z without a verified origin and orientation."
        ]
    }
    args.out.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {args.out}; {len(biomes)} classes, {len(boundaries)} shared boundaries")


if __name__ == "__main__":
    main()
