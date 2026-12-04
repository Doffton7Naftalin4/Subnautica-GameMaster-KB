# D20 CONSEQUENCE MITIGATION AND SKILL INTERACTION AUDIT 0.1

Status: TEST / PROVISIONAL. This document records a design audit, not an approved final formula.

## Purpose

Clarify how character experience can change the consequences of an adverse outcome. The motivating example:

- A novice is wounded and continues bleeding because they do not recognize or manage the injury effectively.
- A master receives a comparable wound, recognizes the danger, and takes appropriate measures to stop the bleeding.

The distinction is not necessarily that the master was never wounded. The distinction is that the master can prevent the initial injury from developing into a worse condition.

## Established two-ruler responsibilities

- The second ruler determines whether the attempted action succeeds or fails and determines the outcome category.
- The first ruler evaluates execution quality on success and the severity of consequences on failure, within the limits of the second-ruler category.
- The first ruler cannot turn failure into success or cancel a catastrophic outcome.
- Experience must not make a character invulnerable.

## Finding: the current skill/first-ruler formula does not explicitly represent treatment or mitigation

The current tested normalization is:

`P = 100 * (X + 19) / (T + 18)`

where X is the first-ruler position and T is the skill-adjusted target.

This formula changes the severity index when T changes, even if X stays fixed and the second-ruler outcome remains in the same failure category. The prior exhaustive audit found this behavior in 6,559 of 6,709 adjacent skill-rank comparisons where both results remained failures in the same category.

That mathematical behavior could represent changing expectations, but it does not directly represent the novice/master example. It does not describe the character noticing a wound, applying pressure, using a bandage, or preventing further blood loss. It only changes a normalized score.

Therefore, the formula should not be treated as a complete model of consequence mitigation.

## Proposed conceptual separation for further tests

Keep the following concepts distinct:

1. **Initial outcome:** determined by the second ruler and its category.
2. **Initial consequence severity:** determined by the first ruler, subject to the category's limits.
3. **Response/mitigation:** what the character can do after the consequence begins, based on relevant knowledge, available equipment, time, and the character's response.
4. **Final condition:** the state after the response, including any remaining injury and any complications caused by delay or poor treatment.

This creates two different ways experience can matter:

- **Prevention during the attempted action:** a relevant skill may improve the chance or quality of the original action, if that skill genuinely applies.
- **Mitigation after an adverse outcome:** relevant experience may help recognize the problem and reduce its further development.

These are different causal stages. Applying both effects automatically to the same skill in the same check could double-count expertise. A future rule must say when the skill is being used for prevention and when it is being used for response.

## Example test cases

### Case A — novice

- The character suffers a wound.
- The wound itself is not automatically erased or downgraded.
- The novice does not recognize the seriousness or responds ineffectively.
- Blood loss continues; the final condition worsens over time.

### Case B — master

- The character suffers a comparable wound.
- The wound itself is not automatically erased.
- The master recognizes the danger and takes an appropriate measure.
- Blood loss is stopped or reduced if the character has the necessary means and enough time.
- The character remains wounded; treatment does not imply instant healing.

### Case C — master without equipment

- The character recognizes the danger.
- The necessary treatment item is unavailable.
- Knowledge still helps the character choose a better response, but cannot create missing equipment.
- The final condition may remain dangerous.

### Case D — master under severe time pressure

- The character recognizes the danger.
- An immediate threat prevents proper treatment.
- Expertise may improve the response, but cannot guarantee that the wound is stabilized.
- The situation may require a separate action/check if the response is uncertain and consequential.

### Case E — catastrophic outcome

- The second ruler determines a catastrophic outcome whose consequences are immediately fatal or otherwise beyond the character's ability to mitigate.
- The first ruler and experience cannot arbitrarily reverse that result.
- Mitigation only applies where the established consequence category and the fictional circumstances permit it.

## Design safeguards

- Do not interpret a lower target as universal protection against every consequence.
- Do not allow medical knowledge to improve unrelated skills such as piloting or creature detection.
- Do not let experience erase the original wound when the actual benefit is stopping further deterioration.
- Do not assume treatment succeeds without considering equipment, time, environment, and injury type.
- Do not apply a skill bonus twice to the same causal stage.
- Preserve the second ruler's authority over success/failure and the failure category.
- Preserve the first ruler's authority over initial execution quality or initial consequence severity within that category.

## Questions still open

1. Is basic competent response passive for a sufficiently trained character when the response is simple and the necessary means are present, or should every meaningful response require a separate action/check?
2. Should the first ruler measure only the initial consequence, leaving mitigation to a separate response stage, or should its final displayed value include the result of mitigation?
3. Should one broad skill govern both prevention and response, or should the rules distinguish action skill from treatment/containment skill where appropriate?

## Current conclusion

The user's novice/master example supports the idea that experience can reduce the *development and final severity* of consequences without preventing the initial injury. This is more accurately represented as consequence mitigation than by changing the first-ruler normalization denominator alone.

No final formula is approved by this audit. The existing first-ruler versions 0.1 and 0.2 remain experimental pending a clear decision on how the response stage is represented.
