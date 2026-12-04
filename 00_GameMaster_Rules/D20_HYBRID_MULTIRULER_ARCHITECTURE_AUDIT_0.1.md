# D20 HYBRID MULTI-RULER ARCHITECTURE AUDIT 0.1

**Status:** TEST / PROVISIONAL. Conceptual architecture proposal only. This document does not amend or replace the currently agreed two-ruler resolution rule, approve new formulas, or authorize implementation.

## Purpose

Evaluate a hybrid architecture in which:
- some additional rulers/axes are independent and may require their own calculation or action check;
- other rulers/axes are derived from already established results or tracked world state;
- no axis duplicates information already represented elsewhere without a clear reason.

The user's design preference is **both**: additional lines may be independently calculated where necessary, while other lines may be auxiliary/derived.

## Core distinction: a ruler is not automatically a roll

A visible ruler, a stored numerical variable, and a random check are three different things.

- A **ruler/axis** represents a distinct dimension of the situation.
- A **derived value** is calculated from already available results and context; it does not need a new random roll.
- An **independent check** resolves a new uncertain action or process. It may use the existing two-ruler engine rather than inventing a separate dice mechanic.
- A **state record** stores what is currently true in the world. It may change with time and actions without rerolling the original event.

Adding an axis must not automatically add a die roll.

## Existing two-ruler core: preserve its contract

The established geometry and resolution procedure remain unchanged:
- first ruler: fixed position from -19 to 40;
- second ruler: outcome reading from -20 to +20 relative to the target;
- target: integer 1 to 20;
- the second ruler determines success/failure and its degree/category;
- the first ruler is interpreted only within the limits established for the outcome;
- the original action is resolved once. Later responses do not rewrite its historical result.

The existing quality amendment currently assigns the first ruler two different interpretations:
- on success: quality of execution;
- on failure: initial consequence severity, constrained by the second ruler's failure category.

This is workable as a conditional interpretation, but it means quality and initial consequence are not simultaneously measured by the same reading. A multi-axis model can make that distinction explicit without discarding the old core.

## Candidate hybrid architecture

### Axis 1 — Original execution reading

**Type:** Existing core value; not an additional roll.

Stores the first-ruler position for the original action. It is the raw result from which the appropriate conditional interpretation is derived.

### Axis 2 — Outcome

**Type:** Existing core value; not an additional roll.

Stores the second-ruler reading and its success/failure category. It answers: did the attempted action achieve its objective, and how far from the target did it land?

### Axis 3 — Execution quality

**Type:** Usually derived; potentially independent only if a future mechanic establishes a genuinely separate quality test.

On a successful original action, interpret the first-ruler result as execution quality, following the existing quality amendment. It can describe precision, control, care, efficiency, or avoidable sloppiness, provided the chosen description is relevant to the action.

Do not create a second quality roll merely to restate the first-ruler reading.

On a failed action, do not use this axis to disguise or reverse the failure. A failed attempt can still have competent or incompetent handling, but any separate handling assessment must have a defined purpose and must not duplicate the original roll.

### Axis 4 — Initial consequence

**Type:** Derived from the original outcome and first-ruler interpretation, with domain-specific fictional mapping.

On failure, the existing rules use the first ruler to estimate consequence severity within the category allowed by the second ruler. This axis records the concrete initial consequence: for example, a wound, a damaged component, a leak, lost equipment, or a missed opportunity.

The numerical reading alone must not dictate an arbitrary injury or damage type. The consequence must follow from the action, environment, equipment, and failure category.

A future domain-specific model may need additional inputs to translate severity into a concrete result. That would be a calculation, not necessarily another random check.

### Axis 5 — Response / mitigation effectiveness

**Type:** Independent when a new uncertain, consequential response action is attempted; otherwise potentially automatic under a separately approved rule.

This axis records what the character does after the initial consequence appears:
- identify the problem;
- choose a response;
- use relevant skill and available resources;
- contain, reduce, or fail to contain the problem.

A risky repair, medical intervention, emergency maneuver, or firefighting attempt is a new action and may use the existing two-ruler engine for its own check.

A routine response should not automatically receive a new roll. Whether it can be automatic depends on competence, familiarity, stress, time, resources, and whether the response is genuinely routine. No universal automatic threshold is approved here.

Do not grant the same skill or equipment benefit twice for the same contribution. If the response is a distinct action, assess its relevant skill and circumstances for that action rather than copying an unrelated modifier from the original check.

### Axis 6 — Progression over time

**Type:** Derived state progression; no new roll by default.

Tracks what happens while an active consequence remains unresolved:
- bleeding or worsening symptoms;
- flooding;
- oxygen loss;
- fire spread;
- overheating;
- predator pursuit;
- structural deterioration.

Progression must be causal and domain-specific. Use meaningful state boundaries or scenario-specific rates; do not invent one universal deterioration rate.

A new random check is appropriate only if a genuinely uncertain event occurs that cannot be resolved from known conditions. Time passing alone is not a reason to reroll the original failure.

### Axis 7 — Current / final condition

**Type:** Derived state record.

Stores the actual condition after initial consequence, elapsed time, responses, and any recovery:
- current health or injury state;
- current equipment/vehicle condition;
- remaining resources;
- active hazards;
- contained hazards;
- residual damage and repair needs.

