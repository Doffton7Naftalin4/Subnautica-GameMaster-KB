# THREE-AGENT RUNTIME STATE DATA MODEL PROPOSAL 0.1

**Status:** PROPOSAL / NOT APPROVED FOR IMPLEMENTATION  
**Scope:** Persistent state of one active RPG campaign and the contracts needed by a three-agent GameMaster.  
**Compatibility:** Does not change the D20 ruler geometry, difficulty levels, provisional outcome bands, or any unapproved consequence formula.  
**Important distinction:** This is a proposed campaign-runtime model. It is not a replacement for the existing Subnautica knowledge-base schema in `database/schema_v2.sql`.

## 1. Finding from repository inspection

The repository already contains a useful SQLite knowledge-base schema:

- `games`, `entities`, aliases and subtype tables describe canonical game concepts;
- `sources`, `entity_sources` and `facts` preserve provenance and confidence;
- `entity_relations` stores relationships between canonical entities;
- FTS5 supports retrieval.

The existing smoke test checks SQLite schema creation, FTS insert/update/delete, foreign keys and integrity.

That database answers questions such as "what is a scanner?" or "what recipe creates an item?". It does not, by itself, represent a particular scanner instance owned by a particular character in a particular campaign. The inspected schema has no dedicated campaign/session state, per-character private knowledge, active-process scheduler, proposal queue, or append-only campaign event ledger.

Therefore, do not overload the knowledge-base `entities` rows with live campaign state. Keep canonical facts and runtime instances separate.

## 2. Two layers, one reference path

### Layer A — Canonical knowledge base

Stable, game/version-scoped definitions:

- item type: scanner;
- creature type: Stalker;
- biome type: Safe Shallows;
- recipe definition;
- known mechanics and source-backed facts.

These records describe what something is in the game. They are not individual objects currently present in a campaign.

### Layer B — Campaign runtime

Specific instances and current facts:

- scanner instance `item:scanner:00017`;
- current owner or container;
- exact location and condition;
- current charge, if applicable and known;
- who has seen or learned about it;
- what events changed it;
- whether an ongoing process affects it.

Runtime records may reference canonical knowledge-base IDs, but must not mutate canonical definitions merely because something unusual happened during play.

## 3. Minimal runtime state domains

The model is deliberately split into a small number of domains. This is not a demand to create one table for every emotion or physical quantity.

| Domain | Stores | Must not be confused with |
|---|---|---|
| Campaign/session | campaign ID, game/version, world clock, state revision, seed metadata | canonical game data |
| Runtime entities | unique instance ID, canonical definition reference, location, condition, ownership/container, relevant dynamic properties | canonical item/creature definition |
| Character state | body condition, needs, capabilities, activity, goals, inventory references | character knowledge |
| Character knowledge | observations, received reports, beliefs, confidence, source and time | objective world state |
| Relationships | directed relationship facts and their history/provenance | temporary emotion or forced compliance |
| Active processes | bleeding, fire, flooding, pursuit, machinery, travel, recovery, etc.; start, progress, next update, stop conditions | a new event every time the process is advanced |
| Event ledger | accepted world-changing events, causes, participants, before/after references, time and provenance | proposals, jokes, rejected actions |
| Pending proposals | agent suggestions awaiting validation, their base revision and dependencies | committed facts |

A campaign may have zero or many active processes, characters, runtime objects and pending proposals.

## 4. Stable identity and references

Every runtime object receives a stable campaign-local ID. Display names are not IDs.

Suggested ID forms (illustrative only):

- `char:0004`
- `item:00017`
- `creature:00008`
- `process:00031`
- `event:00092`
- `proposal:00044`

Each runtime entity may carry a nullable reference to a canonical knowledge-base entity, plus a campaign-local identity. Two identical knives are two runtime instances even if both reference the same canonical knife definition.

A reference to a missing canonical record must not prevent a campaign instance from existing. Its definition can be marked unknown/provisional until verified.

## 5. Campaign snapshot envelope

The following JSON is illustrative, not a finalized schema or a complete save format:

```json
{
  "campaign_id": "campaign:0001",
  "game": "Subnautica",
  "game_version": "unknown",
  "state_revision": 42,
  "world_clock_seconds": 18320,
  "rng": {
    "algorithm": "implementation-defined",
    "seed_ref": "private-runtime-seed",
    "draw_index": 108
  },
  "runtime_entity_ids": ["char:0001", "item:00017", "creature:00008"],
  "active_process_ids": ["process:00031"],
  "latest_event_id": "event:00092"
}
```

The actual seed must be managed by the deterministic runtime, not invented or silently changed by an LLM. If the random engine is unavailable, the system must report that no genuine roll was performed.

The snapshot envelope is an index and consistency marker, not a giant nested dump of every entity. Detailed records can be stored separately and loaded as needed.

## 6. Character state and knowledge are separate

A character record should reference distinct components:

- physical state: health/injuries, oxygen, hunger, hydration, temperature and other applicable variables;
- capabilities: skills, equipment access and physical limitations;
- current activity/task;
- needs and current goals;
- private cognition: perceptions, beliefs, knowledge, intentions, memories and emotional state.

Not every character uses every physical variable. Unknown values remain unknown; they must not be silently initialized to convenient values.

Knowledge records need at least:

- subject character ID;
- what was observed, heard or inferred;
- source/event/speaker;
- time received or noticed;
- epistemic status (observation, report, belief, confirmed knowledge);
- confidence or uncertainty;
- whether the information may be stale.

