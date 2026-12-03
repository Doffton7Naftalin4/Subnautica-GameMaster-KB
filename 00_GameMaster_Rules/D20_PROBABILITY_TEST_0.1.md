# D20 Probability Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Establish the exact probability calculation for the current D20 resolution and provisional second-ruler categories.  
**No difficulty mapping is assumed in this document.**

## 1. Probability rule

A standard D20 has 20 equally likely results. For a target (T\) and total modifier (M\), enumerate every die result (d\in\{1,…,20\}\):

\[
X=\operatorname{clamp}(d+M,-19,40)
\]

\[
Y=\operatorname{clamp}(X-T,-20,20)
\]

Classify (Y\) using the provisional second-ruler outcome bands. For any category:

\[
P(\text{category})=\frac{N_{\text{category}}}{20}\cdot100\%
\]

where (N_{\text{category}}\) is the number of D20 faces that produce that category.

Because the die has 20 equally likely faces, ordinary probability steps are 5 percentage points. Clamping can make multiple die faces produce the same ruler position; each face still counts separately.

**Automatic success exception:** if (T=1\) and there are no modifiers, the base rule gives automatic success without rolling. The first row below therefore shows 100% automatic success, not a rolled probability.

## 2. Baseline probabilities with no modifiers

This table enumerates the D20 for every target from 1 to 20 with (M=0\), applying the automatic-success exception at target 1.

| Цель | Успех | Незначительная | Неудача | Серьёзная | Критическая | Катастрофическая |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 100% | 0% | 0% | 0% | 0% | 0% |
| 2 | 95% | 5% | 0% | 0% | 0% | 0% |
| 3 | 90% | 10% | 0% | 0% | 0% | 0% |
| 4 | 85% | 15% | 0% | 0% | 0% | 0% |
| 5 | 80% | 20% | 0% | 0% | 0% | 0% |
| 6 | 75% | 25% | 0% | 0% | 0% | 0% |
| 7 | 70% | 30% | 0% | 0% | 0% | 0% |
| 8 | 65% | 30% | 5% | 0% | 0% | 0% |
| 9 | 60% | 30% | 10% | 0% | 0% | 0% |
| 10 | 55% | 30% | 15% | 0% | 0% | 0% |
| 11 | 50% | 30% | 20% | 0% | 0% | 0% |
| 12 | 45% | 30% | 25% | 0% | 0% | 0% |
| 13 | 40% | 30% | 25% | 5% | 0% | 0% |
| 14 | 35% | 30% | 25% | 10% | 0% | 0% |
| 15 | 30% | 30% | 25% | 15% | 0% | 0% |
| 16 | 25% | 30% | 25% | 20% | 0% | 0% |
| 17 | 20% | 30% | 25% | 20% | 5% | 0% |
| 18 | 15% | 30% | 25% | 20% | 10% | 0% |
| 19 | 10% | 30% | 25% | 20% | 15% | 0% |
| 20 | 5% | 30% | 25% | 20% | 15% | 5% |

All values are exact multiples of 5%; each row totals 100%.

## 3. Example: target 10

| Modifier | Success | Minor failure | Failure | Serious failure | Critical failure | Catastrophic failure |
|---:|---:|---:|---:|---:|---:|---:|
| −5 | 30% | 30% | 25% | 15% | 0% | 0% |
| 0 | 55% | 30% | 15% | 0% | 0% | 0% |
| +3 | 70% | 30% | 0% | 0% | 0% | 0% |
| +10 | 100% | 0% | 0% | 0% | 0% | 0% |

These are arithmetic examples, not recommendations for how skills or difficulty should modify a check.

## 4. Important interpretation

- Target and modifier change the distribution of D20 outcomes.
- The second-ruler result determines success/failure and its provisional category.
- The first-ruler index is calculated from the same position (X\); it does not create an independent random event.
- A probability of catastrophic failure is not automatically a probability of death. The fiction and the consequence rules determine what the category means in a particular scene.
- Difficulty must not be added as a second modifier if it has already been represented by the target or another modifier.

## 5. What remains undefined

The ten difficulty orders are known, but their mathematical effect is not yet specified. This document deliberately does not assign arbitrary bonuses or penalties to them.

Before integrating difficulty, define whether each difficulty order changes:
1. the target (T\);
2. the modifier total (M\);
3. the consequence ceiling or another consequence-only parameter;
4. or a carefully separated combination that does not count the same factor twice.

The probability engine can then enumerate all 20 D20 faces for every target/modifier combination. No Monte Carlo approximation is needed for a single D20 check.

## 6. Implementation status

This is a test specification only. It does not mean the probability calculator or the rules are implemented in RPG Terminal.
