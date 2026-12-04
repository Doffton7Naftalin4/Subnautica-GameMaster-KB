# D20 RESPONSE-STAGE SCENARIO MATRIX 0.1

Status: TEST / PROVISIONAL. Scenario validation only; no numeric mitigation formula is approved.

## Objective

Test whether the proposed distinction between initial consequences and post-outcome response behaves consistently across different skill levels and circumstances.

## Core test model

For each scenario, record separately:

- **Outcome:** success/failure and category, determined by the second ruler.
- **Initial consequence:** what happened immediately, evaluated by the first ruler within the category limit.
- **Response:** what the character recognizes and attempts after the initial consequence.
- **Final condition:** what remains after the response, considering time, equipment, environment, and injury type.

The initial injury and the final condition must not be conflated.

## Scenario matrix

| ID | Character | Initial event | Response conditions | Expected result |
|---|---|---|---|---|
| R1 | Novice | Moderate bleeding wound | Does not recognize severity; no effective treatment | Bleeding continues; condition may worsen |
| R2 | Trained | Same moderate wound | Recognizes danger; basic supplies available | Takes a reasonable stabilizing measure; some risk remains |
| R3 | Master | Same moderate wound | Recognizes danger; suitable supplies available; enough time | Stops or substantially reduces bleeding; wound remains |
| R4 | Master | Same moderate wound | No supplies available | Knowledge improves choices, but cannot provide missing equipment |
| R5 | Master | Same moderate wound | Immediate threat prevents treatment | Response is delayed or incomplete; danger remains |
| R6 | Novice | Severe wound | Suitable supplies available | Supplies alone do not guarantee correct treatment; poor response remains possible |
| R7 | Master | Severe wound | Suitable supplies available | Better chance of stabilization, but no automatic full recovery |
| R8 | Master | Severe wound | Critical blood loss has already occurred before response | Treatment may stop further loss but cannot automatically undo prior damage |
| R9 | Any rank | Catastrophic outcome defined as immediately fatal by the second ruler | Any ordinary treatment response | No arbitrary reversal of the fatal outcome |
| R10 | Master | Minor wound | Enough time and supplies | Efficient response; no need to inflate the event into a major complication |

## Invariants checked

1. **Same initial event, same initial injury:** skill does not retroactively erase the wound.
2. **Different response competence, different possible final condition:** expertise can reduce deterioration.
3. **Equipment constraint:** knowledge cannot conjure missing tools or supplies.
4. **Time constraint:** delayed treatment can leave consequences that later treatment cannot fully reverse.
5. **Severity constraint:** severe injuries remain severe even when managed well.
6. **Category constraint:** response cannot override a fatal/catastrophic outcome already defined as unavoidable by the second ruler.
7. **Causality:** complications must follow from the injury, delay, environment, or response—not be assigned arbitrarily.
8. **No double counting:** the same expertise must not be applied twice to the same causal step.

## Important distinction: passive competence vs a separate action

The matrix exposes a rule choice that must be resolved before numeric formulas:

- **Routine response:** a trained character may perform simple, low-risk, familiar first aid without a separate uncertain check, provided the required time and supplies are available.
- **Consequential response:** complex treatment, treatment under pressure, treatment with scarce supplies, or treatment where failure could cause major harm may require a separate action and check.

This is a candidate rule, not yet approved.

## Relationship to the two rulers

The two rulers continue to resolve the original attempted action. A post-injury treatment action is a new action if it is uncertain and consequential; it should receive its own resolution rather than retroactively changing the original roll.

The final condition can be described after the response, but the original outcome category and initial consequence remain recorded.

## Result

The scenario matrix supports a staged model:

**Original action → initial outcome/consequence → response → final condition.**

It also shows why one target-normalization formula cannot, by itself, fully represent post-injury treatment. A separate response stage is needed if the system is to model the novice/master example without confusing the original injury with later mitigation.

No numeric formula, passive-treatment threshold, or universal skill-to-mitigation conversion is approved by this test.
