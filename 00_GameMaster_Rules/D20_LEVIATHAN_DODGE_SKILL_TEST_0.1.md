# Leviathan Dodge — Skill Progression Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Record a probability test of the proposed skill-reduction scale against the most dangerous difficulty order.  
**Scope:** This is a mathematical scenario test, not a finalized rule and not a narrative determination of exact injuries or death.

## 1. Scenario and assumptions

A character attempts to dodge a Leviathan's attack.

- Difficulty order: **Мега-ад** (rank 10).
- Approved baseline target: **20**.
- Situational D20 modifiers: **0**.
- Proposed skill reduction: K = 0…5.
- Final target: T = max(1, 20 - K).
- D20 faces 1…20 are equally likely.
- Second-ruler result: Y = D20 - T, clamped to the existing legal range if needed. In this scenario no clamp changes the listed results.
- Provisional outcome bands:
  - Y = -1…-6 — minor failure.
  - Y = -7…-11 — failure.
  - Y = -12…-15 — serious failure.
  - Y = -16…-18 — critical failure.
  - Y = -19…-20 — catastrophic failure.
  - Y = 0 — exact result; positive values are successes.
- For this particular table, all successful results are grouped as **success**.

## 2. Proposed skill scale under test

| Skill stage | K |
|---|---:|
| No training | 0 |
| Novice | 1 |
| Trained | 2 |
| Experienced | 3 |
| Expert | 4 |
| Master | 5 |

This scale has not yet been approved as a permanent rule.

## 3. Exact D20 outcome distribution

Each D20 face represents 5 percentage points.

| Skill stage | K | Final target | Success | Minor failure | Failure | Serious failure | Critical failure | Catastrophic failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| No training | 0 | 20 | 5% | 30% | 25% | 20% | 15% | 5% |
| Novice | 1 | 19 | 10% | 30% | 25% | 20% | 15% | 0% |
| Trained | 2 | 18 | 15% | 30% | 25% | 20% | 10% | 0% |
| Experienced | 3 | 17 | 20% | 30% | 25% | 20% | 5% | 0% |
| Expert | 4 | 16 | 25% | 30% | 25% | 20% | 0% | 0% |
| Master | 5 | 15 | 30% | 30% | 25% | 15% | 0% | 0% |

All rows sum to 100%. The figures are exact enumeration of all 20 D20 faces, not a simulation.

## 4. Interpretation

1. Increasing K improves the success probability by 5 percentage points per skill step in this scenario.
2. Minor failure remains at 30% across the tested targets because the provisional minor-failure band contains six D20 results for each of these targets.
3. The ordinary failure band remains at 25% across the tested targets.
4. The most dangerous failure bands become progressively less likely as the target falls:
   - Catastrophic failure disappears at K=1.
   - Critical failure disappears at K=4.
5. A master still has a 70% total probability of failure in this extreme scenario, including 15% serious failure. Skill therefore does not make the character invulnerable in this model.

## 5. Design concern requiring further testing

The test exposes a possible balance issue: reducing the target through skill can remove the highest failure categories entirely. This may be appropriate for a highly trained character, or it may represent too much protection against an extreme threat.

Do not add an arbitrary catastrophic-failure floor or other exception yet. First test the interaction with the first ruler and with concrete scenarios. Any later safeguard must preserve the rule that skill improves competence without granting immunity, and must not double-count the same factor.

## 6. First-ruler interaction — not resolved here

The first ruler has a separate role:
- On failure, it evaluates consequence severity within the category selected by the second ruler.
- It cannot turn failure into success or cancel a catastrophic result.
- On success, it evaluates execution quality.
- Consequences must remain causally grounded in the situation.

This test does not finalize the first-ruler formula, consequence ranges, or exact narrative effects. A low-severity result cannot be used to erase a catastrophic category established by the second ruler.

## 7. Current decisions and open items

**Approved**
- Ten difficulty orders map to baseline targets 2, 4, 6, …, 20.

**Still provisional**
- Skill stages and K values (0…5).
- The outcome-category bands used for this test.
- Whether target reduction is the final way to represent skill.
- How the first ruler assigns severity within a failure category.
- Exact narrative consequences of a Leviathan encounter.

**Next test**
Compare the proposed skill scale against the first ruler in concrete scenes, then test whether the same K scale behaves sensibly for ordinary repairs, scanning a predator, and dangerous dives. Do not mark the skill system final until these tests are reviewed.