# D20 Multi-Cause Failure Attribution — Test 0.1

**Status:** TEST / PROVISIONAL  
**Related tests:**  
- D20_SUCCESS_WITH_SECONDARY_HAZARD_TEST_0.1.md
- D20_SUCCESS_WITH_SECONDARY_HAZARD_TEST_0.2.md
- D20_SUCCESS_WITH_PREEXISTING_EQUIPMENT_FAILURE_TEST_0.1.md

**Purpose:** Test situations where several independent or interacting causes contribute to one failure, complication, injury, or death.  
**Rule status:** No approved D20 rule or formula is changed by this test.

## 1. Core question

What happens when a catastrophe has more than one cause?

Example:
- A reactor has a hidden pre-existing defect.
- The operator makes a minor procedural error.
- The cooling system is damaged by an external impact.
- The reactor becomes unstable and explodes.

The system must not force all responsibility into one roll or one cause. It must preserve the causal contribution of each factor.

## 2. Separate causal layers

For every major event, distinguish:

1. **Character action:** what the character attempted and whether it succeeded.
2. **Execution quality:** how competently the action was performed.
3. **Pre-existing world state:** defects, damage, depleted resources, contamination, or prior injuries that existed before the action.
4. **External event:** collision, enemy attack, environmental change, power fluctuation, or another independent event.
5. **Interaction:** whether two or more factors combine to create an outcome that none would necessarily cause alone.
6. **Immediate effects:** the actual physical changes caused by the event.
7. **Continuing process:** fire, flooding, overheating, bleeding, pressure loss, or another hazard that persists while its cause remains active.
8. **Final state:** equipment condition, character condition, and survival.

These are causal records, not a requirement for eight separate dice rolls.

## 3. Competing models

### Model A — One roll explains everything

The primary action roll is treated as the cause of all resulting damage, regardless of pre-existing defects or external events.

**Assessment:** Reject. It loses causal information, unfairly attributes external failures to the operator, and cannot reliably represent independent hazards.

### Model B — Separate causal records, shared outcome

Record each contributing factor independently, then determine the combined physical outcome.

**Assessment:** Strong default. It distinguishes operator error, equipment defect, and external damage without requiring a separate random roll for each.

### Model C — Separate roll for every cause

Every possible factor receives its own check.

**Assessment:** Reject as a universal method. It creates excessive rolls, slows play, and can multiply penalties for one underlying problem. Use a separate check only where an independent uncertain action or event genuinely requires one.

### Model D — Dominant-cause rule

Choose one main cause and ignore all others.

**Assessment:** Too reductive as a default. A dominant cause may be useful for concise narration, but secondary contributing causes can matter for prevention, repair, diagnosis, and responsibility.

## 4. Reactor scenario matrix

| # | Operator | Equipment before action | External condition | Outcome interpretation |
|---|---|---|---|---|
| 1 | Correct, high quality | Healthy | Calm | Normal successful startup |
| 2 | Correct, high quality | Hidden critical defect | Calm | Equipment failure; not operator error |
| 3 | Minor error | Healthy, safety system works | Calm | Error may be caught; no catastrophe required |
| 4 | Minor error | Hidden defect | Calm | Error and defect may interact; preserve both causes |
| 5 | Correct, high quality | Hidden defect | Cooling damaged by impact | Multiple causes combine; operator can still have succeeded |
| 6 | Poor execution | Healthy | External impact damages cooling | Poor execution and external event are distinct |
| 7 | Correct, high quality | Defect already makes safe operation impossible | External impact | Do not pretend the operator could guarantee safety; resolve actual system behavior |
| 8 | Correct, high quality | Defect causes warning and automatic shutdown | Calm | Protective mechanism may prevent escalation |
| 9 | Poor execution | Defect causes unstable operation | Operator notices and shuts down in time | Later competent response may limit consequences; it does not erase the initial error or defect |
| 10 | Correct, high quality | Defect | External event causes explosion | Success can coexist with catastrophic damage and character death |
| 11 | Correct, high quality | Damaged but stable system | No new event | Damage need not progress without an active mechanism |
| 12 | Correct, high quality | Hidden defect | Defect manifests after startup, with no external event | Delayed equipment failure; preserve timeline and initial success |

