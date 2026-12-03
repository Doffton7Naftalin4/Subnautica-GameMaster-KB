# D20 Outcome Gradations — Test Scale 0.1

**Status:** TEST / PROVISIONAL  
**Approval:** Not final; boundaries and category names may change after gameplay tests.  
**Purpose:** Record a candidate interpretation scale for the second D20 ruler without changing the established resolution mechanics.

## 1. Compatibility with the base resolution system

This test scale does not replace or modify the existing rules:

- First ruler: `−19…40`.
- Second ruler: `−20…+20`.
- Target value: integer `1…20`.
- Modifiers are combined algebraically into one total.
- The second ruler determines the action outcome.
- The first ruler separately evaluates execution quality on success or consequence severity on failure.

The test scale only classifies the final value on the second ruler.

## 2. Provisional failure categories

| Second-ruler result | Test category | Intended meaning |
|---:|---|---|
| `−1…−6` | Minor failure | Small miss; limited complication |
| `−7…−11` | Failure | The action fails and the situation worsens |
| `−12…−15` | Serious failure | Significant damage or dangerous complication |
| `−16…−18` | Critical failure | Very dangerous outcome; life may be at risk |
| `−19…−20` | Catastrophic failure | Extremely severe outcome; death may be possible |

These labels describe the severity band, not a mandatory event. Actual consequences must follow from the action, environment, character, and established fiction. The first ruler may adjust consequence severity only within the limits of the failure category; it cannot turn a failure into success or cancel a catastrophic outcome where the second ruler has established one.

## 3. Provisional success categories

| Second-ruler result | Test category | Intended meaning |
|---:|---|---|
| `0` | Exact result | The target is reached exactly |
| `+1…+5` | Minor success | The target is achieved with a small margin |
| `+6…+10` | Solid success | The target is exceeded comfortably |
| `+11…+15` | Major success | The result substantially exceeds the target |
| `+16…+20` | Exceptional success | The check produces the strongest positive margin |

Success category does not determine execution quality. A successful action can still have a high cost, damage equipment, cause injury, or create a complication when that outcome is causally justified. The first ruler evaluates execution quality separately.

## 4. Safeguards

- A category does not prescribe a specific injury, damage, or narrative event.
- Consequences must be causally connected to the attempted action and the situation.
- Difficulty may affect the cost of mistakes in a separate, carefully tested layer; it must not be counted twice.
- Character experience and skills may help in relevant situations, but do not guarantee safety or victory.
- A strong first-ruler result cannot override the outcome category established by the second ruler.
- Physically impossible actions remain impossible regardless of the roll.
- The game engine, not the language model, must generate random rolls and perform the arithmetic.

## 5. Test examples

These examples illustrate category lookup only; they do not prescribe narrative consequences:

- `−3` → Minor failure.
- `−9` → Failure.
- `−14` → Serious failure.
- `−17` → Critical failure.
- `−20` → Catastrophic failure.
- `0` → Exact result.
- `+3` → Minor success.
- `+8` → Solid success.
- `+13` → Major success.
- `+19` → Exceptional success.

## 6. Open questions for testing

1. Are the five failure bands distributed appropriately in actual gameplay?
2. Are the success bands useful and distinct in play?
3. Do the category boundaries produce sensible outcomes across all ten difficulty orders?
4. Does the first ruler adjust consequences and execution quality without overriding the second ruler?
5. Does any category create unintended automatic death, immunity, or other extreme outcomes?

## 7. Implementation status

This document is a test proposal only. It does **not** mean that these categories or formulas have been approved, or that they are implemented in the application. The existing base-resolution documents remain authoritative until this proposal is tested and explicitly approved.
