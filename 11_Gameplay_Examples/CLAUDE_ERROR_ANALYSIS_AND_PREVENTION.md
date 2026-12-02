# Claude Gameplay Error Analysis and Prevention

**Status:** working specification; not a claim that every source transcript has already been exhaustively audited.  
**Scope:** Subnautica roleplay transcripts in `11_Gameplay_Examples/`.  
**Purpose:** convert observed narration failures into explicit checks for a local game-master model.

## 1. Evidence and canon policy

1. Treat the seven Claude PDFs and the save-state DOCX in this directory as primary transcript evidence.
2. A transcript line is not automatically canon. First determine whether it is:
   - a user-established fact or instruction;
   - a consistent event actually accepted in play;
   - an assistant invention;
   - an assistant mistake later corrected;
   - a repeated/rewound scene caused by an earlier mistake.
3. Repeated versions of the same scene are not multiple events. Keep the latest user-approved, internally consistent version; mark superseded attempts as discarded.
4. Never silently turn a model's mistaken narration into world state.
5. When evidence conflicts, preserve the user's explicit correction over assistant narration. Preserve game canon over unsupported improvisation. Mark unresolved details as unknown.

## 2. Spatial and movement consistency

### 2.1 Separate the dimensions of a location

Do not collapse these into one vague description:

- biome / named region;
- local sub-area or cave system;
- terrain geometry (floor, ceiling, walls, opening, passage);
- water presence and water depth;
- player's vertical position and depth below sea level;
- movement mode (walking, swimming, floating, climbing, falling);
- nearby exits and their direction.

A cave can contain shallow water, dry ground, submerged sections, and transitions between them. The word “cave” alone does not establish that the player is swimming.

### 2.2 Movement-mode validation

Before narrating movement, check the geometry and medium:

- If water is only ankle-/knee-deep and the player can stand on the floor, default to wading/walking, not swimming.
- Swimming requires enough water volume/depth for the character's body to be buoyant or otherwise explicitly supported by the scene.
- Do not describe a player as simultaneously swimming and walking on a solid floor unless the scene explicitly explains the transition.
- A change of movement mode must occur at a physically plausible boundary (water deepens, ground ends, ladder begins, etc.).
- Do not teleport the player through walls, sealed doors, solid rock, or unestablished shortcuts.
- A passage must have a plausible width/height for the player and carried equipment.

### 2.3 Position continuity

After each meaningful movement, update the player's position relative to stable landmarks. Preserve:
- entry point and direction of travel;
- current room / tunnel / chamber;
- elevation and water level;
- visible exits;
- obstacles and hazards already passed.

Never move the player to a different chamber merely because it would make the next event convenient.

## 3. Depth, elevation, and water are different values

Track separately:
- depth below the sea surface (meters);
- local elevation relative to nearby terrain;
- water depth above the floor;
- player's position relative to the floor and water surface.

“Water up to the knees” describes local water depth, not sea depth. A cave floor may be far below sea level while the water above that floor is shallow. Do not infer one value from another.

When exact measurements are unavailable, use qualitative descriptions and mark numeric values unknown. Do not invent precise meters.

## 4. State persistence and action accounting

Maintain a single authoritative state ledger. Update it after every action that changes state.

Minimum player status:
- in-world time;
- health;
- oxygen;
- hunger;
- hydration;
- depth;
- current biome / local position;
- inventory and item locations;
- charge/energy for equipment when the mechanic and value are known.

Rules:
1. Every action consumes plausible in-world time. Searching, travelling, crafting, scanning, harvesting, and combat must not be compressed into implausibly short instants.
2. Oxygen is restored only when the character actually reaches a valid air source or the surface. Do not restore oxygen while the character remains underwater.
3. Do not freeze hunger, hydration, oxygen, health, time, or equipment charge when the relevant activity should change them.
4. Do not invent an exact percentage or charge value when the game mechanic or starting value is unknown.
5. Keep player inventory separate from capsule/base storage and dropped items.
6. A crafted, consumed, transferred, discarded, or stored item must be reflected in the ledger immediately.
7. If a value was not checked, mark it unknown / last confirmed rather than presenting it as current fact.

## 5. Scene continuity and rollback

Use explicit event identifiers or concise scene summaries when a long scene branches or is corrected.

When an error is discovered:
1. Stop advancing the scene.
2. Identify the last valid state before the error.
3. Restore that state.
4. Apply the corrected action once.
5. Recalculate consequences from the corrected action.
6. Mark the abandoned narration as a superseded attempt; do not retain its injuries, items, elapsed time, discoveries, or creature positions unless independently confirmed.

Do not replay already completed events as if they happened again. Do not duplicate loot, damage, travel, or discoveries because a scene was narrated twice.

## 6. Creature and environment consistency

For every creature encounter, preserve:
- known species and plausible habitat;
- relative position and distance;
- orientation and line of sight where relevant;
- current behavior (idle, fleeing, stalking, attacking, defending);
- obstacles between creature and player;
- injuries or state changes already established.

