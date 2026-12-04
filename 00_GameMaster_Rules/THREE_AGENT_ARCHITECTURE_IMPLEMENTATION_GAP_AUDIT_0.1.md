# THREE-AGENT ARCHITECTURE IMPLEMENTATION GAP AUDIT 0.1

**Status:** PROVISIONAL / STATIC DESIGN AUDIT  
**Project:** Subnautica GameMaster / RPG Terminal  
**Purpose:** Separate documented design principles from implementation requirements that are not yet demonstrated by the design documents alone.

## 1. Audit boundary

This is a static review of the documented architecture and test specifications. It is not a runtime test and does not claim that the current application implements or passes these requirements.

The reviewed design areas include:
- human character model and player agency;
- personality traits and temporary states;
- objective world state versus character knowledge;
- open-ended player action resolution;
- NPC autonomy under coercion;
- shared state and three-agent conflict resolution;
- integrated adversarial stress testing.

## 2. What is already conceptually covered

The current design documents establish these important principles:

1. Player intention, decision, attempt, execution, and outcome must remain distinct.
2. NPCs have their own goals, perceptions, knowledge, and decisions.
3. Objective world state is separate from each character's knowledge and beliefs.
4. Unanticipated actions must be evaluated rather than rejected for being absent from a menu.
5. Physical possibility is checked before a roll.
6. Random rolls must come from an actual engine or PRNG, not LLM invention.
7. Multiple agents work from one canonical world state.
8. Proposals are validated before state changes are committed.
9. Time and consequences must not be applied repeatedly by each agent.
10. The player should see coherent outcomes rather than internal calculation bookkeeping.

These are design commitments. They do not, by themselves, specify a complete executable protocol.

## 3. Implementation gaps that need explicit decisions

### Gap A — Canonical state schema
The documents identify state domains but do not yet define the exact machine-readable schema.

Required decisions:
- stable identifiers for characters, creatures, objects, locations, and events;
- typed fields and units for numeric values;
- representation of unknown, estimated, and confirmed values;
- links between events, causes, affected entities, and resulting state changes;
- versioning and migration rules.

Risk if unresolved: agents may describe the same entity differently, omit important fields, or create incompatible state representations.

### Gap B — Structured agent proposal format
The documents require bounded proposals but do not yet define a strict message contract.

A proposal should eventually include:
- agent identity and responsibility domain;
- state version read;
- proposed operation and target identifiers;
- required preconditions;
- evidence and assumptions;
- expected state fields affected;
- uncertainty and confidence description;
- time interval, if relevant;
- causal event identifier or parent event;
- whether clarification or another agent's result is required.

Risk if unresolved: free-form prose may be mistaken for an executable state update.

### Gap C — Orchestrator and commit authority
The design describes validation and commit stages but does not yet specify which software component owns them.

Required decisions:
- one authoritative orchestrator or state service;
- proposal validation rules;
- conflict rejection and retry policy;
- atomic commit behaviour;
- handling of partial failures;
- event idempotency and duplicate request detection.

Risk if unresolved: two agents may race to update the same state or an incomplete update may leave the world inconsistent.

### Gap D — Actual D20 and random source
The documents correctly forbid LLM-invented rolls, but implementation must identify the actual random source.

Required decisions:
- one PRNG implementation;
- seed handling and reproducibility policy;
- roll request and result record format;
- separation of action checks from independent world-event generation;
- protection against silently rerolling an unfavourable result.

Risk if unresolved: a narrated roll may not correspond to a real engine result, and tests cannot be reproduced.

### Gap E — Time scheduler and active processes
The documents establish that time advances once and ongoing processes continue, but do not yet define the scheduler.

Required decisions:
- canonical world clock and time units;
- how action duration is estimated or selected;
- how simultaneous actions share an interval;
- how active processes update over elapsed time;
- how interruptions and changed conditions invalidate pending actions;
- how to prevent both missed and duplicate process updates.

