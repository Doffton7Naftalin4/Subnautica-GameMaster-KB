# D20 First Ruler — Consequence and Quality Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Define a mathematically bounded first-ruler index for consequence severity on failure and execution quality on success.  
**Compatibility:** This proposal does not replace the base D20 resolution or approve the provisional second-ruler categories.

## 1. Existing geometry

- First-ruler position: (X\), clamped to \(-19…40\).
- Target: (T\), integer \(1…20\).
- Second-ruler reading: (Y=X-T\), clamped to \(-20…+20\).
- The second ruler determines outcome and its category.
- The first ruler supplies a severity/quality index after the outcome is known.

**Important mathematical property:** (Y=X-T\). Therefore the two ruler readings are not independent random results. They are two interpretations of the same first-ruler position relative to the target. The first ruler can grade the result differently, but it does not create a second independent roll.

## 2. Failure: raw consequence index

A failure occurs when (X<T\), equivalently (Y<0\).

The valid first-ruler failure interval is:

\[
-19\le X\le T-1
\]

Normalize the position to a raw index:

\[
P=100\cdot\frac{X+19}{T+18}
\]

Properties:
- At (X=-19\), (P=0\).
- At (X=T-1\), (P=100\).
- The result is always between 0 and 100.
- Higher first-ruler positions mean heavier potential consequences, matching the agreed direction of the negative side.
- A zero index means the lightest consequence permitted by the fiction, not automatically no consequence.

## 3. Provisional category ceilings

The second-ruler failure category limits the maximum consequence index. Category lookup uses the clamped second-ruler reading \(Y\). If the raw difference \(X-T\) is below \(-20\), the second ruler reads \(-20\), while the first-ruler position \(X\) still distinguishes how far down the first ruler the result lies. The current test ceilings are:

| Second-ruler category | Provisional ceiling (C\) |
|---|---:|
| Minor failure | 20 |
| Failure | 40 |
| Serious failure | 60 |
| Critical failure | 80 |
| Catastrophic failure | 100 |

These ceiling values are provisional test values, not approved final constants.

To preserve variation within a category, do **not** use \(\min(P,C)\): that would flatten many results to the same ceiling. Instead use:

\[
S=P\cdot\frac{C}{100}
\]

Properties:
- (0\le S\le C\).
- The first ruler continues to distinguish outcomes within the same category.
- The category controls the maximum permitted severity.
- The formula does not force a consequence to reach the category ceiling.

The index is not a direct injury table. The actual event must remain causally grounded in the action and scene. If the established fiction makes a consequence unavoidable or fatal, a low index cannot rewrite that fact.

## 4. Success: execution-quality index

A success occurs when (X\ge T\), equivalently (Y\ge0\).

The valid first-ruler success interval is:

\[
T\le X\le40
\]

Normalize quality:

\[
Q=100\cdot\frac{X-T}{40-T}
\]

Properties:
- At (X=T\), (Q=0\): the action just reaches the required threshold; this means minimum sufficient execution, not failure.
- At (X=40\), (Q=100\).
- The result is always between 0 and 100.
- Higher values mean better execution.
- Reaching the goal does not automatically imply excellent execution.

Special case: when target (T=1\) and there are no modifiers, the base rule grants automatic success without a roll. In that case there is no rolled first-ruler quality value; the GameMaster should not invent one.

## 5. Boundary checks

| Case | Expected result |
|---|---:|
| Failure, (X=-19\), any target | (P=0\) |
| Failure, (X=T-1\) | (P=100\), then category ceiling applies |
| Success, (X=T\) | (Q=0\) |
| Success, (X=40\), any target | (Q=100\) |

Both denominators are always positive for legal targets:
- Failure denominator: (T+18\), range 19…38.
- Success denominator: (40-T\), range 20…39.

## 6. Illustrative failure examples

For target (T=20\):
- (X=19\), second-ruler result (-1\): raw (P=100\); in the provisional minor-failure category, (S=20\).
- (X=14\), second-ruler result (-6\): raw (P\approx84.2\); in the same category, (S\approx16.8\).
- (X=0\), second-ruler result (-20\): raw (P\approx50\); in the provisional catastrophic category, (S\approx50\).

For target (T=1\):
- (X=0\), second-ruler result (-1\): raw (P=100\); provisional minor-failure index (S=20\).
- (X=-19\), second-ruler result (-20\): raw (P=0\); provisional catastrophic-failure index (S=0\), meaning the lightest consequence allowed by the actual scene—not an automatic cancellation of an already established fatal outcome.

These examples intentionally show that the category sets a ceiling, while the first-ruler position can soften consequences where the fiction permits it.

## 7. Success examples

For target (T=10\):
- (X=10\): (Q=0\), minimum sufficient execution.
- (X=20\): (Q\approx33.3\).
- (X=30\): (Q\approx66.7\).
- (X=40\): (Q=100\).

## 8. What this version does not decide

This proposal does not yet:
1. Convert an index into a specific injury, equipment damage, or narrative event.
2. Establish final consequence ceilings for the five failure categories.
3. Establish named quality grades for the success index.
4. Define the effect of the ten difficulty orders.
5. Define how skills and experience alter targets or consequence calculations.
6. Add a nonlinear curve. This is a linear baseline for testing; any curve must be justified by edge-case and gameplay tests rather than chosen arbitrarily.
7. Calculate probabilities for every difficulty/target/modifier combination.

## 9. Required tests before approval

- Test every target from 1 through 20.
- Test every first-ruler position from -19 through 40, including positions where the second-ruler reading saturates at -20 or +20.
- Verify that failure indices stay within their category ceilings.
- Verify that success quality stays within 0…100.
- Verify that increasing (X\) never decreases raw failure severity or success quality.
- Test the automatic-success case at target 1 with no modifiers.
- Enumerate D20 outcomes for representative modifier totals and all ten difficulty orders once their mathematical role is defined.
- Check that no rule double-counts difficulty or skill modifiers.

**Implementation status:** Specification proposal only. No application code is changed by this document.
