#!/usr/bin/env python3
"""Extract exact 2D biome statistics from Subnautica biomeMap.bin.

The game raster is a row-major 1024x1024 byte grid in the documented format.
Each cell represents a square of --cell-size metres (4 m for Subnautica/BZ).
This script computes cell areas, X/Z grid bounds, 4-neighbour perimeter,
connected components and shared-edge adjacency. It does NOT guess the mapping
between raster pixels and world X/Z; pass origin and axis signs after calibration.
"""
from __future__ import annotations

import argparse
import csv
import json
from collections import defaultdict, deque
from pathlib import Path

DEFAULT_SIZE = 1024


def read_labels(path: Path | None) -> dict[int, str]:
    if path is None:
        return {}
    labels: dict[int, str] = {}
    with path.open("r", encoding="utf-8-sig", newline="") as handle:
        rows = list(csv.reader(handle))
    for row in rows:
        if len(row) < 2:
            continue
        a, b = row[0].strip(), row[1].strip()
        try:
            code = int(a, 0)
            name = b
        except ValueError:
            try:
                code = int(b, 0)
                name = a
            except ValueError:
                continue
        if name:
            labels[code] = name
    return labels


def read_png_raster(path: Path, labels_path: Path | None) -> tuple[bytes, int, int, dict[int, str]]:
    try:
        from PIL import Image
    except ImportError as exc:
        raise RuntimeError("PNG mode requires Pillow: pip install Pillow") from exc
    with Image.open(path) as image:
        rgb = image.convert("RGB")
        width, height = rgb.size
        pixels = list(rgb.getdata())
    colours = sorted(set(pixels))
    if len(colours) > 256:
        raise ValueError(
            f"PNG contains {len(colours)} unique RGB colours; expected a flat biome-class raster with at most 256 classes. "
            "Check for antialiasing, shading, or a rendered map image instead of the raw biome map."
        )
    code_for_colour = {colour: code for code, colour in enumerate(colours)}
    raster = bytes(code_for_colour[colour] for colour in pixels)
    names_by_colour = {}
    if labels_path:
        with labels_path.open("r", encoding="utf-8-sig", newline="") as handle:
            for row in csv.reader(handle):
                if len(row) < 2:
                    continue
                key, name = row[0].strip(), row[-1].strip()
                try:
                    if key.startswith("#"):
                        key = key[1:]
                    if len(key) == 6:
                        colour = tuple(int(key[i:i+2], 16) for i in (0, 2, 4))
                    else:
                        continue
                except ValueError:
                    continue
                names_by_colour[colour] = name
    labels = {
        code_for_colour[colour]: names_by_colour.get(
            colour, "#" + "".join(f"{channel:02X}" for channel in colour)
        )
        for colour in colours
    }
    return raster, width, height, labels



def affine_world_bounds(min_col: int, max_col: int, min_row: int, max_row: int,
                        transform: dict) -> dict:
    a, b, c = transform["a"], transform["b"], transform["c"]
    d, e, f = transform["d"], transform["e"], transform["f"]
    corners = [
        (min_col - 0.5, min_row - 0.5),
        (max_col + 0.5, min_row - 0.5),
        (min_col - 0.5, max_row + 0.5),
        (max_col + 0.5, max_row + 0.5)
    ]
    xs = [a * col + b * row + c for col, row in corners]
    zs = [d * col + e * row + f for col, row in corners]
    return {"min_x": min(xs), "max_x": max(xs), "min_z": min(zs), "max_z": max(zs)}


def world_bounds(min_col: int, max_col: int, min_row: int, max_row: int,
                 cell: float, origin_x: float, origin_z: float,
                 x_sign: int, z_sign: int) -> dict:
    # origin_x/origin_z denote the centre of raster cell (row=0, col=0).
    xs = [origin_x + x_sign * col * cell for col in (min_col, max_col)]
    zs = [origin_z + z_sign * row * cell for row in (min_row, max_row)]
    return {
        "min_x": min(xs) - cell / 2,
        "max_x": max(xs) + cell / 2,
        "min_z": min(zs) - cell / 2,
        "max_z": max(zs) + cell / 2,
    }


