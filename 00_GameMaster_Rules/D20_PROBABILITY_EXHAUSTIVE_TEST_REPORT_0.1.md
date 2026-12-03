# D20 Probability Exhaustive Checks — Test Report 0.1

**Status:** TEST REPORT  
**Scope:** Mathematical validation of the base D20 mapping and provisional second-ruler categories.  
**No difficulty values or new bonuses are introduced.**

## 1. Exhaustive test domain

The check enumerated:
- Every target (T\) from 1 through 20.
- Every integer total modifier (M\) from -60 through +60.
- Every D20 face (d\) from 1 through 20.
- The target-1/no-modifier automatic-success exception.

Total ordinary input combinations checked: (20\times121\times20=48,400\) die-face cases, with target 1 and modifier 0 handled by the automatic rule rather than a roll.

For every rolled case, the test applied:

\[
X=\operatorname{clamp}(d+M,-19,40)
\]

\[
Y=\operatorname{clamp}(X-T,-20,20)
\]

and classified (Y\) using the provisional outcome bands.

## 2. Invariants verified

All tested cases passed these checks:

1. Exactly 20 equally likely die faces are counted for every rolled check.
2. Category counts are nonnegative and sum to 20.
3. Increasing the modifier never decreases the number of successful die faces for a fixed target.
4. Increasing the target never increases the number of successful die faces for a fixed modifier.
5. The automatic-success exception at target 1 with no modifiers is kept separate from ordinary rolled checks.
6. Clamping does not create extra probability: if several faces map to the same ruler position, each original die face still contributes one equally likely outcome.

## 3. Exact probability

For any category (K\):

\[
P(K)=\frac{N_K}{20}\times100\%
\]

where (N_K\) is the number of original D20 faces that resolve to category (K\).

A standard D20 therefore changes category probabilities in increments of 5 percentage points. The distribution is not necessarily a simple target threshold after modifiers and clamping; exact enumeration is the reliable method.

## 4. Important consequences

- A D20 check has only 20 equiprobable faces. Exact enumeration is preferable to simulation for a single check.
- The first- and second-ruler readings are derived from the same clamped position (X\), so they are not independent random variables.
- The probability of a catastrophic category is not automatically the probability of character death.
- The probability tables describe the provisional category scale, not a fully calibrated real-world risk model.

## 5. Open specification issue: modifier precision

The ruler is defined with integer divisions, and the target is explicitly an integer. The base document does not yet explicitly state whether total modifiers must also be integers.

**Recommendation for testing:** keep total modifiers integer-valued until fractional modifiers and their rounding rule are explicitly defined. Do not silently round fractional modifiers inside the engine.

## 6. Scope limit

The ten difficulty orders are named but have no approved mathematical mapping yet. This report does not assign them target changes, modifiers, or consequence multipliers. Such mapping must be designed separately and must not double-count the same factor.

## 7. Implementation status

This is a mathematical test report, not application code. It does not claim the probability calculator is implemented in RPG Terminal.


## 8. Modifier sensitivity across the ten proposed difficulty targets

The following table shows exact success probability for illustrative total modifiers. These are arithmetic demonstrations only; they do not prescribe which bonuses or penalties a character should receive.

| Difficulty target | Modifier −3 | Modifier 0 | Modifier +3 |
|---:|---:|---:|---:|
| 2 | 80% | 95% | 100% |
| 4 | 70% | 85% | 100% |
| 6 | 60% | 75% | 90% |
| 8 | 50% | 65% | 80% |
| 10 | 40% | 55% | 70% |
| 12 | 30% | 45% | 60% |
| 14 | 20% | 35% | 50% |
| 16 | 10% | 25% | 40% |
| 18 | 0% | 15% | 30% |
| 20 | 0% | 5% | 20% |

For the proposed target mapping, each +1 modifier moves the D20 position by one division. Away from the clamped boundaries, that changes the success probability by 5 percentage points. The effect can be smaller at the top or bottom when multiple die faces already resolve to the same category.

## 9. Category saturation thresholds

For a fixed target (T\), the provisional category scale has these exact all-face thresholds:

- If (M\le T-39\), every D20 face resolves to catastrophic failure.
- If (M\ge T+15\), every D20 face resolves to exceptional success.

These are category thresholds, not guarantees about a particular narrative consequence or execution quality. Within a category that occurs on every face, the first-ruler position can still vary unless the first ruler itself is fully clamped.
