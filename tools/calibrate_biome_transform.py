#!/usr/bin/env python3
"""Fit an affine raster-pixel-centre -> game-world X/Z transform from control points.

CSV header required: col,row,x,z. Use at least three non-collinear points.
The resulting JSON can be passed to extract_biome_raster.py --transform-json.
"""
from __future__ import annotations

import argparse
import csv
import json
import math
from pathlib import Path


def solve3(matrix: list[list[float]], vector: list[float]) -> list[float]:
    a = [matrix[i][:] + [vector[i]] for i in range(3)]
    for col in range(3):
        pivot = max(range(col, 3), key=lambda row: abs(a[row][col]))
        if abs(a[pivot][col]) < 1e-12:
            raise ValueError("Control points are collinear or insufficient for an affine fit")
        a[col], a[pivot] = a[pivot], a[col]
        scale = a[col][col]
        for j in range(col, 4):
            a[col][j] /= scale
        for row in range(3):
            if row == col:
                continue
            factor = a[row][col]
            for j in range(col, 4):
                a[row][j] -= factor * a[col][j]
    return [a[i][3] for i in range(3)]


def fit_transform(points: list[dict[str, float]]) -> dict:
    if len(points) < 3:
        raise ValueError("At least three control points are required")
    # Least-squares normal equations for [col, row, 1].
    xtx = [[0.0] * 3 for _ in range(3)]
    xtx_x = [0.0] * 3
    xtx_z = [0.0] * 3
    for p in points:
        v = [p["col"], p["row"], 1.0]
        for i in range(3):
            xtx_x[i] += v[i] * p["x"]
            xtx_z[i] += v[i] * p["z"]
            for j in range(3):
                xtx[i][j] += v[i] * v[j]
    a, b, c = solve3(xtx, xtx_x)
    d, e, f = solve3(xtx, xtx_z)
    residuals = []
    for p in points:
        predicted_x = a * p["col"] + b * p["row"] + c
        predicted_z = d * p["col"] + e * p["row"] + f
        residuals.append(math.hypot(predicted_x - p["x"], predicted_z - p["z"]))
    rmse = math.sqrt(sum(r * r for r in residuals) / len(residuals))
    determinant = a * e - b * d
    return {
        "a": a, "b": b, "c": c,
        "d": d, "e": e, "f": f,
        "mapping": {
            "x_m": "a * col + b * row + c",
            "z_m": "d * col + e * row + f",
            "input_pixel_coordinate": "pixel centre; col and row are zero-based"
        },
        "control_point_count": len(points),
        "rmse_m": rmse,
        "max_residual_m": max(residuals),
        "determinant_m2_per_pixel": determinant,
        "estimated_pixel_area_m2": abs(determinant),
        "control_point_residuals_m": residuals,
        "warning": "Validate using additional independent points. A low residual on three points alone does not prove correct raster orientation or version match."
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("control_points", type=Path, help="CSV with col,row,x,z header")
    parser.add_argument("--output", type=Path, default=Path("biome_world_transform.json"))
    args = parser.parse_args()
    with args.control_points.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        required = {"col", "row", "x", "z"}
        if not required.issubset(set(reader.fieldnames or [])):
            parser.error("CSV header must contain col,row,x,z")
        points = [{key: float(row[key]) for key in required} for row in reader]
    result = fit_transform(points)
    args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n",
                           encoding="utf-8")
    print(f"Wrote {args.output}; RMSE={result['rmse_m']:.3f} m, "
          f"max residual={result['max_residual_m']:.3f} m")


if __name__ == "__main__":
    main()
