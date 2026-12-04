# Leviathan Escape Difficulty Stress Test 0.1

**Status:** TEST / PROVISIONAL  
**Date:** 2026-12-04  
**Purpose:** Examine the interaction between high difficulty, a damaged vehicle penalty, and the provisional skill target reduction. No core rule is changed.

## 1. Fixed assumptions

- The vehicle is damaged but operational.
- The damage penalty is M = -2 to the first-ruler position.
- The skill reduction K is 0...5.
- No other modifiers are applied.
- Four baseline targets are tested: 12 (Extreme), 16 (Impossible), 18 (Straight to Hell), and 20 (Mega-Hell).
- For each D20 face d: X = clamp(d - 2, -19, 40); T = T_base - K; Y = clamp(X - T, -20, 20).
- Every D20 face is enumerated exactly once.

The -2 penalty and K scale remain provisional test assumptions.

## 2. Success probability

| Base difficulty | Base target | K0 | K1 | K2 | K3 | K4 | K5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Extreme | 12 | 35% | 40% | 45% | 50% | 55% | 60% |
| Impossible | 16 | 15% | 20% | 25% | 30% | 35% | 40% |
| Straight to Hell | 18 | 5% | 10% | 15% | 20% | 25% | 30% |
| Mega-Hell | 20 | 0% | 0% | 5% | 10% | 15% | 20% |

## 3. Full category distribution

### Extreme (base target 12)

| K | Success | Minor failure | Failure | Serious | Critical | Catastrophic |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 35% | 30% | 25% | 10% | 0% | 0% |
| 1 | 40% | 30% | 25% | 5% | 0% | 0% |
| 2 | 45% | 30% | 25% | 0% | 0% | 0% |
| 3 | 50% | 30% | 20% | 0% | 0% | 0% |
| 4 | 55% | 30% | 15% | 0% | 0% | 0% |
| 5 | 60% | 30% | 10% | 0% | 0% | 0% |

### Impossible (base target 16)

| K | Success | Minor failure | Failure | Serious | Critical | Catastrophic |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 15% | 30% | 25% | 20% | 10% | 0% |
| 1 | 20% | 30% | 25% | 20% | 5% | 0% |
| 2 | 25% | 30% | 25% | 20% | 0% | 0% |
| 3 | 30% | 30% | 25% | 15% | 0% | 0% |
| 4 | 35% | 30% | 25% | 10% | 0% | 0% |
| 5 | 40% | 30% | 25% | 5% | 0% | 0% |

### Straight to Hell (base target 18)

| K | Success | Minor failure | Failure | Serious | Critical | Catastrophic |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 5% | 30% | 25% | 20% | 15% | 5% |
| 1 | 10% | 30% | 25% | 20% | 15% | 0% |
| 2 | 15% | 30% | 25% | 20% | 10% | 0% |
| 3 | 20% | 30% | 25% | 20% | 5% | 0% |
| 4 | 25% | 30% | 25% | 20% | 0% | 0% |
| 5 | 30% | 30% | 25% | 15% | 0% | 0% |

### Mega-Hell (base target 20)

| K | Success | Minor failure | Failure | Serious | Critical | Catastrophic |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0% | 25% | 25% | 20% | 15% | 15% |
| 1 | 0% | 30% | 25% | 20% | 15% | 10% |
| 2 | 5% | 30% | 25% | 20% | 15% | 5% |
| 3 | 10% | 30% | 25% | 20% | 15% | 0% |
| 4 | 15% | 30% | 25% | 20% | 10% | 0% |
| 5 | 20% | 30% | 25% | 20% | 5% | 0% |

## 4. Important discovery: zero mathematical success chance

At base target 20 with M=-2 and K=0 or K=1, the maximum possible first-ruler position is 18. The target is therefore unreachable, and the success probability is exactly 0%.

This is not the same as the prior physical-impossibility check:
- Physical impossibility means the action cannot be attempted in the fiction and receives no roll.
- Zero mathematical success chance means the action is physically attemptable, but the current target/modifier combination has no successful D20 result.

The current base rules do not explicitly decide whether this second situation is allowed or whether modifier/target limits should prevent it. Do not silently change the rules; this requires a design decision.

## 5. Design findings

1. A fixed negative equipment modifier can eliminate all successful outcomes at the highest target.
2. Relevant skill can restore some success probability, but at Mega-Hell with -2 damage penalty even K5 reaches only 20%.
3. Catastrophic outcomes remain reachable at Mega-Hell for K0, K1, and K2, then disappear as the target falls.
4. The second-ruler categories shift as expected from the target and modifier arithmetic. No additional consequence multiplier was applied.
5. The table shows why difficulty assignment matters: an Extreme maneuver with a -2 penalty has no critical or catastrophic categories available, while Mega-Hell can produce both.
6. A damaged but operational vehicle should not automatically receive the same penalty in every situation. The penalty must reflect how the damage affects the specific maneuver.

## 6. Questions for later decision

- Is a 0% mathematical success chance acceptable for a physically possible action?
- Should a check be reclassified as physically impossible only when the action itself cannot occur, or can severe circumstances make it mechanically hopeless while still rollable?
- Should skill reduction K remain linear and capped at 5?
- Should the same damaged vehicle impose different modifiers for acceleration, turning, diving, or emergency braking?
- Should the actual Leviathan encounter difficulty depend on distance, surprise, terrain, and available escape space rather than assigning one fixed difficulty to every escape attempt?

**No final rule is approved by this test.**
