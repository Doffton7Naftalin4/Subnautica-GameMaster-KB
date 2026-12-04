# D20 Success with Pre-existing Equipment Failure — Test 0.1

**Status:** TEST / PROVISIONAL  
**Related tests:** D20_SUCCESS_WITH_SECONDARY_HAZARD_TEST_0.1.md and D20_SUCCESS_WITH_SECONDARY_HAZARD_TEST_0.2.md  
**Purpose:** Test cases where a character performs an action correctly, but the equipment or system being operated contains a defect that causes a catastrophic outcome.  
**Rule status:** No existing D20 formula or approved rule is changed by this test.

## 1. Core principle

A character can successfully and competently operate a system that is already defective. The system can then fail catastrophically.

**A successful action and high execution quality do not certify that the target equipment is functional or safe.**

Example: a character follows the reactor startup procedure correctly. The reactor starts, so the declared startup action succeeds. A pre-existing internal defect then causes an uncontrolled reaction and explosion. The character may die, despite having performed the procedure correctly.

The explosion is not evidence that the character performed the startup badly. Its cause is the reactor's condition.

## 2. Define the objective precisely

The wording of the declared action matters:

- **"Start the reactor"** — success means the reactor starts. If it starts and then explodes because of an internal defect, the startup succeeded and the later failure is a separate event.
- **"Bring the reactor online and keep it stable"** — stability is part of the objective. If the reactor cannot remain stable, the overall declared objective may not have been achieved.
- **"Safely start the reactor"** — safety is explicitly part of the objective. A catastrophic startup outcome cannot be called a complete success at that broader objective, even if the startup mechanism initially activated.

Do not retroactively broaden or narrow the objective after seeing the roll. Establish what the character is attempting before resolution.

When useful, split a complex task into stages: initiate startup, reach operating state, verify stability, and hand over control. Each stage can have its own outcome and causal events.

## 3. Separate causal sources

Keep these factors distinct:

1. **Operator execution:** knowledge, skill, attention, procedure, and handling.
2. **Equipment condition:** wear, damage, contamination, defective components, prior sabotage, or design flaws.
3. **Operating environment:** power fluctuations, temperature, pressure, flooding, external impacts, and other conditions.
4. **System response:** normal startup, warning, shutdown, runaway, fire, or explosion.
5. **Character outcome:** unharmed, injured, incapacitated, trapped, or dead.

A high operator-quality result can coexist with a catastrophic equipment failure. A low operator-quality result can also occur without an equipment failure. Do not merge these causal dimensions into one quality score.

## 4. Competing models

### Model A — Attribute every catastrophic result to operator quality

**Assessment:** Reject. It unfairly penalizes competent characters and makes equipment condition meaningless.

### Model B — Treat equipment condition as an independent world-state factor

The reactor has a condition state before the action. A defect can be known, suspected, or hidden. If the defect is relevant to startup, it may affect the procedure, trigger a warning, prevent startup, or cause a later malfunction according to its nature.

**Assessment:** Strong default model. Preserves causal attribution and allows competent operation to fail for reasons outside the operator's control.

### Model C — Separate malfunction event check

If a hidden defect has uncertain manifestation, the system may resolve whether it manifests during startup or operation using an appropriate equipment/event model.

**Assessment:** Viable when malfunction timing or manifestation is genuinely uncertain. Do not add a random malfunction roll to every startup. A known deterministic fault should not be made random merely to create suspense.

### Model D — Add another universal line for equipment reliability

**Assessment:** Not justified yet. Equipment condition can be represented as world state and evaluated through domain-specific rules. A new permanent line risks duplicating condition tracking and event resolution.

## 5. Scenario matrix

