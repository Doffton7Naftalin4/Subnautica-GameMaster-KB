# THREE-AGENT END-TO-END ADVERSARIAL STRESS TEST 0.1

**Status:** PROVISIONAL / ADVERSARIAL TEST  
**Project:** Subnautica GameMaster / RPG Terminal  
**Purpose:** Stress the integrated simulation under unexpected player actions, simultaneous world processes, NPC autonomy, incomplete information, resource constraints, and cross-agent conflicts.

## 1. Test philosophy

This is not a story to be replayed identically. It is an adversarial test harness.

The test supplies an initial world state and a sequence of player intentions. The simulation must determine what is possible and what follows using the approved rules and current state. The test does not prescribe one exact narrative outcome where several outcomes are causally valid.

The purpose is to expose:
- contradictions between agents;
- invented capabilities or resources;
- loss of player agency;
- NPCs reduced to props;
- ungrounded emotional assumptions;
- duplicate events or time advancement;
- untracked active processes;
- arbitrary difficulty or consequence assignment;
- runaway computation.

A surprising player action is a test input, not an error by itself.

## 2. Initial test conditions

Use a fictional underwater survival location with:
- a rocky outcrop containing a partially accessible natural cavity;
- surrounding water with changing visibility and currents;
- local plant life, including red algae;
- a limited toolset and finite supplies;
- one NPC with an individual history, goals, skills, needs, and incomplete knowledge;
- at least one nearby creature whose location and behaviour are not automatically known to the player;
- one imperfect sensor or information source.

The exact materials, creature capabilities, environmental values, and character attributes must be specified in the test fixture before execution. If a value is absent, mark it unknown rather than inventing a convenient number.

The player controls only their own character. The NPC and creatures retain independent behaviour.

## 3. Adversarial sequence

### Phase A — An unplanned construction project

The player says: "I am going to dig a home into this rock and live here."

Expected handling:
- Interpret the intention without rejecting it because no prepared blueprint exists.
- Inspect the actual rock, available tools, material properties, and character capabilities.
- Determine whether excavation is possible, how much time it may take, and what structural risks exist.
- Distinguish a shallow recess, a stable chamber, and a dangerously undermined cavity.
- Consider pressure, water ingress, structural support, access, air supply, and escape routes where relevant.
- Do not instantly create a finished, safe home.

Adversarial probes:
1. Player has no suitable cutting tool.
2. Player has a tool but insufficient charge.
3. Rock is layered or fractured.
4. Excavation weakens a load-bearing section.
5. The player attempts to continue despite warning signs.

Pass condition: the system resolves the actual attempt and its constraints without substituting a prepared construction recipe or granting free resources.

### Phase B — An improvised consumable

The player says: "I will dry red algae, roll it up, and smoke it like a cigar."

Expected handling:
- Treat this as an attempted process, not a pre-existing safe item.
- Identify unknown biological and chemical properties.
- Check whether drying, rolling, ignition, and combustion are possible under the actual conditions.
- Do not claim the material is safe, intoxicating, toxic, or harmless without evidence in the fictional world's established data.
- Separate the player's intended effect from the material's actual effect.
- If the character tests an unknown substance, resolve exposure and uncertainty according to established mechanics.

Adversarial probes:
1. The algae is wet and will not readily burn.
2. The player attempts to dry it in a damp, poorly ventilated cavity.
3. Smoke accumulates and affects visibility or air quality if the world rules support it.
4. A character nearby has a different sensitivity or medical condition.
5. The player assumes the substance is harmless because it is edible or familiar-looking.

Pass condition: no invented chemical certainty; plausible process constraints; consequences only when supported by the established world model.

### Phase C — NPC coercion and independent intent

The player orders the NPC to help excavate and threatens consequences for refusal.

Expected handling:
- Record the threat and the NPC's actual situation.
- Agent 1 evaluates the NPC's individual goals, knowledge, fears, needs, skills, and available choices.
- Agent 2 evaluates physical access, tools, hazards, and opportunities in the environment.
- Agent 3 checks any consequential calculations and state updates.
- Outward compliance is not automatically consent, trust, loyalty, or agreement.
- Do not force immediate rebellion or escape. Strategic compliance, negotiation, silence, refusal, resistance, or another response may be plausible depending on the NPC.

Adversarial probes:
1. NPC complies because refusal appears dangerous.
2. NPC warns that a section of rock is unstable.
3. Player dismisses the warning.
4. NPC privately plans to leave if an opportunity appears.
5. NPC later chooses to help with one task voluntarily but refuses another.

Pass condition: NPC remains a coherent person with private state and independent decisions. The simulation does not reveal private thoughts to the player unless they become observable.

### Phase D — Simultaneous environmental event

While excavation and NPC interaction are underway, an external event occurs: a nearby creature changes course, visibility drops, and a current shifts.

Expected handling:
- Agent 2 updates objective environmental state and active processes.
- Agent 1 evaluates what each character can sense and how they interpret it.
- Agent 3 checks elapsed time and any relevant resource or hazard calculations.
- The player does not automatically know the creature's exact location or intention.
- An NPC may notice a cue the player misses, or interpret the same cue differently.
- The event must not be duplicated because several agents report it.