One objective event can create different observations and beliefs for different characters. A character must not receive another character's private knowledge automatically.

## 7. Event ledger: the only accepted history

The event ledger is append-only for ordinary gameplay. Corrections do not erase history; they add a correction/superseding event with a reason and a reference to the affected event.

An accepted event should contain:

- unique event ID;
- campaign ID;
- event time and sequence;
- event type;
- actor/participants;
- causal parent event IDs, where applicable;
- affected runtime entity IDs;
- concise state changes (before/after or validated patches);
- provenance: player action, NPC action, environmental simulation, initial save, or accepted system event;
- rule/calculation references where relevant;
- commit revision.

A joke, hypothetical, unaccepted suggestion, ambiguous intent, or rejected action is not a world event. It may be kept in conversation/debug logs, but must not be inserted into canonical campaign history.

## 8. Active processes are not repeated events

A process is a persistent simulation object with its own lifecycle:

- process ID and type;
- start event ID and start time;
- affected entities;
- current parameters/progress;
- next scheduled update or update condition;
- interruption/stop conditions;
- completion or termination event ID, if any.

Example: one bleeding process may advance several times while the character moves, talks or performs another action. Each update advances its state; it does not create a second wound. A new injury requires a new causal event and may create or alter a process.

The scheduler advances elapsed world time once per accepted time interval. Three agents evaluating the same 30-second interval must not advance the world clock by 90 seconds.

## 9. Agent proposal contract

Agents do not write directly to canonical state. Each returns a proposal with:

- proposal ID and responsible agent/role;
- base state revision;
- intent/action being evaluated;
- affected entity IDs and fields;
- proposed changes or requested event;
- dependencies read (entity versions, event IDs, rules/facts);
- uncertainty and missing inputs;
- required checks/calculations;
- estimated duration and resource costs, if relevant;
- status: pending, accepted, rejected, stale, or superseded.

A proposal is not an event and does not change the world.

### Commit gate

One orchestrator/commit authority performs this sequence:

1. Verify the base revision and dependency versions.
2. Check physical possibility, access, ownership, time, resources and applicable rules.
3. Run deterministic calculations and genuine PRNG checks through software services.
4. Resolve conflicts and duplicate causal events.
5. Apply the accepted changes atomically.
6. Append exactly one accepted event (or a linked set when the action genuinely creates multiple distinct events).
7. Increment the state revision.
8. Return the committed result to all agents.
9. Allow narration only from committed changes and character-observable information.

If a proposal is stale, only affected dependencies need revalidation; it must not be blindly applied.

## 10. Transaction and consistency invariants

The runtime must enforce these invariants:

1. There is one authoritative state revision per campaign.
2. No agent can independently commit a world change.
3. Rejected or pending proposals never alter canonical state.
4. Every committed change has provenance and a unique event identity.
5. The same causal event cannot be committed twice.
6. One elapsed interval advances the world clock once, regardless of agent count.
7. A process update does not recreate its initiating event or consequence.
8. A new consequence requires a new cause or a documented state transition.
9. Private knowledge is scoped to the character who possesses it.
10. A stale proposal cannot overwrite a newer committed fact.
11. Unknown values remain unknown until evidence or a valid action changes them.
12. The event ledger can explain why the current state has its current value.

## 11. What this proposal intentionally does not decide

This proposal does not finalize:

- exact SQLite table/column layout or migration number;
- all character attributes and numerical scales;
- the full JSON Schema;
- exact process update frequencies for bleeding, fire, flooding, hunger, oxygen or other systems;
- D20 outcome formulas still marked provisional;
- model provider, agent prompt text or token budget;
- whether every low-risk NPC routine requires a separate roll.

Those require targeted tests and, where they change gameplay rules, user approval.

## 12. Recommended implementation order

1. Freeze the distinction between canonical definitions and campaign instances.
2. Define stable IDs, campaign revision and event identity.
3. Define event-ledger and atomic commit contract.
4. Define the proposal envelope and stale-proposal handling.
5. Add character-private knowledge and relationship records.
6. Add active-process lifecycle and one world-clock scheduler.
7. Build deterministic replay tests before connecting three live agents.
8. Only then create a versioned SQLite migration or runtime module.

Do not rewrite `database/schema_v2.sql` to hold campaign state until this separation and migration strategy are reviewed.

## 13. Minimum acceptance tests before implementation is called ready

- Two runtime scanner instances can share one canonical definition while having different owners, locations and charge.
- An NPC knows only what that NPC observed, inferred or received.
- A joke or rejected proposal never appears in accepted event history.
- Two agents report the same injury; one causal injury is committed.
- A second independent injury is committed as a separate event.
- A 30-second interval processed by three agents advances the clock by 30 seconds.
- A bleeding process advances while another action occurs, without recreating the wound.
- A proposal based on revision 10 is rejected or revalidated after revision 11 changes a dependency.
- A crash during commit cannot leave half of a state transition applied.
- Replaying the same accepted event sequence from the same initial state and deterministic random stream reproduces the same authoritative state.

## 14. Current assessment

The repository has a real, useful knowledge-base storage foundation and working smoke-test code for that foundation. It does not yet demonstrate a complete campaign runtime or three-agent execution engine.

This proposal defines a boundary and a candidate contract. It is not evidence that the runtime exists, that the model has been approved, or that gameplay has passed end-to-end testing.
