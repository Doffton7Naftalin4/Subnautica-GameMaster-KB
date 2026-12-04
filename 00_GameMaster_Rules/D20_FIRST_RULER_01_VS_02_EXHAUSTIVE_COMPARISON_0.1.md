# First Ruler 0.1 vs 0.2: Same-Roll Exhaustive Comparison

**Status:** TEST / PROVISIONAL  
**Date:** 2026-12-04  
**Purpose:** Compare both proposed consequence formulas on identical D20 outcomes. Neither version is approved by this report.

## 1. Formulas compared

For a failed check (X < T), both versions use the same normalized raw index:

`P = 100 * (X + 19) / (T + 18)`

The second ruler selects the failure category.

### Version 0.1: category ceiling

`S_01 = P * C / 100`

C is the category ceiling: 20, 40, 60, 80, or 100.

### Version 0.2: category band

`S_02 = L + (U - L) * P / 100`

| Failure category | L | U | C in 0.1 |
|---|---:|---:|---:|
| Minor | 0 | 20 | 20 |
| Failure | 20 | 40 | 40 |
| Serious | 40 | 60 | 60 |
| Critical | 60 | 80 | 80 |
| Catastrophic | 80 | 100 | 100 |

All comparisons use identical target T, modifier M, and D20 face. X = clamp(d + M, -19, 40), Y = clamp(X - T, -20, 20). Only failed results are assigned a consequence index.

## 2. Exhaustive mathematical checks

Tested every target T=1...20, every integer modifier M=-10...+10, and every D20 face 1...20.

- 4,045 failed outcomes were evaluated.
- No case was found where version 0.2 produced a lower value than version 0.1.
- No result in version 0.2 fell outside its category band.
- Both formulas were monotonic within each individual category.
- Category transitions still create downward jumps in both formulas.

These checks validate arithmetic properties only; they do not prove which scale feels better in play.

## 3. Same-roll example: Mega-Hell, damaged vehicle

Assumptions:
- Base target 20.
- Skill K=0, so final target T=20.
- Damaged but operational vehicle modifier M=-2.
- D20 face d=1...20.

| D20 | X | Second ruler Y | Category | P | Version 0.1 | Version 0.2 |
|---:|---:|---:|---|---:|---:|---:|
| 1 | -1 | -20 | Catastrophic | 47.37 | 47.37 | 89.47 |
| 2 | 0 | -20 | Catastrophic | 50.00 | 50.00 | 90.00 |
| 3 | 1 | -19 | Catastrophic | 52.63 | 52.63 | 90.53 |
| 4 | 2 | -18 | Critical | 55.26 | 44.21 | 71.05 |
| 5 | 3 | -17 | Critical | 57.89 | 46.32 | 71.58 |
| 6 | 4 | -16 | Critical | 60.53 | 48.42 | 72.11 |
| 7 | 5 | -15 | Serious | 63.16 | 37.89 | 52.63 |
| 8 | 6 | -14 | Serious | 65.79 | 39.47 | 53.16 |
| 9 | 7 | -13 | Serious | 68.42 | 41.05 | 53.68 |
| 10 | 8 | -12 | Serious | 71.05 | 42.63 | 54.21 |
| 11 | 9 | -11 | Failure | 73.68 | 29.47 | 34.74 |
| 12 | 10 | -10 | Failure | 76.32 | 30.53 | 35.26 |
| 13 | 11 | -9 | Failure | 78.95 | 31.58 | 35.79 |
| 14 | 12 | -8 | Failure | 81.58 | 32.63 | 36.32 |
| 15 | 13 | -7 | Failure | 84.21 | 33.68 | 36.84 |
| 16 | 14 | -6 | Minor | 86.84 | 17.37 | 17.37 |
| 17 | 15 | -5 | Minor | 89.47 | 17.89 | 17.89 |
| 18 | 16 | -4 | Minor | 92.11 | 18.42 | 18.42 |
| 19 | 17 | -3 | Minor | 94.74 | 18.95 | 18.95 |
| 20 | 18 | -2 | Minor | 97.37 | 19.47 | 19.47 |

Mean index among these 20 failed outcomes:
- Version 0.1: 35.00
- Version 0.2: 48.47

The average differs because version 0.2 enforces a nonzero floor for every category except minor failure. These averages are abstract indices, not injury or death probabilities.

## 4. Key difference

Version 0.1 can assign a low numerical severity to a catastrophic category because the category ceiling is 100 and the raw P may be low. For example, the first face above is a catastrophic failure with index 47.37.

Version 0.2 enforces the category's minimum band: the same catastrophic result is 89.47. Thus the second ruler's category cannot be numerically contradicted by a low first-ruler index.

This is the strongest argument in favor of version 0.2 if the intended design is that the second ruler has absolute authority over the failure category.

## 5. Remaining weakness: discontinuity at category boundaries

Version 0.2 has larger downward jumps when a result crosses into a less severe category. In the example:
- Catastrophic 90.53 at Y=-19 becomes critical 71.05 at Y=-18: drop 19.47.
- Critical 72.11 at Y=-16 becomes serious 52.63 at Y=-15: drop 19.48.
- Serious 54.21 at Y=-12 becomes failure 34.74 at Y=-11: drop 19.47.

Across the tested target/modifier grid, the largest observed downward jump in version 0.2 was 19.47 points. Version 0.1 also jumps at category boundaries, but its jumps are smaller in the examined examples.

This is not automatically a bug: the second ruler deliberately has categorical priority. However, the sharp change may feel unintuitive if adjacent D20 faces produce very different consequence indices.

## 6. Provisional assessment

- Version 0.1 is smoother in magnitude but can understate a catastrophic category numerically.
- Version 0.2 respects the category floor and better preserves the authority of the second ruler, but has sharper discontinuities.
- Neither version should be selected solely from arithmetic. Play tests must establish whether the category floor or smoother numerical progression better serves the intended fiction.
- Neither index directly determines a specific injury, death, or equipment loss. Consequences must be causally justified by the scene.

## 7. Recommended next experiment

Test whether the category boundaries themselves are correctly placed. If the second-ruler categories are retained, version 0.2 may be more internally consistent. If the boundaries are revised, repeat the same exhaustive comparison before choosing a first-ruler formula.

**No final rule is approved by this report.**