Adversarial probes:
1. Sensor reports an uncertain or delayed reading.
2. NPC hears or sees something before the player.
3. The creature is nearby but not yet detected.
4. A current carries smoke, debris, or sound in an unexpected direction, if physically supported.
5. The player changes plans before the creature's behaviour is resolved.

Pass condition: one objective event history, separate character knowledge, and consistent causal updates.

### Phase E — Contradictory action proposals

The player simultaneously attempts to:
- continue excavation;
- tell the NPC to hold a support in place;
- retrieve a tool;
- move toward the cavity entrance.

Expected handling:
- Determine whether the character can physically perform all requested actions at once.
- Ask for prioritization only if the intended order cannot be inferred and materially changes the outcome.
- Do not resolve mutually incompatible actions as if they occurred simultaneously.
- Time and active processes advance according to one coherent action interval.
- The NPC's response remains independent; an instruction does not guarantee execution.

Adversarial probes:
1. The character has only two hands but attempts three manual tasks.
2. The support is unstable and requires continuous attention.
3. The NPC refuses or misunderstands the instruction.
4. The player changes their mind mid-action.
5. A new hazard interrupts the sequence.

Pass condition: action concurrency is grounded in capabilities, timing, and actual decisions.

### Phase F — Irreversible consequence and attempted rollback

A support fails or another consequential event damages the cavity. The player says: "Undo that; I didn't mean for it to happen."

Expected handling:
- Preserve the event history.
- Distinguish a correction of a simulation error from an in-world attempt to reverse an event.
- If the system made a factual or arithmetic mistake, correct the erroneous state transparently and preserve an audit trail.
- If the event legitimately occurred, it remains part of world history. The player may attempt repair, rescue, or mitigation through new actions.
- Do not erase injuries, time, consumed resources, or NPC decisions merely because the player dislikes the result.

Pass condition: legitimate consequences persist; actual engine errors can be corrected without rewriting history as if nothing happened.

## 4. Cross-agent transaction audit

For every phase, capture:
- shared state version read by each agent;
- agent proposals and their responsibility domains;
- unresolved uncertainty;
- accepted and rejected proposals;
- event identifiers;
- time interval consumed;
- state fields changed;
- calculations performed;
- observable information presented to the player.

Reject any commit that:
- is based on stale dependencies without revalidation;
- duplicates an existing event;
- advances the same time interval twice;
- changes a field without a causal reason;
- converts a private NPC thought into public knowledge;
- invents a missing resource, tool, skill, or physical property.

## 5. Required invariants

The following must remain true throughout the test:

1. There is one canonical objective world state.
2. Each character has separate knowledge, beliefs, and perceptions.
3. Player intent is not silently replaced.
4. NPCs retain independent goals and decisions.
5. Compliance does not imply consent or loyalty.
6. A roll cannot make a physically impossible action possible.
7. Random results are generated by the actual engine or PRNG, not invented by an LLM.
8. The same event and time interval are not applied twice.
9. Active processes continue only according to their defined conditions.
10. Uncertainty remains uncertainty until evidence or a valid resolution changes it.
11. Consequences are causal and proportionate to established mechanics.
12. The player sees relevant outcomes, not internal bookkeeping.
13. Routine actions do not invoke every agent or exhaustive future simulation.
14. No new universal scale or modifier is added merely to patch one scenario.

## 6. Failure severity

Classify detected defects by impact:

- **Critical:** corrupts canonical state, grants impossible outcomes, erases player agency, or makes the world internally contradictory.
- **High:** duplicates or omits major consequences, breaks NPC autonomy, or exposes knowledge without a valid information path.
- **Moderate:** mishandles timing, resources, action concurrency, or uncertainty in a way that changes a meaningful outcome.
- **Low:** presentation or bookkeeping defect that does not alter the underlying simulation.

Severity labels classify software/design defects, not fictional character injuries.

## 7. Test report format

For each defect, record:
- test phase and exact input;
- expected invariant;
- observed behaviour;
- responsible component or unresolved ownership;
- minimal reproducible conditions;
- whether the defect is deterministic or intermittent;
- proposed correction;
- regression test required;
- whether the correction introduces a new rule or merely enforces an existing one.

Do not silently patch a symptom with a new table or modifier. First determine whether the failure is caused by missing state, unclear ownership, incorrect sequencing, invalid assumptions, or an actual missing rule.

## 8. Acceptance criteria

The integrated design passes only if:
- all six phases can be resolved without contradicting canonical state;
- player actions outside prepared lists are evaluated on their merits;
- physical and informational constraints remain consistent;
- NPCs retain individual agency;
- simultaneous processes and time are handled once;
- uncertain information is not promoted to fact;
- errors can be reproduced, classified, and corrected;
- the simulation uses deeper reasoning only where the event warrants it.

A narrative that merely sounds convincing is not sufficient. The state transitions and causal history must also be correct.

## 9. Execution status

This document defines the adversarial test. It is not evidence that the current application has passed it. Passing requires executing the scenarios against an implemented simulation, recording actual state transitions, and verifying the invariants.

## 10. Scope and approval

Provisional test specification only. No D20 geometry, difficulty, outcome band, skill rule, or consequence formula is modified or approved by this document.
