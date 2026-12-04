# THREE-AGENT SHARED STATE AND CONFLICT RESOLUTION TEST 0.1

**Status:** PROVISIONAL / ARCHITECTURE TEST  
**Project:** Subnautica GameMaster / RPG Terminal  
**Purpose:** Prevent multiple simulation agents from creating contradictory realities, duplicating consequences, or overwriting valid state while dividing work between character simulation, world simulation, and calculations.

## 1. Core principle

There is one authoritative world state and one ordered history of accepted events.

The three agents are specialized reasoning workers, not three independent worlds. Each may analyze the same situation from a different responsibility, but none may silently create a competing canonical reality.

An agent's proposal is not automatically a world-state change. It must be checked, accepted, and committed through a controlled update process.

## 2. Canonical state domains

The state should distinguish at least:

- **World state:** location, geometry, environment, structures, objects, hazards, and physical conditions.
- **Character state:** health, needs, capabilities, current activity, and other persistent conditions.
- **Character cognition:** perceptions, knowledge, beliefs, memories, intentions, and emotional state.
- **Relationships and social context:** observed interactions, relationship history, group context, and current constraints.
- **Active processes:** ongoing fire, bleeding, pursuit, flooding, machinery operation, weather, or other processes that continue over time.
- **Event history:** accepted events and their causal links.
- **Pending proposals:** unresolved actions, uncertain interpretations, or updates awaiting validation.

These domains are related but must not be collapsed into one undifferentiated text summary.

## 3. Responsibility and authority

### Agent 1 — Character and creature simulation
May propose:
- an agent's perception of an event;
- an interpretation or belief based on available information;
- an emotional or cognitive change;
- an intention or decision;
- an attempted action;
- a social response.

Must not directly rewrite:
- objective environmental facts;
- another character's private thoughts;
- physical outcomes that have not been resolved;
- random results or arithmetic.

### Agent 2 — World and environment simulation
May propose:
- environmental and physical state changes;
- object, structure, and equipment changes;
- event progression and ecological responses;
- sensory signals that could reach characters;
- consequences caused by physical processes.

Must not directly rewrite:
- a character's private belief or intention;
- a character's consent, loyalty, or emotional response;
- player-controlled decisions.

### Agent 3 — Calculation and consistency
May:
- calculate values using approved rules;
- validate resource and time changes;
- check prerequisites and constraints;
- detect contradictions, duplicate updates, and invalid transitions;
- request clarification or a new simulation pass when inputs are insufficient.

Must not invent:
- missing world facts;
- character motives;
- random rolls;
- unsupported rules or modifiers.

The responsibility split is a default ownership model, not a claim that one agent can never provide useful observations outside its domain. Cross-domain suggestions are allowed; canonical writes still require validation.

## 4. Proposed event transaction

For each consequential action or world event:

1. **Read snapshot:** all involved agents receive the same relevant state version and event history.
2. **Analyze:** each assigned agent returns a structured proposal, not a free-form rewrite of the entire world.
3. **Check dependencies:** proposals identify the facts, rules, and prior events they rely on.
4. **Resolve conflicts:** incompatible proposals are compared against canonical facts, ownership boundaries, and approved mechanics.
5. **Calculate:** required deterministic calculations are performed from validated inputs.
6. **Commit:** accepted changes are applied once to the canonical state as a new version.
7. **Notify:** agents receive the committed result before reasoning about dependent events.
8. **Present:** the player receives only relevant observable information and consequences.

A failed or rejected proposal does not alter canonical state.

## 5. Conflict resolution rules

When proposals disagree:

1. Preserve already established canonical facts unless a new event legitimately changes them.
2. Prefer the responsible domain agent for its own domain, subject to physical constraints and approved rules.
3. Prefer deterministic calculation results over estimates or invented arithmetic.
4. Do not let an agent's confident tone substitute for evidence.
5. If the conflict depends on unknown information, preserve uncertainty rather than choosing an unsupported answer.
6. If two outcomes remain genuinely possible, resolve them using the appropriate established mechanic or ask for clarification when player intent is unclear.
7. Record the reason for a consequential rejection or override so the same conflict is not repeatedly rediscovered.

No majority vote between agents can make an impossible event physically possible or turn an unsupported claim into a fact.

## 6. State versioning and duplicate prevention

Each accepted commit should have:
- a unique event identifier;
- the state version it was based on;
- the entities and state fields changed;
- the causal event or action that justified the change;
- the time interval consumed, if any;
- the calculation or rule reference, where applicable.

