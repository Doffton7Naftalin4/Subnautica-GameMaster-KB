# Leviathan Encounter: Four-Action Skill Test 0.1

**Status:** TEST / PROVISIONAL  
**Date:** 2026-12-04  
**Scope:** Mathematical test of the accepted difficulty mapping and the provisional six-rank skill scale. This document does not modify the core D20 rules.

## 1. Test assumptions

Accepted base difficulty mapping:

- High = target 10
- Extreme = target 12
- Impossible = target 16
- Mega-Hell = target 20

Provisional skill ranks reduce the target by K:

| Rank | K |
|---|---:|
| Untrained | 0 |
| Novice | 1 |
| Trained | 2 |
| Experienced | 3 |
| Expert | 4 |
| Master | 5 |

Formula: `T_final = max(1, T_base - K)`.

For this isolated test, each action is assumed to use its own relevant skill. A skill does not transfer between detection, route selection, vehicle handling, and immediate evasion. No other modifiers are applied.

The provisional second-ruler categories are used:
- -1 to -6: minor failure
- -7 to -11: failure
- -12 to -15: serious failure
- -16 to -18: critical failure
- -19 to -20: catastrophic failure
- 0 to +20: success

Each of the 20 D20 faces is enumerated exactly once. Percentages therefore change in 5-point increments.

## 2. Four test actions

| Action | Test difficulty | Base target |
|---|---|---:|
| Detect the approaching Leviathan | High | 10 |
| Choose a viable escape route | Impossible | 16 |
| Evade using a vehicle | Extreme | 12 |
| Dodge an immediate attack | Mega-Hell | 20 |

These are provisional scenario assignments, not definitive creature statistics.

## 3. Success probability by skill rank

| Action | K0 | K1 | K2 | K3 | K4 | K5 |
|---|---:|---:|---:|---:|---:|---:|
| Detection (T10) | 55% | 60% | 65% | 70% | 75% | 80% |
| Escape route (T16) | 25% | 30% | 35% | 40% | 45% | 50% |
| Vehicle evasion (T12) | 45% | 50% | 55% | 60% | 65% | 70% |
| Immediate dodge (T20) | 5% | 10% | 15% | 20% | 25% | 30% |

## 4. Immediate-dodge outcome distribution

| Skill K | Final target | Success | Minor failure | Failure | Serious | Critical | Catastrophic |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 20 | 5% | 30% | 25% | 20% | 15% | 5% |
| 1 | 19 | 10% | 30% | 25% | 20% | 15% | 0% |
| 2 | 18 | 15% | 30% | 25% | 20% | 10% | 0% |
| 3 | 17 | 20% | 30% | 25% | 20% | 5% | 0% |
| 4 | 16 | 25% | 30% | 25% | 20% | 0% | 0% |
| 5 | 15 | 30% | 30% | 25% | 15% | 0% | 0% |

## 5. First-ruler 0.2 interaction: immediate dodge

For failure, the provisional raw index is:

`P = 100 * (X + 19) / (T + 18)`

The category from the second ruler selects a severity band:
- Minor: 0–20
- Failure: 20–40
- Serious: 40–60
- Critical: 60–80
- Catastrophic: 80–100

The first ruler selects a value within that band:

`S = L + (U - L) * P / 100`

For target 20 reduced by K, exact enumeration gives the following mean severity index among failed rolls:

| Skill K | Target | Mean severity index among failures |
|---:|---:|---:|
| 0 | 20 | 42.6 |
| 1 | 19 | 39.8 |
| 2 | 18 | 37.9 |
| 3 | 17 | 35.7 |
| 4 | 16 | 33.2 |
| 5 | 15 | 31.8 |

These are abstract test indices, not direct damage, injury probabilities, or automatic narrative outcomes.

## 6. Findings and unresolved questions

1. The target-reduction skill model increases success probability in 5-point increments per target point.
2. On immediate dodge, catastrophic failure disappears at K1, and critical failure disappears at K4. This is a direct consequence of moving the target, not a separate Leviathan-specific protection rule.
3. Master still has only a 30% success chance on the Mega-Hell immediate-dodge test; failure remains possible 70% of the time.
4. The first-ruler 0.2 model lowers the mean severity index among failures as K increases, but this does not prove that the resulting consequences are narratively or mechanically appropriate.
5. Skills must be action-specific. Detection skill cannot automatically improve route selection, vehicle handling, or reflexive dodging.
6. Physical impossibility remains outside the roll: a skill cannot make an impossible maneuver physically possible.
7. The test does not yet decide whether high-tier skills should be able to eliminate catastrophic categories by lowering the target.
8. No exact injury, vehicle damage, or death is assigned by these percentages alone. Consequences must remain causally grounded in the situation.

## 7. Next tests

- Test each action with realistic environmental and equipment modifiers.
- Check whether the difficulty assignments are appropriate for the actual scene.
- Compare first-ruler 0.1 and 0.2 on the same failed outcomes.
- Decide whether skill ranks should reduce the target by the full K value in every applicable action, or whether some extreme threats require a cap or a different skill applicability rule.

**No provisional rule in this document is promoted to final status.**