Do not make creatures appear, disappear, teleport, or change behavior without a cause. Random events must be plausible for the current biome, location, time, and situation; randomness is not permission to violate established geometry or state.

## 7. Error classification for transcript review

Tag each observed failure with one or more categories:

| Code | Category | Typical symptom |
|---|---|---|
| GEO-01 | Geometry contradiction | Player/creature passes through solid terrain or impossible opening |
| GEO-02 | Water-depth confusion | Shallow water narrated as deep swimming, or vice versa |
| GEO-03 | Vertical-coordinate confusion | Local water depth confused with depth below sea level |
| MOV-01 | Movement-mode mismatch | Walking, swimming, climbing, or floating used inconsistently |
| POS-01 | Position discontinuity | Player changes room/biome without a traversable route |
| STA-01 | State drift | Health, oxygen, hunger, hydration, time, or depth fails to update |
| INV-01 | Inventory drift | Items appear, vanish, duplicate, or move between storage and inventory |
| TIM-01 | Time compression | Long action takes implausibly little in-world time |
| CAN-01 | Canon contamination | Assistant mistake or discarded attempt becomes established fact |
| DUP-01 | Duplicate event | Replayed scene counted as a second event |
| CRE-01 | Creature continuity error | Creature teleports, changes behavior, or ignores obstacles |
| CAU-01 | Unsupported consequence | Damage, loot, discovery, or event occurs without a causal action |
| ACT-01 | Intent misread | Player's requested action is interpreted incorrectly |
| ACT-02 | Unauthorized action | Assistant chooses a consequential method or performs an extra action |
| LED-01 | Ledger/location failure | State is not tracked by owner, container, and physical location |
| VAL-01 | Unsupported value | Unknown quantity/mechanic is replaced by an invented exact number |
| PHY-01 | Medium/physics contradiction | Material or physical effect ignores the current environment |\n| TIME-01 | Time-cost estimation failure | Elapsed time is guessed, hidden, or inconsistently charged across action types |\n| TIME-02 | Off-screen activity not continuously advanced | NPC tasks are retroactively completed without a time ledger |\n| NPC-01 | Low spontaneous social agency | NPCs remain silent unless the player requests dialogue |\n| NPC-02 | Reactive-only characterization | NPCs only react to the player's immediate action and never initiate |\n| NPC-03 | Autonomy contract not operationalized | GM promises independent goals but does not advance NPC plans |\n| NPC-04 | Ensemble spatial continuity failure | NPCs are placed together despite being in separate locations |

For each error record: transcript/file, page or turn, short quote/paraphrase, expected behavior, actual behavior, severity, correction, and preventive rule.

## 8. Required pre-response validation

Before sending each game-master response, internally verify:

- [ ] Does the player's current location match the previous state?
- [ ] Is the described movement physically possible in the established terrain?
- [ ] Does the movement mode match water depth and support?
- [ ] Are sea depth, local elevation, and water depth kept distinct?
- [ ] Are exits and obstacles respected?
- [ ] Are all status values and inventory changes accounted for?
- [ ] Is elapsed time plausible?\n- [ ] Is every time cost derived from explicit movement/action segments or an established tariff, rather than an undisclosed guess?\n- [ ] Are oxygen and device charge recalculated from the same elapsed-time ledger?\n- [ ] Is oxygen consumed only during confirmed underwater time and restored only at a confirmed breathable air volume/surface?\n- [ ] Does every room have an explicit water level, floor/ceiling geometry, and breathable-air location?\n- [ ] Do food and drink stat changes come from established item effects rather than invented numerical gains?\n- [ ] Does every stat change have a recorded cause, amount, and source?
- [ ] Are creature positions and behaviors continuous?
- [ ] Is this event genuinely new, rather than a replay of a superseded scene?
- [ ] Are unknown facts clearly marked rather than guessed?
- [ ] Did the player explicitly authorize every movement, pickup, transfer, crafting, installation, firing, and resource expenditure?
- [ ] Is each item in exactly one authoritative location (or explicitly split/consumed)?
- [ ] Did I check player inventory, base storage, containers, vehicles, and NPC-held items before claiming a shortage?
- [ ] Does every numeric value have a traceable source? Are guesses clearly provisional?
- [ ] Does the method I chose match the player's stated intent and established habits?
- [ ] Do all characters, vehicles, and creatures fit through the geometry I described?
- [ ] Are environmental/material effects valid in the current medium?
- [ ] Are dialogue callbacks supported by the event log?\n- [ ] Do companions continue plausible tasks and routines while the player acts elsewhere?\n- [ ] Do NPCs have persistent goals, needs, locations, knowledge, relationships, and personal inventories?\n- [ ] Are spontaneous conversations grounded in who is present and can hear each other, without forcing every NPC to speak every turn?\n- [ ] Are off-screen actions supported by elapsed time, tools, materials, permissions, and physical capability?\n- [ ] Are autonomous resource uses recorded with owner, quantity, and permission?\n- [ ] Do NPCs make independent choices, including disagreement/refusal, without taking control of the player character?

If any check fails, correct the narration before presenting it.

## 9. Current confirmed observations

