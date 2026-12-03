# D20 First Ruler — Category-Bounded Severity Test 0.2

**Status:** TEST / PROVISIONAL  
**Supersedes as a candidate calculation:** the ceiling-only consequence calculation in First Ruler Test 0.1.  
**Does not change:** the base D20 mechanics or the provisional second-ruler category bands.

## 1. Why revise the 0.1 consequence calculation?

The first proposal used a category ceiling:

\[
S=P\cdot\frac{C}{100}
\]

This preserved variation inside a category, but it allowed a catastrophic failure to receive a severity index of zero. That could make the first ruler appear to erase the danger category established by the second ruler.

The revised candidate gives each failure category its own severity interval. The second ruler selects the interval; the first ruler selects a position inside it. This prevents a catastrophic category from being reduced to a minor consequence.

## 2. Raw first-ruler position index

For a failure, (X<T\). The legal failure interval is:

\[
-19\le X\le T-1
\]

Calculate:

\[
P=100\cdot\frac{X+19}{T+18}
\]

This gives (P=0\) at the lowest first-ruler position and (P=100\) at the highest failure position for that target.

## 3. Category severity intervals

The provisional second-ruler category selects a severity interval:

| Second-ruler failure category | Severity interval |
|---|---:|
| Незначительная неудача | 0…20 |
| Неудача | 20…40 |
| Серьёзная неудача | 40…60 |
| Критическая неудача | 60…80 |
| Катастрофическая неудача | 80…100 |

The category remains attached to the result. Shared numerical boundaries do not merge categories; the second-ruler category label is authoritative.

Let (L\) be the lower bound and (U\) the upper bound for the selected category:

\[
S=L+(U-L)\cdot\frac{P}{100}
\]

Properties:
- (S\) always remains inside the interval assigned to the second-ruler category.
- Higher first-ruler positions increase severity within the same category.
- A low first-ruler value cannot turn a catastrophic category into a minor category.
- The category still does not prescribe a specific injury or event; consequences must be causal and context-sensitive.

The interval endpoints are provisional design values. They require gameplay validation.

## 4. Successful action: quality index

When (X\ge T\), calculate execution quality separately:

\[
Q=100\cdot\frac{X-T}{40-T}
\]

- (Q=0\) at the exact success threshold (X=T\).
- (Q=100\) at the upper first-ruler boundary (X=40\).
- (Q\) increases monotonically as (X\) increases.
- Success remains determined only by the second ruler.

The target-1/no-modifier automatic-success case has no rolled position. Until a rule is explicitly chosen, do not invent a random quality value for it; record quality as “not rolled / automatic success”.

## 5. Exhaustive boundary test

A deterministic check covered all (20\times60=1,200\) combinations of legal target values and first-ruler positions.

Results:
- All 590 failure combinations stayed inside the severity interval assigned to their second-ruler category.
- Severity never decreased when the first-ruler position increased while remaining inside the same category.
- All 610 success combinations produced a quality index within 0…100.
- Quality never decreased as the first-ruler position increased.
- No denominator is zero for legal targets: (T+18\) is 19…38 and (40-T\) is 20…39.

## 6. Important interpretation

The first and second ruler readings are linked by the same position:

\[
Y=\operatorname{clamp}(X-T,-20,20)
\]

The second ruler therefore determines which failure interval applies. The first ruler grades the result inside that interval. Neither ruler creates a second independent random roll.

The category intervals are a safeguard against erasing the severity established by the second ruler. They do not mean every catastrophic failure causes death; the scene determines whether death is a plausible or already established consequence.

## 7. Still unresolved

1. Whether the proposed severity intervals 0…20, 20…40, 40…60, 60…80, 80…100 feel correct in play.
2. Whether the quality index should have named grades.
3. How difficulty and skills should affect target and consequence severity without double-counting.
4. How automatic success at target 1 should be represented in the quality display.
5. Whether any nonlinear curve is needed. The current formula is a linear baseline, not a claim that real consequences scale linearly.

## 8. Implementation status

This is a test proposal only. It is not implemented in RPG Terminal and does not replace the established base rules.


## 9. Worked examples

### Target 8, no modifiers

- D20 = 1: (X=1\), (Y=-7\), Failure category. Raw (P\approx76.9\); final category-bounded severity (S\approx35.4\).
- D20 = 2: (X=2\), (Y=-6\), Minor failure. Raw (P\approx80.8\); final severity (S\approx16.2\).
- D20 = 7: (X=7\), (Y=-1\), Minor failure. Raw (P=100\); final severity (S=20\).

The category changes at the boundary, so the category-bounded severity index can step down when the second-ruler category improves. Within each category, higher first-ruler positions increase severity.

### Target 20, no modifiers

- D20 = 1: (Y=-19\), Catastrophic failure; (S\approx90.5\).
- D20 = 2: (Y=-18\), Critical failure; (S\approx71.1\).
- D20 = 5: (Y=-15\), Serious failure; (S\approx52.6\).
- D20 = 9: (Y=-11\), Failure; (S\approx34.7\).
- D20 = 14: (Y=-6\), Minor failure; (S\approx17.4\).
- D20 = 20: (Y=0\), exact success; (Q=0\).

These examples illustrate that the second-ruler category has priority, while the first ruler grades the result within that category.