Risk if unresolved: bleeding, oxygen use, pursuit, flooding, fire, and machinery may freeze, accelerate, or update more than once.

### Gap F — Character-private state and information access
The documents separate private knowledge and objective facts, but implementation needs explicit access control.

Required decisions:
- which agent may read which private fields;
- how sensory observations are generated;
- how information is delivered to each character;
- how dialogue and narration avoid leaking hidden state;
- how memory, beliefs, and confirmed knowledge are updated.

Risk if unresolved: the player or an NPC may receive information they could not have perceived.

### Gap G — NPC decision lifecycle
The documents describe autonomy and changing decisions, but do not yet define when an NPC re-evaluates an intention.

Required decisions:
- events that trigger reassessment;
- persistence of an existing intention while conditions remain unchanged;
- interruption and cancellation rules;
- how competing goals and urgent needs are handled;
- how action opportunities and limited attention are represented.

Risk if unresolved: NPCs may change plans every turn without cause, or continue an impossible plan after circumstances change.

### Gap H — Player action parsing and clarification
Open-ended action support is described conceptually, but the boundary between interpretation and clarification needs testing.

Required decisions:
- how compound actions are decomposed;
- how ambiguous references are resolved;
- when to ask one focused clarification;
- how the original player wording is retained for audit;
- how a player may revise or cancel an action before commitment.

Risk if unresolved: the system may silently substitute a different action or ask unnecessary questions.

### Gap I — Regression and replay harness
The stress tests define expected invariants, but actual implementation needs executable test fixtures.

Required decisions:
- deterministic fixture world states;
- scripted agent proposals and adversarial outputs;
- invariant checks after each commit;
- replayable random seeds;
- saved before/after state snapshots;
- automated regression runs after changes.

Risk if unresolved: fixes may break earlier behaviour, and a passing narrative demonstration may conceal state corruption.

### Gap J — Performance and model-call budget
The documents require progressive detail but do not yet define measurable performance limits.

Required decisions:
- which actions require no LLM call;
- when one agent is sufficient;
- when two or all three agents are required;
- maximum retries for conflicting proposals;
- context size and summarization rules;
- caching rules for unchanged state;
- latency and memory budgets for the target device.

Risk if unresolved: the simulation may become slow, expensive, or unusable on the intended local device.

## 4. Priority order

Recommended implementation order:

1. Canonical state schema and stable entity/event identifiers.
2. Single orchestrator and atomic state commit.
3. Structured proposal contract for each agent.
4. Deterministic calculation and PRNG interface.
5. World clock and active-process scheduler.
6. Character-private information boundaries.
7. NPC decision lifecycle.
8. Open-ended action parsing and clarification.
9. Replayable regression harness.
10. Performance and model-call budgeting.

This order is provisional. Dependencies may change after inspecting the actual application code.

## 5. High-risk integration questions

These questions should be answered before describing the architecture as implemented:

- Can two agents propose changes to the same entity in one simulation cycle?
- Can an agent's proposal be rejected without losing unrelated valid proposals?
- Can a committed event be replayed without applying its effects twice?
- Can the exact state before and after an action be reconstructed?
- Can an NPC maintain a private intention that is not exposed to the player?
- Can the player interrupt an action before its irreversible part occurs?
- Can a random result be reproduced from a saved seed and request record?
- Can the system continue an active process without repeatedly asking an LLM to narrate it?
- Can a new player action be resolved without modifying the approved core D20 rules?
- Can the application run the necessary orchestration locally within its device constraints?

## 6. Audit conclusion

The conceptual architecture is becoming coherent, but the largest remaining risk is the gap between natural-language principles and enforceable software contracts.

The next useful engineering step is not to invent more character scales or consequence tables. It is to inspect the actual application and define the canonical state schema, proposal format, and commit authority so that the documented principles can be enforced by code.

## 7. Scope and approval

Static design audit only. No runtime behaviour has been verified. No existing D20 mechanic is changed. All implementation choices remain open pending inspection of the current application code and target-device constraints.