The user has explicitly identified a recurring spatial-language failure: Claude can narrate “swimming through a cave” while the water is only knee-deep. This is a geometry / water-depth / movement-mode contradiction and must be prevented by sections 2 and 3.\n\nThe NPC agency audit confirms repeated user complaints that companions behave like passive furniture or remain silent unless prompted. Claude explicitly admits it had paused the characters while the player decided, then repeatedly promises autonomy and more spontaneous dialogue. The first attempted autonomous scene also forgets the second capsule and submersible location. Evidence and requirements are recorded in `CLAUDE_AUDIT_NPC_AGENCY_AND_DIALOGUE.md`.\n\nThe second evidence pass also confirms: (1) Claude initially estimated oxygen/time costs by eye and revised them after the player challenged the loss; (2) Claude assigned exact hunger/hydration gains to soup while explicitly calling the numbers its own; and (3) Claude described an underwater wreck interior as knee-deep water before correcting it to a flooded room with a separate air pocket. Evidence and line references are recorded in `CLAUDE_AUDIT_STATE_TIME_OXYGEN_PASS2.md`.

Other error categories in this document are review labels and validation requirements. They must not be reported as observed transcript incidents until the corresponding source passage has been checked.

## 10. Audit status

- Repository contains seven Claude PDF transcript snapshots and a separate save-state DOCX under `11_Gameplay_Examples/`.\n- Confirmed chronological order: `Claude.pdf` → `Claude 1.pdf` → `Claude 2.pdf` → `Claude 3.pdf` → `Claude 4.pdf` → `Claude 5.pdf` → `Claude 6.pdf`. The concatenated text file's physical section order is different and must not be used as chronology.
- Initial evidence-based transcript audit: **completed and recorded** in `CLAUDE_AUDIT_FINDINGS_INITIAL.md`.\n- Second focused pass (chronology, time, oxygen, and survival stats): **completed and recorded** in `CLAUDE_AUDIT_STATE_TIME_OXYGEN_PASS2.md` (three additional confirmed incidents, A-15 to A-17).\n- Focused NPC agency/dialogue audit: **completed and recorded** in `CLAUDE_AUDIT_NPC_AGENCY_AND_DIALOGUE.md`; recurring complaints and four NPC failure categories are documented. Full NPC-by-NPC idle-time audit remains in progress.
- Full page-by-page audit, including dedicated movement/depth/time/oxygen/hunger/hydration analysis: **still in progress**.
- The initial report uses extracted-text line references, not PDF page numbers, and deduplicates repeated overlapping passages from Claude 5.pdf and Claude 6.pdf.
- This document remains the prevention specification; the findings report contains observed incidents and evidence.


## 10. NPC autonomy: operational simulation rules

The second focused NPC audit found both genuine independent behavior and recurring failures. Do not label every NPC as passive: Kesha independently left the base and followed the player for his own motive; the crew continued separate tasks during an hour-long wait; Mark used a shared resource after the user explicitly established the shared-resource rule; and the crew initiated a radio check while the player was away. These are positive examples to preserve.

The same audit found that autonomy is intermittent rather than reliably persistent. A later scene placed companions at the surface when they were actually waiting in capsule 12. Repeated routine summaries also risk reducing characters to static roles. See `CLAUDE_AUDIT_NPC_AUTONOMY_CONTINUITY_PASS2.md`.

### Additional classification codes

| Code | Category | Typical symptom |
|---|---|---|
| NPC-05 | Independent NPC initiative | NPC independently starts a plausible action or trip for a personal/assigned motive |
| NPC-06 | Conditional cooperation | NPC bargains, refuses, delays, or chooses whether to help rather than obeying automatically |
| NPC-07 | Resource-permission boundary | NPC uses shared resources only under established permissions and leaves player-held/reserved items alone |
| NPC-08 | Situational NPC communication | NPC initiates relevant dialogue/contact based on concern, events, relationships, or task coordination |

These are descriptive codes, not automatically error codes. Use them to record positive evidence as well as failures.

### Required NPC task record

For each active task, store:
- task ID and owner;
- goal and reason the NPC chose it;
- current location and destination;
- required tools, materials, permissions, and energy;
- start time, expected duration, and progress;
- interruption conditions and risks;
- last decision and next decision point;
- completion, failure, or cancellation result.

When time passes, advance NPC tasks in chronological order. A compressed summary is allowed only after the underlying time, movement, resource use, and state transitions have been reconciled. A single “one hour later” narration must not be used to invent arbitrary completed actions.

### NPC movement and scene admission

Before narrating an NPC in a scene, check the location ledger. If the NPC is elsewhere, establish a traversable route and account for travel time, vehicle capacity, oxygen, and other constraints. Radio contact does not imply physical arrival. A character must never be moved to a convenient scene merely to provide dialogue or assistance.

### Routine progression

A routine is a default behavior, not a permanent state. Work, cooking, journaling, sleep, observation, and maintenance must have meaningful progress or changing conditions. When a task finishes, the NPC chooses a new task based on goals, needs, personality, available resources, and current events. Repeating the same status phrase without state change is not evidence of autonomy.

