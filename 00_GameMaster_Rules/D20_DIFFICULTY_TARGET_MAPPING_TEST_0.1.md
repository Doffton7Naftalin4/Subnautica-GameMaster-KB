# Ten Difficulty Orders — Target Mapping Test 0.1

**Status:** APPROVED for the ten-level baseline target mapping; skill reduction K and failure-category distribution remain provisional.  
**Purpose:** Propose a simple mathematical mapping from the ten named difficulty orders to the existing target range 1…20.  
**No change is made to the base D20 mechanics.**

## 1. Proposed mapping

Use the difficulty order to select a baseline target:

\[
T_{base}=2L
\]

where (L\) is the difficulty rank from 1 through 10.

| Rank | Difficulty order | Baseline target |
|---:|---|---:|
| 1 | Простейшая | 2 |
| 2 | Лёгкая | 4 |
| 3 | Средняя | 6 |
| 4 | Непростая | 8 |
| 5 | Высокая | 10 |
| 6 | Экстрим | 12 |
| 7 | Самоубийство | 14 |
| 8 | Невозможная | 16 |
| 9 | Прямо в ад | 18 |
| 10 | Мега-ад | 20 |

The mapping uses all ten difficulty orders and the full ordinary target range from 2 to 20 in equal steps. Target 1 remains available for actions that are effectively automatic under the base rule.

## 2. Baseline probabilities with no modifiers

For an ordinary check with no modifiers, success occurs when the D20 result is at least the target. Thus:

\[
P(\text{success})=\frac{21-T}{20}\times100\%
\]

| Difficulty | Target | Success | Failure |
|---|---:|---:|---:|
| Простейшая | 2 | 95% | 5% |
| Лёгкая | 4 | 85% | 15% |
| Средняя | 6 | 75% | 25% |
| Непростая | 8 | 65% | 35% |
| Высокая | 10 | 55% | 45% |
| Экстрим | 12 | 45% | 55% |
| Самоубийство | 14 | 35% | 65% |
| Невозможная | 16 | 25% | 75% |
| Прямо в ад | 18 | 15% | 85% |
| Мега-ад | 20 | 5% | 95% |

Every increase of one difficulty rank reduces baseline success probability by exactly 10 percentage points.

## 3. Provisional failure-category distribution

Using the current provisional second-ruler bands and no modifiers:

| Difficulty | Minor failure | Failure | Serious | Critical | Catastrophic |
|---|---:|---:|---:|---:|---:|
| Простейшая | 5% | 0% | 0% | 0% | 0% |
| Лёгкая | 15% | 0% | 0% | 0% | 0% |
| Средняя | 25% | 0% | 0% | 0% | 0% |
| Непростая | 30% | 5% | 0% | 0% | 0% |
| Высокая | 30% | 15% | 0% | 0% | 0% |
| Экстрим | 30% | 25% | 0% | 0% | 0% |
| Самоубийство | 30% | 25% | 10% | 0% | 0% |
| Невозможная | 30% | 25% | 20% | 0% | 0% |
| Прямо в ад | 30% | 25% | 20% | 10% | 0% |
| Мега-ад | 30% | 25% | 20% | 15% | 5% |

The table shows why the second-ruler categories matter: as difficulty rises, not only does failure become more likely, but more dangerous failure bands become reachable.

## 4. How skills and circumstances should interact

Proposed separation of responsibilities:

- Difficulty order selects the baseline target.
- Relevant character skill/experience may reduce the target, if justified by the specific task.
- Environmental, equipment, injury, and other situational modifiers may alter the D20 position through the existing modifier total.
- The same factor must not both reduce the target and add a positive D20 modifier.
- No separate difficulty multiplier is added to consequence severity in this first test. Difficulty already affects the target and therefore the outcome distribution. A separate consequence-cost layer can be considered only if gameplay tests show it is needed and it does not double-count difficulty.

Proposed target calculation:\n\n\\[\nT_{final}=\\max(1,T_{base}-K)\n\\]\n\nwhere \\(K\\) is a relevant, justified skill/experience reduction. The numeric scale for \\(K\\) is not defined yet. Do not also add the same skill benefit to the D20 modifier total. Target adjustments must remain within the legal target range 1…20. The automatic-success rule at target 1 applies only when there are no modifiers, exactly as specified in the base rule.

## 5. Why this is a candidate, not a final rule

This mapping is mathematically simple and evenly spaced, but its game balance still needs scenario tests:
- Is 95% baseline success suitable for Простейшая?
- Is 5% baseline success suitable for Мега-ад?
- Does Невозможная at 25% baseline success feel appropriately difficult?
- How much should relevant skill reduce a target without trivializing high difficulty?
- Should certain tasks have a difficulty ceiling or remain physically impossible regardless of target?

The labels do not override physical possibility. An impossible physical action remains impossible and should not receive a roll merely because a difficulty rank exists.

## 6. Implementation status

The ten-level mapping in Sections 1–2 is approved as the baseline difficulty-to-target rule. The provisional failure-category distribution and the numeric skill/experience reduction K are not approved by this decision. This document does not update the application.
