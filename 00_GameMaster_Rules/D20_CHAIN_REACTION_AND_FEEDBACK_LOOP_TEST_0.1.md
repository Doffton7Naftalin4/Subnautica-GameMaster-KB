# D20 Chain Reaction and Feedback Loop Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Test multi-stage causal chains, feedback loops, event ordering, delayed effects, and the difference between a valid repeated interaction and accidental infinite re-triggering.  
**Related documents:** D20_MULTI_FACTOR_INTERACTION_STRESS_TEST_0.1.md; D20_MULTI_FACTOR_CAUSAL_CONSISTENCY_AUDIT_0.1.md  
**Compatibility:** This test does not change approved D20 geometry, difficulty levels, ruler roles, or success/failure boundaries.

## 1. Main question

Can the GameMaster resolve a world in which one event changes the conditions for later events, including situations where effects feed back into earlier systems?

The model must:
- preserve the causal history of each event;
- update current world state when a real change occurs;
- allow a later event to affect a previously involved factor;
- avoid repeating an already-resolved event without a new cause;
- avoid assuming that every possible link in a chain must occur;
- account for time and character action capacity.

## 2. Test scenario

A diver is escaping through a submerged cave while a large predator and a pack of smaller predators are nearby.

1. The large predator engages the smaller predators.
2. Their collision damages a cave support.
3. Rock and debris fall, changing the cave geometry.
4. The collapse blocks one route but creates a sheltered recess.
5. The impact noise attracts another creature from outside the diver's immediate view.
6. The diver attempts to use the recess to avoid detection.
7. Water movement or further creature activity may shift debris again.
8. The changed route may force the diver toward or away from the newly attracted creature.

This is a scenario outline, not a predetermined outcome. Each step occurs only if supported by the established world state and creature/environment behaviour.

## 3. Event, state, and causal link

Keep three layers separate:

### Event
A distinct occurrence at a point or interval in the world timeline.

Examples: predator collision, support fracture, rockfall, creature arrival, diver movement.

### State
The current condition after events have been applied.

Examples: support damaged, route blocked, recess available, creature has detected noise, diver concealed.

### Causal link
An established relationship that can explain why an event or state change may follow another.

Examples:
- collision force may fracture a weakened support;
- a collapse may block a passage;
- impact noise may be detectable by nearby creatures;
- moving debris may expose or conceal a route.

A causal link does not guarantee its outcome. Conditions and uncertainty still matter.

## 4. Event sequence and shared timeline

Use a single ordered timeline.

For each meaningful event:
1. identify its cause and preconditions;
2. determine whether it occurs;
3. record its event identity and time;
4. apply its distinct state changes once;
5. identify newly relevant causal links;
6. update active processes over elapsed time without duplicating that interval.

Events may be simultaneous or overlapping when the fiction supports it. The GameMaster should not invent a false precision in ordering when the available information cannot distinguish which happened first.

## 5. Feedback loops: valid versus invalid

### Valid feedback

A later state change may alter the conditions of an earlier process.

Example:
- predator movement causes a collapse;
- the collapse changes the available route;
- the diver changes direction;
- the diver's movement creates noise;
- a creature responds to the new noise;
- that creature's approach changes the diver's next decision.

This is a valid chain because each step introduces a new event or changed condition.

### Invalid re-triggering

Do not repeatedly resolve the same collapse merely because the cave remains collapsed. Do not repeatedly attract the same creature from the same noise event as if the noise were newly produced each turn.

A continuing process may have ongoing effects, but it is not a new event every time the GameMaster describes it.

### Re-triggering after a new cause

A second collapse may occur if a new impact, ongoing instability, or another supported cause produces it. It must be recorded as a new event with its own cause and state changes, not as an automatic replay of the first collapse.

## 6. Event identity and idempotent state updates

Each resolved event should have a unique identity in the simulation record. Applying the same event record twice must not duplicate its consequences.

Examples:
- one rockfall blocks one passage once;
- one collision does not create two identical wounds because two descriptions mention it;
- one sound event is not repeatedly treated as a fresh sound source;
- a new impact may create a new sound event and must be recorded separately.

This is bookkeeping discipline, not a player-facing numeric mechanic.

## 7. Persistent processes versus discrete events

Some factors are discrete events; others persist over time.

**Discrete events:** collision, fracture, equipment break, a creature arriving, a door closing.

**Persistent processes:** active pursuit, ongoing flooding, continuing fire, a sustained leak, a creature searching an area.

A persistent process should be updated over shared elapsed time. It should not be re-created as a new event on every update.

A process may stop, intensify, weaken, or change target when a causally relevant condition changes.

## 8. Branching outcomes

A chain must not be treated as a single inevitable script. At each uncertain point, several outcomes may be possible.

Example after the predator collision:
- the support remains intact;
- the support fractures but does not collapse;
- debris blocks the diver's route;
- debris creates cover while blocking another route;
- the collapse causes a secondary hazard;
- the noise attracts another creature;
- the noise is not detected by any relevant creature.

Only outcomes supported by world conditions, established rules, and appropriate resolution procedures should be selected.

Do not roll a D20 for every branch automatically. Use the existing D20 process for uncertain character actions when appropriate; use established world simulation or event logic for other processes.

## 9. Feedback that changes an earlier threat

The new creature may alter the behaviour of the original predators. For example, it may compete for prey, drive one predator away, or create a new danger.

This is permitted only if the creatures' established behaviour and the circumstances support it.

The new arrival does not automatically:
- cancel the original predators' detection;
- make all predators attack one another;
- protect the diver;
- remove the cave collapse;
- repair the diver's equipment or injury.

A feedback loop can reduce one danger while increasing another.

## 10. Time and action capacity

The diver's actions consume plausible in-world time. While the diver hides, moves debris, treats an injury, or changes route:
- persistent processes continue;
- creatures may move or change attention;
- environmental conditions may evolve;
- temporary opportunities may expire.

Advance the shared timeline once. Do not multiply elapsed time by the number of active processes.

Do not invent universal event speeds or fixed timers. Use scenario evidence and meaningful state transitions.

## 11. Worked trace template

For each event, record:

| Field | Question |
|---|---|
| Event ID | Which distinct event is this? |
| Time | When did it occur or over what interval? |
| Preconditions | What had to be true for it to occur? |
| Cause | What produced it? |
| State changes | What changed, exactly once? |
| Persistent processes | Which processes continue afterward? |
| New causal links | What has become relevant because the state changed? |
| Uncertainty | What remains unknown? |
| Character knowledge | What could the diver perceive or infer? |

## 12. Failure conditions

The model fails this test if it:
- repeats one event's consequences without a new cause;
- ignores a valid later event because a related factor was already processed;
- assumes every causal link must trigger;
- treats a persistent process as a new discrete event on every update;
- loses the causal history of a changed factor;
- creates an infinite loop from an unchanged state;
- advances the same elapsed time more than once;
- grants knowledge to the character without a plausible observation;
- treats a beneficial feedback effect as cancellation of all original threats;
- resolves every environmental interaction with an unnecessary D20 roll.

## 13. Provisional conclusions

A robust multi-factor model needs both event history and current state. Event history explains how the world reached its present condition; current state determines what can happen next.

Feedback loops are valid when a new event or changed condition creates a new causal step. Repeating an unchanged event record is not a new consequence. Persistent processes continue across time updates without being recreated as fresh events.

The scenario should branch according to established world conditions rather than follow a guaranteed chain. This document proposes an audit method, not a new numeric rule. It remains TEST / PROVISIONAL pending additional scenario testing.
