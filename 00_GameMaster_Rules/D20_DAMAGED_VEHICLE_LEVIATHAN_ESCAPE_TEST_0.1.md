# Damaged Vehicle Escape Test 0.1

**Status:** TEST / PROVISIONAL  
**Date:** 2026-12-04  
**Scope:** Exact D20 enumeration for a Leviathan escape maneuver using a damaged but operational vehicle. No core rule is changed.

## 1. Scenario assumptions

The character is attempting a difficult evasive maneuver while fleeing a Leviathan.

- Baseline difficulty: Extreme.
- Baseline target: 12 (approved ten-level mapping).
- Vehicle is damaged but remains operational.
- Vehicle damage applies a situational modifier of -2 to the first-ruler position.
- Relevant piloting skill reduces the target by K, using the provisional skill scale K=0...5.
- No other modifiers are applied.
- This is a maneuver check, not a guarantee of escaping the Leviathan or reaching safety.

The -2 damage penalty is a test assumption, not an approved universal damage rule. A physically inoperable vehicle would fail the prior physical-possibility check and would not receive a roll.

## 2. Calculation method

For each D20 face d from 1 through 20:

- Final target: T = max(1, 12 - K).
- First-ruler position: X = clamp(d - 2, -19, 40).
- Second-ruler reading: Y = clamp(X - T, -20, 20).
- Success if Y >= 0; otherwise classify Y using the provisional outcome bands.

Each D20 face is enumerated exactly once. Percentages are exact multiples of 5%.

## 3. Exact outcome distribution

| Skill K | Final target | Success | Minor failure | Failure | Serious failure | Critical | Catastrophic |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 12 | 35% | 30% | 25% | 10% | 0% | 0% |
| 1 | 11 | 40% | 30% | 25% | 5% | 0% | 0% |
| 2 | 10 | 45% | 30% | 25% | 0% | 0% | 0% |
| 3 | 9 | 50% | 30% | 20% | 0% | 0% | 0% |
| 4 | 8 | 55% | 30% | 15% | 0% | 0% | 0% |
| 5 | 7 | 60% | 30% | 10% | 0% | 0% | 0% |

## 4. Interpretation

1. The damaged vehicle's -2 modifier lowers success probability by 10 percentage points compared with the same target and no damage penalty.
2. Each point of relevant skill K increases success probability by 5 percentage points in this scenario.
3. At K=5, failure remains possible on 40% of rolls.
4. Serious failure is possible at K=0 and K=1, but not at higher skill ranks in this specific target/modifier combination.
5. Critical and catastrophic categories are unreachable here. This follows from the target being 12 and the -2 modifier; it does not mean the Leviathan itself cannot cause catastrophic danger in a different action or situation.
6. A failed maneuver does not automatically mean death, collision, or vehicle destruction. The actual consequence depends on speed, distance, vehicle condition, available maneuvering space, and what the Leviathan is doing.
7. This test assumes the vehicle remains physically capable of attempting the maneuver. If the engine or controls are completely inoperative, no roll should be made for a maneuver the vehicle cannot perform.

## 5. Design observations

The test supports keeping skill and equipment condition as separate inputs:
- Relevant piloting skill adjusts the target.
- Vehicle damage modifies the roll position.
- A factor must not be counted in both places.

The provisional K=0...5 scale still needs testing across different difficulty orders and task types. This scenario alone does not establish that the -2 damage penalty is universally appropriate.

## 6. Next tests

- Compare the same maneuver with an undamaged vehicle (modifier 0).
- Test a more severe but still operational vehicle condition.
- Test the escape-route decision separately from the piloting maneuver.
- Model the sequence conditionally: the consequence of a failed maneuver may change the next available actions, rather than treating every check as an independent event.
- Compare First Ruler 0.1 and 0.2 on the same failed outcomes.

**No new final rule is approved by this report.**
