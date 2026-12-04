# D20 Multi-Factor Causal Consistency Audit 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Audit the multi-factor interaction model for causal contradictions, duplicate accounting, disappearing threats, runaway consequence chains, and unjustified benefits.  
**Related test:** D20_MULTI_FACTOR_INTERACTION_STRESS_TEST_0.1.md  
**Compatibility:** No approved D20 roll geometry, difficulty values, ruler roles, or success/failure boundaries are changed.

## 1. Audit standard

A multi-factor simulation is consistent when every state change can be traced to:
- an established initial condition;
- an action;
- an event;
- a causal interaction;
- or the passage of relevant in-world time.

A factor must not change merely because the narration needs a convenient result. A consequence must not be counted twice merely because it has multiple descriptions.

## 2. Canonical example state

A diver is inside a submerged cave. A large predator has detected the diver. A pack of smaller predators has also detected the diver. The diver is escaping, has an injury, and has damaged propulsion equipment.

Track these separately:

| ID | Factor | Current status | Directly owned state |
|---|---|---|---|
| F1 | Large predator detection | Active | Predator awareness / attention |
| F2 | Smaller predator detection | Active | Pack awareness / pursuit |
| F3 | Injury | Present | Wound and accumulated physical harm |
| F4 | Propulsion damage | Present | Equipment condition and reduced function |
| F5 | Escape route | Constrained | Available paths and obstructions |
| F6 | Diver's escape attempt | In progress | Current action, time cost, and position |

These IDs are bookkeeping labels, not game statistics.

## 3. Causal graph discipline

Represent relationships as directed links with explicit meanings.

Examples:
- F4 -> slower movement, only if the damaged component affects propulsion.
- slower movement -> longer exposure, if the route and pursuers make duration relevant.
- F1 + F2 -> predator confrontation, only if their behaviour and circumstances support it.
- predator confrontation -> temporary reduction in attention toward diver, only if the creatures actually redirect attention.
- temporary reduction in attention -> opportunity to move or hide, if the diver can perceive and exploit it.

A link is not proof that its outcome always occurs. It identifies a possible causal dependency that must be resolved from the established world state.

Do not infer:
- injury from equipment damage without a physical transfer mechanism;
- safety from predator distraction;
- a predator's death from the fact that it is fighting;
- a route opening merely because another route is blocked;
- a repair from the fact that the immediate danger has passed.

## 4. Duplicate-accounting audit

### 4.1 One event, one physical consequence

If a collision causes one wound, record one wound. It may have several contributing causes, but do not create multiple copies of the same injury under labels such as impact damage, collision damage, and trauma.

### 4.2 Multiple consequences from one event are allowed

One collision may cause distinct outcomes: damage to equipment, a wound, and a cave obstruction. These are separate only if each is a real, distinct state change.

### 4.3 One consequence, multiple causes

If a single injury is jointly caused by falling debris and a creature's impact, record one injury with both causes. The causal explanation may be multi-factorial; the damage record remains singular.

### 4.4 Avoid double penalties

If propulsion damage has already been represented by reduced movement, do not also apply an arbitrary generic penalty for the same reduced movement unless the check concerns a separate effect not already represented. State changes and roll modifiers must not charge the same cause twice.

## 5. Time consistency audit

Maintain one shared in-world timeline.

For each action:
1. establish its plausible duration;
2. advance the world clock once;
3. update every time-dependent active factor over that same interval;
4. resolve any threshold or event reached during the interval;
5. do not add the interval again for each parallel factor.

Example: while the diver spends time treating the wound, the predator's attention, oxygen supply, and environmental processes may also change. The elapsed time is shared, not multiplied by the number of active factors.

Do not invent universal rates. If the scenario lacks enough information to determine whether a factor changes during an interval, preserve uncertainty rather than fabricating precision.

## 6. Threat-state consistency

Detection, attention, pursuit, attack, disengagement, and loss of contact are distinct states.

A predator that redirects attention toward another creature may stop actively pursuing the diver for a time, but:
- it has not necessarily forgotten the diver;
- it has not necessarily left the area;
- it may return to the diver;
- the other predator may continue pursuing;
- the confrontation may create additional danger.

Changing one threat's state must not silently change every other threat's state.

## 7. Beneficial interaction consistency