## 5. Causal attribution rules to test

### 5.1 Do not confuse correlation with cause

A reactor exploding after a character starts it does not prove that the character caused the explosion.

The timing of an event is evidence to investigate, not automatic proof of operator error.

### 5.2 Preserve independent causes

If a hidden defect would have caused a failure even under perfect operation, do not attribute that failure solely to poor execution.

If a procedural error would have caused a failure even in a healthy system, do not erase the operator's contribution merely because a defect also existed.

If both are required for the specific failure, record their interaction.

### 5.3 Avoid double-counting

A single damaged cooling pipe must not be counted as:
- one generic equipment damage penalty;
- a second identical malfunction penalty;
- and a third unexplained explosion penalty,

unless these represent genuinely distinct effects or stages.

The pipe rupture is one physical event. Its consequences may include coolant loss, overheating, and reactor damage, but each must follow from a coherent mechanism.

### 5.4 Distinguish cause from responsibility

The simulation should record what physically contributed to the event. Moral, legal, or command responsibility is a separate interpretation and should not be inferred automatically from the mechanical cause.

A character cannot reasonably be blamed for an undiscoverable hidden defect simply because they operated the equipment.

## 6. Timeline and counterfactual checks

For each major contributing factor, ask:

- Did it exist before the action?
- Was it known, suspected, discoverable, or hidden?
- Did it independently cause an effect?
- Did it combine with another factor?
- At what point did it become active?
- What would have happened if this factor were absent?

The final question is a diagnostic aid, not a requirement to simulate alternate timelines. It helps identify whether a factor is causal, contributory, or merely coincidental.

## 7. Worked example

**Initial state**
- Reactor has a hidden defect in its cooling regulator.
- Cooling circuit is already slightly worn but still functional.
- Operator has the required skill and follows the startup procedure correctly.

**Action**
- Operator starts the reactor successfully.
- Execution quality is high.

**External event**
- A collision damages a coolant line during startup.

**Interaction**
- The regulator defect prevents the expected response to falling coolant pressure.
- The damaged line causes coolant loss.
- The combination produces uncontrolled overheating.

**Outcome**
- Reactor containment fails and an explosion occurs.
- The operator may be injured, trapped, or killed depending on position and protection.

**Correct record**
- Startup: successful.
- Execution: high quality.
- Pre-existing cause: regulator defect.
- External cause: damaged coolant line.
- Interaction: failed regulation plus coolant loss.
- Final equipment state: reactor destroyed or severely damaged.
- Character state: determined by actual exposure and rescue possibilities.

The explosion does not turn the successful startup into a failed startup, unless the original declared objective explicitly included safe, stable operation and that full objective was not achieved.

## 8. Provisional recommendation

Use separate causal records and one coherent world-state outcome.

Do not add a universal line or automatic roll for every cause. Use the existing D20 mechanics for uncertain character actions; use a distinct event mechanism only when an independent uncertain event requires one.

A useful event record should contain:

- primary action result;
- execution quality;
- pre-existing equipment and character state;
- external events;
- causal interactions;
- immediate effects;
- ongoing hazards;
- final equipment and character state;
- any later response actions.

## 9. Conclusion

A catastrophe may have several causes. A character can perform an action successfully and competently while a pre-existing defect and an external event combine to destroy the equipment and kill the character.

The system must preserve the difference between:
- what the character did;
- how well it was done;
- what was already wrong;
- what happened independently;
- how those factors interacted;
- what ultimately happened.

No single success label, quality score, or dominant cause should erase the rest of the causal chain.