def extract(data: bytes, width: int, height: int, cell: float,
            labels: dict[int, str], origin_x: float | None,
            origin_z: float | None, x_sign: int, z_sign: int,
            affine_transform: dict | None = None) -> dict:
    if len(data) != width * height:
        raise ValueError(f"Expected {width * height} bytes, got {len(data)}")
    grid = data
    counts = defaultdict(int)
    bounds = {}
    perimeter = defaultdict(int)
    perimeter_col_sides = defaultdict(int)
    perimeter_row_sides = defaultdict(int)
    adjacency = defaultdict(int)
    adjacency_col_sides = defaultdict(int)
    adjacency_row_sides = defaultdict(int)
    cell_area_m2 = (
        abs(affine_transform["a"] * affine_transform["e"] -
            affine_transform["b"] * affine_transform["d"])
        if affine_transform is not None else cell * cell
    )
    col_vector_length = (
        (affine_transform["a"] ** 2 + affine_transform["d"] ** 2) ** 0.5
        if affine_transform is not None else cell
    )
    row_vector_length = (
        (affine_transform["b"] ** 2 + affine_transform["e"] ** 2) ** 0.5
        if affine_transform is not None else cell
    )

    def at(x: int, z: int) -> int | None:
        if x < 0 or x >= width or z < 0 or z >= height:
            return None
        return grid[z * width + x]

    for z in range(height):
        for x in range(width):
            code = grid[z * width + x]
            counts[code] += 1
            if code not in bounds:
                bounds[code] = [x, x, z, z]
            else:
                b = bounds[code]
                b[0] = min(b[0], x)
                b[1] = max(b[1], x)
                b[2] = min(b[2], z)
                b[3] = max(b[3], z)
            for nx, nz in ((x - 1, z), (x + 1, z), (x, z - 1), (x, z + 1)):
                other = at(nx, nz)
                if other != code:
                    perimeter[code] += 1
                    if nx != x:
                        perimeter_col_sides[code] += 1
                    else:
                        perimeter_row_sides[code] += 1
                    if other is not None and (x < nx or z < nz):
                        pair = tuple(sorted((code, other)))
                        adjacency[pair] += 1
                        if x < nx:
                            adjacency_col_sides[pair] += 1
                        else:
                            adjacency_row_sides[pair] += 1

    # Four-connected components, independently per class.
    seen = bytearray(width * height)
    components = defaultdict(list)
    for start in range(width * height):
        code = grid[start]
        if seen[start]:
            continue
        q = deque([start])
        seen[start] = 1
        pixels = 0
        min_x = max_x = start % width
        min_z = max_z = start // width
        while q:
            pos = q.popleft()
            x, z = pos % width, pos // width
            pixels += 1
            min_x, max_x = min(min_x, x), max(max_x, x)
            min_z, max_z = min(min_z, z), max(max_z, z)
            for nx, nz in ((x - 1, z), (x + 1, z), (x, z - 1), (x, z + 1)):
                if 0 <= nx < width and 0 <= nz < height:
                    ni = nz * width + nx
                    if not seen[ni] and grid[ni] == code:
                        seen[ni] = 1
                        q.append(ni)
        components[code].append({
            "cell_count": pixels,
            "area_m2": pixels * cell_area_m2,
            "bounds_grid_cells_inclusive": {
                "min_col": min_x, "max_col": max_x,
                "min_row": min_z, "max_row": max_z
            },
            "length_grid_m": (max_x - min_x + 1) * cell,
            "width_grid_m": (max_z - min_z + 1) * cell
        })

    classes = []
    for code in sorted(counts):
        b = bounds[code]
        item = {
            "code": code,
            "name": labels.get(code, f"UNKNOWN_CODE_{code}"),
            "cell_count": counts[code],
            "area_m2": counts[code] * cell_area_m2,
            "area_km2": counts[code] * cell_area_m2 / 1_000_000,
            "perimeter_m": (
                perimeter_col_sides[code] * row_vector_length +
                perimeter_row_sides[code] * col_vector_length
            ),
            "perimeter_grid_edge_count": perimeter[code],
            "component_count_4_connected": len(components[code]),
            "bounds_grid_cells_inclusive": {
                "min_col": b[0], "max_col": b[1],
                "min_row": b[2], "max_row": b[3]
            },
            "length_grid_m": (b[1] - b[0] + 1) * cell,
            "width_grid_m": (b[3] - b[2] + 1) * cell,
            "components": components[code]
        }
        if affine_transform is not None:
            item["bounds_world_xz_m"] = affine_world_bounds(b[0], b[1], b[2], b[3], affine_transform)
            item["length_east_west_m"] = item["bounds_world_xz_m"]["max_x"] - item["bounds_world_xz_m"]["min_x"]
            item["width_north_south_m"] = item["bounds_world_xz_m"]["max_z"] - item["bounds_world_xz_m"]["min_z"]
            for component in item["components"]:
                cb = component["bounds_grid_cells_inclusive"]
                component["bounds_world_xz_m"] = affine_world_bounds(
                    cb["min_col"], cb["max_col"], cb["min_row"], cb["max_row"], affine_transform
                )
        elif origin_x is not None and origin_z is not None:
            item["bounds_world_xz_m"] = world_bounds(
                b[0], b[1], b[2], b[3], cell,
                origin_x, origin_z, x_sign, z_sign
            )
            for component in item["components"]:
                cb = component["bounds_grid_cells_inclusive"]
                component["bounds_world_xz_m"] = world_bounds(
                    cb["min_col"], cb["max_col"], cb["min_row"], cb["max_row"],
                    cell, origin_x, origin_z, x_sign, z_sign
                )
        classes.append(item)

    edges = [{
        "code_a": a, "name_a": labels.get(a, f"UNKNOWN_CODE_{a}"),
        "code_b": b, "name_b": labels.get(b, f"UNKNOWN_CODE_{b}"),
        "shared_boundary_m": (
            adjacency_col_sides[(a, b)] * row_vector_length +
            adjacency_row_sides[(a, b)] * col_vector_length
        ),
        "shared_edge_count_cells": n,
        "connectivity": "4-neighbour_shared_side"
    } for (a, b), n in sorted(adjacency.items())]

    return {
        "format": "Subnautica biomeMap byte raster",
        "grid": {"width_cells": width, "height_cells": height,
                 "cell_size_m": cell, "cell_area_m2": cell_area_m2, "row_major": True},
        "world_transform": (
            {"type": "affine_pixel_center_to_world_xz", **affine_transform}
            if affine_transform is not None else
            (None if origin_x is None or origin_z is None else {
                "type": "axis_aligned_pixel_center_to_world_xz",
                "origin_cell_0_0_center_x_m": origin_x,
                "origin_cell_0_0_center_z_m": origin_z,
                "x_sign": x_sign, "z_sign": z_sign
            })
        ),
        "method": {
            "area": "cell_count * cell_size_m^2",
            "perimeter": "count of cell sides bordering a different code or raster edge * cell_size_m",
            "length_width": "axis-aligned bounding rectangle of raster cells; not the length of a winding centreline",
            "components": "four-neighbour connected components",
            "adjacency": "shared cell sides; diagonal-only contact is not adjacency"
        },
        "classes": classes,
        "adjacency": edges,
        "warnings": [
            "Calibrate raster pixel origin and axis directions against at least three known in-game coordinates before using world bounds.",
            "A 2D biome raster cannot represent vertical cave passages or overlapping biomes at different heights.",
            "Class codes with zero cells will not appear in the raster output; merge separate spawner/3D-area metadata afterward.",
            "The perimeter includes the outer raster edge. Clip or separately flag map-edge contact if measuring only internal biome boundaries."
        ]
    }


