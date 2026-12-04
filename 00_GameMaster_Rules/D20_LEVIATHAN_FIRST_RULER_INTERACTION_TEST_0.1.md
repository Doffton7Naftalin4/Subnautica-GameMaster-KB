# Leviathan Dodge — First-Ruler Interaction Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Extend the Leviathan skill-progression test by applying the proposed first-ruler severity formula to every failure result.  
**No base rule or provisional formula is approved by this document.**

## 1. Scenario

A character attempts to dodge a Leviathan attack.

- Difficulty: Мега-ад.
- Approved baseline target: 20.
- Skill reduction under test: K = 0…5.
- Final target: T = 20 - K.
- Situational modifiers: 0.
- D20 faces: 1…20, equally likely.
- First-ruler position: X = D20 (because modifiers are zero and no clamp changes these values).
- Second-ruler result: Y = X - T.

## 2. Formulas under test

For failures (X < T), use the provisional first-ruler test 0.2:

P = 100 × (X + 19) / (T + 18)

Then use the severity interval selected by the provisional second-ruler category:

| Second-ruler category | Severity interval |
|---|---:|
| Minor failure (-1…-6) | 0…20 |
| Failure (-7…-11) | 20…40 |
| Serious failure (-12…-15) | 40…60 |
| Critical failure (-16…-18) | 60…80 |
| Catastrophic failure (-19…-20) | 80…100 |

S = L + (U - L) × P / 100

Here L and U are the lower and upper bounds of the category's severity interval. These intervals and formulas remain provisional.

## 3. Exact category probabilities

Each D20 face represents 5 percentage points.

| Skill K | Target T | Success | Minor failure | Failure | Serious failure | Critical failure | Catastrophic failure |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 20 | 5% | 30% | 25% | 20% | 15% | 5% |
| 1 | 19 | 10% | 30% | 25% | 20% | 15% | 0% |
| 2 | 18 | 15% | 30% | 25% | 20% | 10% | 0% |
| 3 | 17 | 20% | 30% | 25% | 20% | 5% | 0% |
| 4 | 16 | 25% | 30% | 25% | 20% | 0% | 0% |
| 5 | 15 | 30% | 30% | 25% | 15% | 0% | 0% |

These are exact counts of the 20 possible D20 faces, not a random simulation.

## 4. First-ruler severity values inside each category

The table gives the range of first-ruler severity values actually reached by the D20 faces in each category. A dash means that the category cannot occur at that skill level.

| K | Minor failure S | Failure S | Serious failure S | Critical failure S | Catastrophic failure S |
|---:|---:|---:|---:|---:|---:|
| 0 | 17.4…20.0 | 34.7…36.8 | 52.6…54.2 | 71.1…72.1 | 90.5 |
| 1 | 17.3…20.0 | 34.6…36.8 | 52.4…54.1 | 70.8…71.9 | — |
| 2 | 17.2…20.0 | 34.4…36.7 | 52.2…53.9 | 71.1…71.7 | — |
| 3 | 17.1…20.0 | 34.3…36.6 | 52.0…53.7 | 71.4 | — |
| 4 | 17.1…20.0 | 34.1…36.5 | 51.8…53.5 | — | — |
| 5 | 17.0…20.0 | 33.9…36.4 | 52.1…53.3 | — | — |

Values are rounded to one decimal place. The category itself remains authoritative; the first ruler only chooses severity within its interval.

## 5. Average severity among failed checks

This is the arithmetic mean of S over failed D20 faces only. Successful checks are excluded; it is not the expected severity per attempted action.

| K | Target | Failed faces | Mean S among failures |
|---:|---:|---:|---:|
| 0 | 20 | 19 | 42.6 |
| 1 | 19 | 18 | 39.8 |
| 2 | 18 | 17 | 37.9 |
| 3 | 17 | 16 | 35.7 |
| 4 | 16 | 15 | 33.2 |
| 5 | 15 | 14 | 31.8 |

The average severity index among failures falls as K increases. This follows from both the changed failure distribution and the target-dependent normalization in the provisional first-ruler formula.

## 6. Main design finding

The proposed K=0…5 scale may be too protective if applied at full strength to every dangerous action:

- Catastrophic failure disappears already at K=1.
- Critical failure disappears at K=4.
- At K=5, the worst available category is serious failure.
- The provisional category descriptions say critical failure can put life at risk and catastrophic failure can make death possible. Therefore, if the system reserves lethal danger only for those upper categories, an expert or master could become effectively immune to that level of danger in this scenario.

This does **not** prove that the character cannot die: actual consequences remain causal and context-sensitive, and the category descriptions are provisional. It does show a serious balance risk that must be resolved explicitly rather than hidden in narration.

## 7. Possible directions to test — none approved

1. **Contextual skill relevance:** Do not apply the full skill reduction when the skill only partly helps against the specific threat. For example, ordinary evasion skill may help with movement and timing but cannot neutralize a Leviathan's size, reach, or attack power.
2. **Separate skill domains:** Distinguish noticing a predator, choosing a route, piloting a vehicle, and physically evading an attack. A character should not receive one universal 'Leviathan defense' skill bonus.
3. **Cap effective K by the action context:** Test a lower effective K for direct evasion of overwhelming threats. The cap and exact rule must be derived from examples, not guessed.
4. **Revisit how skill changes target versus consequence range:** This is a deeper design change and must not be made without checking compatibility with the user's established first-ruler principles.

Do not add an arbitrary automatic-catastrophe chance. Do not make the Leviathan ignore all skill either. The goal is to represent what the skill actually helps the character do.

## 8. Current status and next work

**Approved:** the ten difficulty orders map to baseline targets 2, 4, 6, …, 20.

**Still provisional:** skill stages and K values; outcome-category boundaries; first-ruler severity intervals and formula; contextual limits on skill effectiveness.

**Next test:** break the single 'dodge a Leviathan' action into distinct tasks: detect the threat, choose an escape route, pilot or swim away, and evade an immediate strike. Compare which skills genuinely apply to each task. This should reveal whether the problem is the numerical K scale itself or the assumption that one skill applies fully to the entire encounter.

All probability results in this document are exhaustive D20 enumeration, not an actual in-game roll. No specific injury or death is assigned by the calculation alone.