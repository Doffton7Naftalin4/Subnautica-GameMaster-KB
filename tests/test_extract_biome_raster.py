import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from extract_biome_raster import extract
from calibrate_biome_transform import fit_transform


class RasterMetricsTests(unittest.TestCase):
    def test_area_perimeter_and_adjacency(self):
        # 1 1 2
        # 1 2 2
        raster = bytes([1, 1, 2, 1, 2, 2])
        result = extract(raster, 3, 2, 4.0, {1: "A", 2: "B"},
                         None, None, 1, 1)
        classes = {item["code"]: item for item in result["classes"]}
        self.assertEqual(classes[1]["cell_count"], 3)
        self.assertEqual(classes[1]["area_m2"], 48.0)
        self.assertEqual(classes[1]["perimeter_m"], 32.0)
        self.assertEqual(classes[1]["component_count_4_connected"], 1)
        self.assertEqual(classes[2]["cell_count"], 3)
        self.assertEqual(classes[2]["area_m2"], 48.0)
        self.assertEqual(len(result["adjacency"]), 1)
        self.assertEqual(result["adjacency"][0]["shared_boundary_m"], 12.0)

    def test_disconnected_components(self):
        raster = bytes([1, 0, 0, 0, 1])
        result = extract(raster, 5, 1, 4.0, {}, None, None, 1, 1)
        item = next(x for x in result["classes"] if x["code"] == 1)
        self.assertEqual(item["component_count_4_connected"], 2)

    def test_affine_area_perimeter_and_boundary_lengths(self):
        transform = {"a": 2.0, "b": 0.0, "c": 10.0,
                     "d": 0.0, "e": -3.0, "f": 20.0}
        result = extract(bytes([1, 2]), 2, 1, 4.0, {}, None, None, 1, 1, transform)
        classes = {item["code"]: item for item in result["classes"]}
        self.assertEqual(classes[1]["area_m2"], 6.0)
        self.assertEqual(classes[1]["perimeter_m"], 10.0)
        self.assertEqual(classes[1]["bounds_world_xz_m"]["min_x"], 9.0)
        self.assertEqual(classes[1]["bounds_world_xz_m"]["max_x"], 11.0)
        self.assertEqual(classes[1]["bounds_world_xz_m"]["min_z"], 18.5)
        self.assertEqual(classes[1]["bounds_world_xz_m"]["max_z"], 21.5)
        self.assertEqual(result["adjacency"][0]["shared_boundary_m"], 3.0)

    def test_affine_coordinate_calibration(self):
        points = [
            {"col": 0, "row": 0, "x": -100, "z": 200},
            {"col": 10, "row": 0, "x": -60, "z": 200},
            {"col": 0, "row": 10, "x": -100, "z": 160},
            {"col": 10, "row": 10, "x": -60, "z": 160},
        ]
        result = fit_transform(points)
        self.assertAlmostEqual(result["a"], 4.0)
        self.assertAlmostEqual(result["b"], 0.0)
        self.assertAlmostEqual(result["c"], -100.0)
        self.assertAlmostEqual(result["d"], 0.0)
        self.assertAlmostEqual(result["e"], -4.0)
        self.assertAlmostEqual(result["f"], 200.0)
        self.assertAlmostEqual(result["rmse_m"], 0.0)


    def test_affine_calibration_rejects_collinear_points(self):
        points = [
            {"col": 0, "row": 0, "x": 0, "z": 0},
            {"col": 1, "row": 1, "x": 4, "z": 4},
            {"col": 2, "row": 2, "x": 8, "z": 8},
        ]
        with self.assertRaises(ValueError):
            fit_transform(points)


if __name__ == "__main__":
    unittest.main()