def polygon_area_m2(geometry: dict) -> float:
    def ring_area(ring: list) -> float:
        total = 0.0
        for i, point in enumerate(ring):
            nxt = ring[(i + 1) % len(ring)]
            total += point[0] * nxt[1] - nxt[0] * point[1]
        return abs(total) / 2.0

    polygons = [geometry["coordinates"]] if geometry["type"] == "Polygon" else geometry["coordinates"]
    total = 0.0
    for polygon in polygons:
        if not polygon:
            continue
        total += ring_area(polygon[0])
        for hole in polygon[1:]:
            total -= ring_area(hole)
    return max(0.0, total)


def write_geojson(data: bytes, width: int, height: int, cell: float,
                  labels: dict[int, str], output: Path,
                  origin_x: float | None, origin_z: float | None,
                  x_sign: int, z_sign: int,
                  affine_transform: dict | None = None) -> int:
    try:
        import numpy as np
        from affine import Affine
        from rasterio.features import shapes
    except ImportError as exc:
        raise RuntimeError(
            "GeoJSON polygon output requires numpy, affine and rasterio: "
            "pip install numpy affine rasterio"
        ) from exc

    raster = np.frombuffer(data, dtype=np.uint8).reshape((height, width))
    if affine_transform is not None:
        a, b, c = affine_transform["a"], affine_transform["b"], affine_transform["c"]
        d, e, f = affine_transform["d"], affine_transform["e"], affine_transform["f"]
        transform = Affine(a, b, c - a / 2 - b / 2, d, e, f - d / 2 - e / 2)
        coordinate_reference = "calibrated affine game world X/Z metres"
    elif origin_x is None or origin_z is None:
        transform = Affine(cell, 0, 0, 0, cell, 0)
        coordinate_reference = "raster-local metres (origin at upper-left raster corner)"
    else:
        transform = Affine(
            x_sign * cell, 0, origin_x - x_sign * cell / 2,
            0, z_sign * cell, origin_z - z_sign * cell / 2
        )
        coordinate_reference = "calibrated axis-aligned game world X/Z metres"
    features = []
    for geometry, value in shapes(raster, connectivity=4, transform=transform):
        code = int(value)
        area_m2 = polygon_area_m2(geometry)
        features.append({
            "type": "Feature",
            "geometry": geometry,
            "properties": {
                "code": code,
                "name": labels.get(code, f"UNKNOWN_CODE_{code}"),
                "area_m2": area_m2,
                "area_km2": area_m2 / 1_000_000,
                "connectivity": "4-neighbour"
            }
        })
    collection = {
        "type": "FeatureCollection",
        "name": "biome_raster_polygons",
        "coordinate_reference": coordinate_reference,
        "features": features
    }
    output.write_text(json.dumps(collection, ensure_ascii=False) + "\n", encoding="utf-8")
    return len(features)


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("biome_map", type=Path, help="Path to biomeMap.bin")
    p.add_argument("--labels", type=Path, help="Optional CSV: code,name for BIN or #RRGGBB,name for PNG")
    p.add_argument("--png", action="store_true", help="Read a colour-coded biomeMap.png (requires Pillow)")
    p.add_argument("--output", type=Path, default=Path("biome_raster_analysis.json"))
    p.add_argument("--geojson-output", type=Path, help="Optional exact 4-connected polygon GeoJSON (requires rasterio)")
    p.add_argument("--width", type=int, default=DEFAULT_SIZE)
    p.add_argument("--height", type=int, default=DEFAULT_SIZE)
    p.add_argument("--cell-size", type=float, default=4.0)
    p.add_argument("--transform-json", type=Path, help="Affine transform JSON from calibrate_biome_transform.py")
    p.add_argument("--origin-x", type=float, help="World X at centre of raster cell (0,0)")
    p.add_argument("--origin-z", type=float, help="World Z at centre of raster cell (0,0)")
    p.add_argument("--x-sign", type=int, choices=(-1, 1), default=1)
    p.add_argument("--z-sign", type=int, choices=(-1, 1), default=1)
    args = p.parse_args()
    if (args.origin_x is None) != (args.origin_z is None):
        p.error("--origin-x and --origin-z must be supplied together")
    if args.transform_json and (args.origin_x is not None or args.origin_z is not None):
        p.error("Use --transform-json OR --origin-x/--origin-z, not both")
    affine_transform = None
    if args.transform_json:
        affine_transform = json.loads(args.transform_json.read_text(encoding="utf-8"))
        if not all(key in affine_transform for key in ("a", "b", "c", "d", "e", "f")):
            p.error("Transform JSON must contain a,b,c,d,e,f")
    if args.png:
        raster, width, height, labels = read_png_raster(args.biome_map, args.labels)
    else:
        raster, width, height = args.biome_map.read_bytes(), args.width, args.height
        labels = read_labels(args.labels)
    result = extract(
        raster, width, height, args.cell_size, labels,
        args.origin_x, args.origin_z, args.x_sign, args.z_sign, affine_transform
    )
    args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n",
                           encoding="utf-8")
    print(f"Wrote {args.output}: {len(result['classes'])} classes, "
          f"{len(result['adjacency'])} shared-boundary pairs")
    if args.geojson_output:
        count = write_geojson(
            raster, width, height, args.cell_size, labels, args.geojson_output,
            args.origin_x, args.origin_z, args.x_sign, args.z_sign, affine_transform
        )
        print(f"Wrote {args.geojson_output}: {count} connected polygon features")


if __name__ == "__main__":
    main()