A beneficial emergent effect must satisfy all of the following:
- a plausible causal mechanism exists;
- the benefit is specific (for example, reduced attention or a temporary route opening);
- the original negative conditions remain recorded;
- the benefit has a duration or ending condition when appropriate;
- the benefit does not imply unrelated benefits.

Example: the large predator engages the smaller predators. The diver gains a temporary opportunity to move away. The diver's wound and damaged propulsion remain. The large predator and pack remain in the world state unless later events change their status.

A benefit may reduce the net danger to the character without turning the source factors into positive conditions.

## 8. Chain-reaction and runaway-loop audit

Causal chains must stop when no further supported state change follows.

Potential loop:
1. Predator collision blocks a route.
2. Blocked route redirects the diver.
3. Diver's movement attracts attention.
4. Predator changes direction.
5. The new direction changes the route again.

This may be a valid sequence, but it must advance through distinct events or meaningful state updates. Do not repeatedly re-trigger the same consequence from an unchanged state.

Use event identity and state transitions to prevent duplicate resolution. If nothing relevant changed, do not process the same causal link as a new event.

A chain reaction is not automatically infinite. Each new link needs a changed condition, an event, or a justified continuing process.

## 9. Action-capacity audit

The character has limited time, attention, mobility, tools, and physical capacity.

Do not allow the character to simultaneously:
- perform multiple deliberate complex tasks;
- exploit an opening and perform a lengthy repair without accounting for time;
- treat an injury while moving at full effectiveness unless the circumstances permit it;
- react to information the character has not perceived.

Parallel world processes continue while the character acts. The character's own deliberate actions remain constrained by plausible capability and time.

## 10. Worked sequence

| Step | Event | Required state update | What must not happen |
|---|---|---|---|
| 0 | Both predator groups detect diver | F1 and F2 active | Do not assume an attack already occurred |
| 1 | Diver begins escape | F6 active; time begins | Do not pause other factors |
| 2 | Propulsion damage slows movement | F4 remains; movement effect recorded | Do not add a second generic penalty for the same slowdown |
| 3 | Debris injures diver | F3 updated once; source recorded | Do not create duplicate wounds for the same impact |
| 4 | Large predator engages pack | F1/F2 attention and behaviour updated as supported | Do not declare both threats gone |
| 5 | Diver gains an escape opening | Opportunity recorded with conditions | Do not erase injury or equipment damage |
| 6 | Diver treats wound | Treatment action and time recorded | Do not freeze predator or environmental processes |
| 7 | One predator resumes pursuit | Only its threat state changes | Do not automatically reactivate every threat |
| 8 | Diver reaches cover | Position and concealment updated | Do not claim permanent safety without evidence |

## 11. Contradiction checklist

Before finalizing a complex outcome, verify:

- [ ] Every changed factor has an identified cause.
- [ ] Every still-active independent factor remains active.
- [ ] A stopped source is distinguished from residual damage.
- [ ] Each physical consequence is counted once.
- [ ] Multiple causes can be attached to one consequence.
- [ ] Distinct consequences from one event are not incorrectly merged.
- [ ] Shared elapsed time is advanced once.
- [ ] Roll modifiers do not duplicate already-accounted effects.
- [ ] A beneficial interaction does not erase its negative causes.
- [ ] A temporary opening is not treated as guaranteed safety.
- [ ] Character actions respect time, attention, and capability.
- [ ] Repeated causal links do not generate consequences without a new state change.
- [ ] Unknown outcomes remain uncertain instead of receiving invented precision.

## 12. Audit findings

The model can represent concurrent threats consistently if it maintains separate factor states, explicit causal links, singular consequence records, and one shared timeline.

The most important distinction is between:
- **factor:** an active cause or condition;
- **effect:** what that factor currently changes;
- **consequence:** a state change that has already occurred;
- **opportunity:** a temporary action window created by the current world state;
- **intervention:** an action that changes or contains a factor.

These categories must not be collapsed. In particular, stopping a factor does not remove its past consequences; changing an effect does not necessarily remove its source; and gaining an opportunity does not guarantee that the character can use it.

## 13. Provisional conclusion

No inherent contradiction is required between independent concurrent threats, cumulative consequences, and beneficial emergent interactions. The apparent contradictions are avoided by tracking causes, current effects, accumulated consequences, opportunities, and interventions separately.

This audit identifies bookkeeping and causal requirements; it does not establish new numerical formulas or guarantee that every scenario can be resolved without additional world information. The document remains TEST / PROVISIONAL pending broader scenario testing.
