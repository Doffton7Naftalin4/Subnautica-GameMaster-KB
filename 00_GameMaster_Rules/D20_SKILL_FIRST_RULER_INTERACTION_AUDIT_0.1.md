# Skill Reduction vs First-Ruler Severity: Interaction Audit 0.1

**Status:** TEST / PROVISIONAL — ISSUE FOUND  
**Date:** 2026-12-04  
**Purpose:** Check whether lowering the target through skill can paradoxically increase the first-ruler severity index for the same D20 face and same situational modifier.

## 1. Why this test was run

The provisional skill rule lowers the target:

`T = max(1, T_base - K)`

Both first-ruler proposals normalize a failure using:

`P = 100 * (X + 19) / (T + 18)`

Since T is in the denominator, lowering T increases P for the same first-ruler position X. The audit checks whether this makes the consequence index rise while the second-ruler category remains unchanged.

## 2. Exhaustive audit

Tested:
- Base targets 2...20.
- Integer situational modifiers -5...+5.
- Every D20 face 1...20.
- Skill ranks K=0...5.
- Both first-ruler 0.1 and 0.2 formulas.

Across 6,709 adjacent skill-rank comparisons where both results remained failures in the same second-ruler category:
- 6,559 comparisons showed an increased first-ruler severity index as skill increased.
- 0 comparisons showed a decrease.
- 150 were unchanged.

This is a systematic consequence of the normalization formula, not a rare edge case.

## 3. Concrete example

Scenario:
- Base target 20 (Mega-Hell).
- D20 face = 11.
- Situational modifier M=-2.
- Therefore X=9 for every skill rank.
- Skill reduces the target from 20 down to 15.

| Skill K | Target T | X | Second ruler Y | Category | P | First ruler 0.1 | First ruler 0.2 |
|---:|---:|---:|---:|---|---:|---:|---:|
| 0 | 20 | 9 | -11 | Failure | 73.68 | 29.47 | 34.74 |
| 1 | 19 | 9 | -10 | Failure | 75.68 | 30.27 | 35.14 |
| 2 | 18 | 9 | -9 | Failure | 77.78 | 31.11 | 35.56 |
| 3 | 17 | 9 | -8 | Failure | 80.00 | 32.00 | 36.00 |
| 4 | 16 | 9 | -7 | Failure | 82.35 | 32.94 | 36.47 |
| 5 | 15 | 9 | -6 | Minor failure | 84.85 | 16.97 | 16.97 |

For K=0 through K=4, the category stays Failure, but the numerical severity rises. At K=5, the category improves to Minor failure and the band change sharply lowers the index.

## 4. Interpretation

This creates a possible design contradiction:
- The skill improves the second-ruler result by moving it closer to success.
- But while the result remains in the same failure category, the first-ruler formula interprets the same X as more severe because the denominator T+18 becomes smaller.

The result may be defensible only if the intended meaning is that the first ruler measures position relative to a target-dependent failure interval. But that would mean skill can make the *same physical execution* more severe within a category, which appears counterintuitive and needs explicit confirmation.

## 5. Candidate directions to investigate — not approved

1. **Keep the current formula:** accept that skill changes the scale calibration as well as the second-ruler outcome.
2. **Use a target-independent normalization:** measure X against a fixed first-ruler interval so the same X produces the same raw severity index regardless of skill-adjusted target.
3. **Separate category from within-category severity:** let the second ruler select the category, while the first ruler's within-category index is derived from a fixed physical/scene reference rather than the adjusted target.
4. **Revisit how skill is represented:** skill might affect the first-ruler position or a separate execution-quality parameter rather than lowering T. This would be a larger redesign and must not be adopted without testing.

## 6. Required next step

Do not approve either first-ruler formula yet. Determine what the first ruler is intended to measure:
- the absolute quality/severity of the physical execution, independent of skill-adjusted target; or
- the execution's relative position inside a target-dependent failure interval.

Then choose and exhaustively test a formula consistent with that definition.

**No core rule is changed by this report.**