Before applying an update, check whether the same event or consequence has already been committed.

If two agents independently report the same explosion, injury, or equipment failure, that is not automatically two explosions, injuries, or failures. Merge proposals when they refer to the same underlying event.

If a later event causes a second injury or renewed damage, record it as a new event with its own cause.

## 7. Stale proposals and concurrent changes

A proposal based on an old state snapshot may become invalid if another event changes one of its dependencies.

Example:
- Agent 1 proposes that a creature can reach a character.
- Agent 2 commits a barrier closing between them.
- The old movement proposal must be revalidated against the new geometry before it can be committed.

Do not apply stale proposals blindly. Recompute only the affected dependencies, not the entire simulation.

## 8. Time and process ownership

Time must be advanced once for a resolved action interval, not once per agent.

Ongoing processes should have explicit active state and update conditions. Multiple agents may analyze a fire or pursuit, but the process must not progress three times because three agents considered it.

When one action consumes time, all relevant active processes are evaluated over that same interval according to their own rules. A process is not restarted merely because a new turn or agent response occurs.

## 9. Missing data and uncertainty

Agents must label the difference between:
- known canonical fact;
- observed evidence;
- inference;
- hypothesis;
- unresolved unknown.

If a necessary input is missing, the agent should request it or return a bounded conditional proposal. It must not fill gaps with invented values and then treat them as established facts.

Uncertainty may remain in the world state until new evidence or an action resolves it.

## 10. Efficiency: do not run every agent for everything

Use the smallest sufficient set of agents:
- simple arithmetic or a routine state update may need only deterministic code;
- a character's private reaction may need Agent 1;
- a physical environmental change may need Agent 2;
- a complex event involving people, environment, and calculations may need all three;
- Agent 3 should audit consequential calculations and consistency, not re-evaluate every line of dialogue.

Reuse unchanged validated state. Trigger deeper analysis for meaningful, dangerous, irreversible, ambiguous, or cascading events.

## 11. Scenario tests

### Test A — One injury, multiple observers
Two agents report the same character being injured. The injury is committed once, while each observer may have a separate perception.

### Test B — Contradictory access
Agent 1 proposes that an NPC escapes through a passage; Agent 2 reports that the passage is physically sealed. The action is re-evaluated against the canonical geometry.

### Test C — Same time interval
All three agents process a 30-second action. The world clock advances 30 seconds, not 90.

### Test D — Stale movement proposal
A route becomes blocked after a proposal is generated. The old proposal cannot be committed without revalidation.

### Test E — Private reaction
Agent 1 proposes an NPC feels fear. Agent 2 cannot overwrite that private state merely because the NPC outwardly appears calm.

### Test F — Unsupported certainty
An agent asserts a creature is dead without sufficient evidence. The system preserves the uncertain status until an observation or rule-supported resolution is available.

### Test G — Duplicate fire progression
Two agents report that an active fire spreads during the same interval. The spread is evaluated once for that interval.

### Test H — New causal event
A second explosion occurs after the first event has already been committed. It is recorded as a new event, not merged with the first.

### Test I — Calculation disagreement
An agent's estimated oxygen consumption conflicts with the approved deterministic calculation. The approved calculation controls the numeric state; narrative text is corrected to match.

### Test J — Unknown outcome
The agents cannot establish whether a damaged structure will collapse. The system records the uncertainty and identifies what observation, time progression, or action could resolve it.

## 12. Failure conditions

The design fails if:
1. agents maintain contradictory canonical states;
2. proposals are committed without validation;
3. the same event or time interval is applied more than once;
4. stale proposals ignore changed dependencies;
5. one agent overwrites private character state outside its authority;
6. an LLM fabricates random results or arithmetic;
7. uncertainty is silently converted into fact;
8. every task invokes all agents regardless of need;
9. an agent's confidence is treated as proof;
10. the system rewrites history instead of recording a new causal event.

## 13. Acceptance criteria

The design passes when all agents reason from a shared state snapshot, submit bounded proposals, respect domain ownership, resolve conflicts against canonical facts and approved mechanics, commit each consequence once, and update only affected dependencies.

## 14. Scope and approval

This is a provisional orchestration and state-integrity test. It does not mandate a particular software framework, database, message format, or model provider. It does not change the D20 geometry, difficulty levels, outcome bands, or consequence formulas. Implementation details and performance costs require separate testing.