This is not a new roll. It is the result of applying recorded events and actions to the world state.

## Independence test

An axis deserves an independent calculation or check only if it answers a distinct question that cannot be reliably answered from existing values.

| Candidate axis | Distinct question | Default treatment | New roll? |
|---|---|---|---|
| Original execution reading | What was the core first-ruler position? | Existing core value | Already part of original check |
| Outcome | Did the action succeed, and by how much? | Existing core value | Already part of original check |
| Execution quality | How well was a successful action carried out? | Derived interpretation | No |
| Initial consequence | What immediate harm/problem resulted? | Derived, with causal domain mapping | No, unless a separate uncertain event is introduced |
| Response effectiveness | Did the later response work? | New action resolution when uncertain and consequential | Sometimes |
| Time progression | What changed while the problem remained active? | State update from elapsed time and conditions | No, by default |
| Current/final condition | What is true now? | Derived state aggregation | No |

## Scenario tests

### S1 — Wound and bleeding

1. An action fails and causes a wound.
2. The original two-ruler result is recorded once.
3. Initial injury and bleeding are recorded as the initial consequence.
4. An inexperienced character fails to recognize or control the bleeding; the condition worsens according to the scenario's medical/time model.
5. A trained character recognizes the problem and attempts first aid.
6. If the treatment is uncertain and consequential, resolve it as a new response action.
7. Update the current condition: bleeding may stop, but blood already lost and tissue damage remain.

**Finding:** Initial injury, response competence, progression, and current condition are distinct. A single initial roll cannot represent all of them without conflation.

### S2 — Hull breach and flooding

1. A failed maneuver or impact damages the hull.
2. Record the original outcome and initial breach.
3. Water ingress progresses while the breach remains active.
4. The character attempts to patch or isolate it.
5. The response may require a new check depending on difficulty, danger, and uncertainty.
6. Successful containment stops or reduces further ingress; water already inside and damaged components remain.

**Finding:** Progression and containment are separate. A successful response must not erase the accumulated state.

### S3 — Fire and electrical failure

1. A failed action causes a fire or electrical fault.
2. The original result establishes the initiating consequence.
3. Fire spread and electrical damage may progress simultaneously if the fictional conditions support both.
4. The character must choose priorities; time spent on one problem may allow the other to worsen.
5. A response may itself create another consequence, but only where there is a direct causal mechanism.
6. Current condition records extinguished/active fire, isolated/live circuits, remaining charge, and already damaged equipment.

**Finding:** Multiple active consequences can coexist. They must not be collapsed into a single generic severity number.

### S4 — Predator pursuit and damaged vehicle

1. An encounter or failed maneuver creates danger and possibly vehicle damage.
2. Record the initial outcome and each directly caused consequence.
3. Pursuit and vehicle degradation may evolve at the same time.
4. The pilot may evade while another character attempts repairs, if the situation permits.
5. Each distinct uncertain action is resolved separately; the same elapsed interval is not charged twice.
6. Current condition includes predator distance/behavior, vehicle handling, damage, and remaining escape options.

**Finding:** A response may address one axis while another remains active. Skills are action-specific; piloting skill does not automatically repair the hull or defeat the creature.

## Double-counting and contradiction checks

Reject an architecture or calculation if it:
1. rolls separately for a value already fully determined by the original result;
2. applies the same skill benefit to the same action twice;
3. counts one period of elapsed time more than once;
4. penalizes the character for initial damage and then again for the exact same damage as if it were new progression;
5. removes accumulated damage merely because containment succeeded;
6. lets a later response rewrite the original outcome;
7. treats a derived current-state axis as an independent random event;
8. assigns multiple consequences without causal links;
9. forces simultaneous problems into one severity value when they can evolve independently;
10. makes every additional axis mandatory for every action, including harmless routine actions.

## Provisional architecture recommendation

Use a **hybrid model with three layers**:

1. **Core resolution layer:** the existing two rulers. Do not alter their geometry or their responsibility for the original outcome.
2. **Interpretation layer:** derived execution quality or initial consequence, selected according to the original outcome. Do not roll again merely to obtain these interpretations.
3. **World-state layer:** response actions, time progression, and current condition. Use a new check only when the character undertakes a distinct uncertain action; calculate ordinary state changes from established causes and elapsed time.

This gives the system additional dimensions without multiplying rolls unnecessarily.

## What remains unresolved

This audit does not decide:
- whether the original first ruler should eventually be reserved exclusively for quality, with initial consequence moved to a new independently calculated axis;
- exact numerical ranges or formulas for any new axis;
- a universal mapping from a severity value to specific injuries or equipment damage;
- the threshold between automatic and rolled responses;
- exact time units or domain-specific progression rates;
- whether the visual interface should display all axes at once or show only relevant axes for the current situation.

These require further scenario tests and user approval. The proposal is not an approved rules amendment.

## Conclusion

The hybrid approach is internally coherent as a design direction. Some axes are genuinely independent (especially a later uncertain response action); others are interpretations or state records derived from existing results. The system should add a new independent calculation only when it measures a new uncertainty, not simply because another line has been drawn.

**Recommended next test:** compare the current two-ruler interpretation against the hybrid model across ordinary actions, successful actions with poor execution, failures with different initial consequences, and multi-stage emergencies. Measure whether the additional axes add useful information without duplicating penalties or creating unnecessary rolls.
