# D20 Causal Separation — Cross-Domain Test 0.1

**Status:** TEST / PROVISIONAL  
**Related test:** D20_MULTI_CAUSE_FAILURE_ATTRIBUTION_TEST_0.1.md  
**Purpose:** Check whether the separation of action success, execution quality, pre-existing conditions, independent events, consequences, and survival works outside reactor/vehicle scenarios.  
**Rule status:** No approved D20 rule or formula is changed.

## 1. Test question

Does the causal model generalize across different types of action?

The system should not assume that:
- success means safety;
- high quality means the target object or environment is safe;
- failure means death;
- a bad outcome proves poor execution;
- a complication must be caused by the character;
- every complication requires another roll.

The same conceptual separation should work in combat, medicine, exploration, machinery, and social/operational situations.

## 2. Cross-domain scenario matrix

| # | Domain | Declared action | Independent condition or event | Result that must remain distinct |
|---|---|---|---|---|
| 1 | Medicine | Character successfully stops visible bleeding | Patient has an undiscovered internal injury | Bleeding control succeeds; patient may still deteriorate from the separate injury |
| 2 | Medicine | Character correctly administers a known treatment | Treatment was contaminated before use | Administration succeeds; contamination causes a separate complication |
| 3 | Medicine | Character performs competent emergency treatment | Patient's condition is already beyond recovery | Treatment action may succeed; survival is not guaranteed |
| 4 | Combat | Character successfully hits an enemy | Enemy's armor contains a hidden explosive component | Hit succeeds; secondary detonation may injure the attacker |
| 5 | Combat | Character successfully takes cover | Cover is structurally unsound | Taking cover succeeds; structure may collapse and injure or kill the character |
| 6 | Exploration | Character successfully crosses a ledge | Rock is weakened by prior environmental damage | Crossing objective may be achieved; collapse can occur afterward |
| 7 | Exploration | Character successfully opens an ancient door | Door mechanism is defective and releases a trap | Door-opening succeeds; trap is a separate system response |
| 8 | Machinery | Character correctly activates a pump | Intake is blocked by debris | Activation succeeds; pump may overheat or fail due to obstruction |
| 9 | Machinery | Character successfully restores power | Damaged wiring causes a short circuit | Power restoration succeeds initially; electrical fire is a separate consequence |
| 10 | Transport | Pilot successfully lands the craft | Landing gear has a hidden defect | Landing objective may be achieved; gear collapse can injure crew or destroy craft |
| 11 | Transport | Pilot successfully avoids a collision | A second vehicle strikes the craft independently | Evasion succeeds; secondary collision is external |
| 12 | Environment | Character successfully seals a hatch | Water pressure has already weakened adjacent structure | Hatch sealing succeeds; adjacent structure may fail independently |
| 13 | Social/operations | Character successfully sends a warning | Receiver is damaged and does not receive it | Transmission action may succeed locally; delivery objective fails if delivery was explicitly required |
| 14 | Social/operations | Character successfully persuades a guard to open a gate | A separate automated lockdown activates | Persuasion succeeds; access may still be blocked by another system |
| 15 | Survival | Character successfully reaches an air pocket | Air pocket contains insufficient breathable air | Reaching it succeeds; survival remains unresolved |
| 16 | Survival | Character successfully finds a food source | Food is spoiled or contaminated | Discovery succeeds; consumption may cause illness |
| 17 | Repair | Character correctly repairs one damaged subsystem | A different subsystem remains defective | Repair succeeds; overall machine reliability is not guaranteed |
| 18 | Rescue | Rescuer successfully reaches a trapped person | Rescue route collapses afterward | Reaching the person succeeds; extraction may become impossible or dangerous |

## 3. Findings by domain

### Medicine
Treatment actions must be separated from patient outcome. Stopping one source of bleeding does not prove that all injuries are treated. A correct procedure does not guarantee survival when the underlying condition is fatal or another injury remains active.

### Combat
A successful attack or defensive action resolves its declared objective. It does not grant immunity to retaliation, traps, equipment failure, or environmental effects. Do not silently add an enemy reaction unless the rules or situation provide a causal opportunity for one.

### Exploration
Reaching a location and remaining safe there are different objectives. Hidden structural weakness can cause a later collapse without retroactively changing the fact that the character reached the location.

### Machinery and repair
Operating one component does not certify the entire machine. A repair can be successful while an unrelated defect remains. The system should track components and their conditions rather than treating a machine as one undifferentiated success/failure state.

### Social and operational tasks
The action's scope must be explicit. Sending a message is not the same as ensuring receipt. Persuading a person is not the same as guaranteeing that no other system prevents access. If the declared objective includes delivery or access, the full objective may not have succeeded.

## 4. Objective-scope rule candidate

Before resolving an action, identify the actual objective and its boundary.

Examples:
- "Open the hatch" is narrower than "open the hatch and safely enter."
- "Send the message" is narrower than "ensure the recipient receives and understands the message."
- "Start the reactor" is narrower than "start the reactor and maintain stable operation."
- "Reach the air pocket" is narrower than "reach breathable air and survive."

Do not change the objective boundary after the result is known. If an action naturally contains several stages, split them before resolution or clearly state which stage the current roll covers.

This is a candidate clarification for testing, not an approved change to the base D20 rules.

## 5. Cross-domain failure checks

A valid implementation should pass all of these:

1. Preserve the primary action result.
2. Keep execution quality separate from equipment/environment condition.
3. Allow independent hazards to occur without falsely attributing them to the character.
4. Allow multiple causes to interact.
5. Apply only consequences supported by the physical or fictional mechanism.
6. Track ongoing hazards only while their causes remain active.
7. Distinguish immediate outcome from later response.
8. Avoid automatic survival checks when no meaningful response is possible.
9. Avoid extra rolls for every recorded condition.
10. Avoid counting the same cause or damage more than once.
11. Preserve the declared objective's scope.
12. Allow success with injury, incapacitation, entrapment, or death.

## 6. Provisional design recommendation

The causal separation model appears transferable across domains.

Maintain distinct records for:
- declared objective and its scope;
- primary action result;
- execution quality;
- character skill and knowledge;
- pre-existing world conditions;
- independent events;
- interactions between causes;
- immediate consequences;
- continuing hazards;
- final character and world state.

Use the existing D20 resolution for uncertain character actions. Use domain-specific world-state and event logic for equipment, environmental, or independent hazards. Add a separate roll only when a distinct uncertainty genuinely requires resolution.

## 7. Conclusion

The same principle works across the tested domains: **success resolves the declared action, not every surrounding danger.**

A character may correctly treat a wound and still lose the patient, land successfully and be injured by defective gear, reach an air pocket and still suffocate, or open a door and trigger a pre-existing trap.

The system must preserve the difference between the action, the world it acts upon, the events that follow, and the final state. No new universal line or formula is justified by this test alone.