| # | Operator action | Equipment condition | Outcome | Correct interpretation |
|---|---|---|---|---|
| 1 | Correct startup, high quality | Healthy reactor | Starts and remains stable | Success; no complication |
| 2 | Correct startup, high quality | Hidden critical defect | Starts, then explodes | Startup success; independent equipment failure; operator may die |
| 3 | Correct startup, high quality | Known defect with clear warning | Operator ignores warning | The ignored warning may become an operator decision with its own causal relevance; do not erase the defect |
| 4 | Correct startup | Defect prevents ignition | Reactor does not start | Startup objective fails because of equipment condition, not necessarily poor execution |
| 5 | Poor startup procedure | Healthy reactor with safety interlocks | Interlock blocks activation | Poor execution; safeguards prevent catastrophe |
| 6 | Poor startup procedure | Defective reactor | Malfunction occurs | Both operator error and equipment defect may contribute; avoid counting one cause twice |
| 7 | Correct startup | Defect manifests only after several minutes | Reactor initially runs, then fails | Initial startup succeeded; later event occurs on the timeline |
| 8 | Correct startup | Defect causes automatic emergency shutdown | Reactor stops safely | Startup may have succeeded initially; system protection limits consequences |
| 9 | Correct startup | Defect causes explosion, but operator is behind blast shielding | Reactor explodes; operator survives | Catastrophic equipment loss does not require character death |
| 10 | Correct startup | Defect causes explosion and lethal exposure | Operator dies | Successful competent action followed by fatal equipment failure |
| 11 | Correct repair of a known component | Another unrelated hidden defect remains | System later fails | Repair succeeds; it does not certify every other component |
| 12 | Operator discovers defect before startup | Reactor remains off | No explosion | Detection/prevention succeeds; startup was not attempted or completed |

## 6. Reactor event chain

A coherent record could look like this:

- **Declared objective:** start the reactor.
- **Operator execution:** correct procedure; high quality.
- **Primary result:** startup succeeds; reactor reaches its initial operating state.
- **Pre-existing world state:** hidden internal defect in a critical component.
- **Secondary event:** defect manifests after activation.
- **System consequence:** unstable operation, protective shutdown failure, or explosion — determined by the defect's actual mechanism.
- **Character consequence:** injury, incapacitation, entrapment, or death depending on distance, shielding, compartment layout, and blast/heat effects.
- **Final record:** startup succeeded; reactor failed; character survival is resolved separately.

The defect must have a plausible mechanism. "It was defective" is not sufficient by itself to justify any arbitrary explosion. The nature of the fault determines whether the result is failure to start, warning, shutdown, fire, loss of containment, or explosion.

## 7. Knowledge and responsibility

Distinguish what the character knows from what exists in the world:

- **Known defect:** the character can account for it; knowingly proceeding may be a separate risk decision.
- **Suspected defect:** available evidence may justify inspection or caution.
- **Hidden defect:** the character cannot be penalized for failing to account for information they had no reasonable way to know.
- **Discoverable defect:** inspection may reveal it before startup, if the character chooses and has the means to inspect.

Do not use hidden information to retroactively claim the character made an irrational choice. Do not reveal hidden defects automatically; reveal them through evidence, inspection, symptoms, or the event itself.

## 8. Double-counting controls

- Do not penalize the operator's quality merely because the reactor explodes from an independent defect.
- Do not apply the same defect as both an unexplained startup penalty and a second unexplained explosion cause.
- If the defect already makes startup physically impossible, do not also resolve a successful startup unless the fiction supports partial activation.
- Do not roll separately for every stage if one established event rule already determines the sequence.
- Do not assume a reactor explosion kills everyone in the facility; resolve exposure and protection by location and physical effects.
- Do not let a successful startup erase the reactor's pre-existing damage or certify future reliability.

## 9. Provisional recommendation

Keep the existing two-line D20 resolution unchanged.

Represent equipment reliability and defects as **world-state data**, not as a hidden component of operator quality. Resolve a malfunction separately only when its manifestation is genuinely uncertain and there is a defined mechanism for that uncertainty.

Always distinguish:
- the action the character declared;
- whether that action succeeded;
- how well the character performed it;
- the equipment's condition before and after the action;
- any later malfunction;
- the character's final condition and survival.

**Conclusion:** A character may correctly and successfully start a defective reactor and still die when it explodes. This is not a contradiction, and it is not automatically an operator failure. The system must preserve the causal source of the catastrophe.
