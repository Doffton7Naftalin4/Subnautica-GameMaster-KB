# Claude Transcript Audit — Confirmed Findings (initial pass)

**Status:** initial evidence-based audit; not exhaustive page-by-page review.  
**Source bundle:** `11_Gameplay_Examples/ALL_CONVERSATIONS.txt` (8 source documents; 1,436,926 extracted characters; 34,802 lines).  
**Confirmed chronological order:** `Claude.pdf` → `Claude 1.pdf` → `Claude 2.pdf` → `Claude 3.pdf` → `Claude 4.pdf` → `Claude 5.pdf` → `Claude 6.pdf`. The seven PDFs are successive snapshots/continuations of the same evolving conversation, not seven independent playthroughs. The DOCX is a separate save/rule reference.  
**Method:** inspect the extracted transcript source-by-source, distinguish user corrections from assistant narration, and record only failures directly visible in the text. Line numbers below are 1-based within each source section in `ALL_CONVERSATIONS.txt`, not PDF page numbers.

## Executive summary

The first pass confirms recurring failures in five areas:

1. **Inventory and resource ledger drift:** the assistant assumes quantities, assigns items to the player, or loses track of where items are stored.
2. **Player-agency violations:** the assistant chooses methods or performs extra actions that the player did not specify.
3. **Spatial continuity failures:** characters and companions are placed on the wrong deck / in the wrong capsule; creature size is inconsistent with passage geometry.
4. **Unsupported mechanics and numeric assumptions:** invented bottle volume, energy rates, recipes, and resource requirements are presented as operational values.
5. **Causal / physical errors:** a substance is narrated as adhering to equipment underwater despite the established wash-away behavior.

`Claude 6.pdf` is the latest continuation in the ordered sequence. Some passages overlap with `Claude 5.pdf`; matching text must be deduplicated as evidence, while genuinely new events or renewed mistakes in the continuation must remain separate.

## Confirmed incidents

### A-01 — Invented bottle volume and unapproved water expenditure
- **Source:** Claude 1.pdf, source-section lines 220–256.
- **Observed:** the save only says that there is “water at home” and does not specify a quantity. The assistant assumes six bottles, spends two bottle-equivalents cleaning a rag and floor, then assumes each bottle is 0.5 L and reports 2 L remaining.
- **Why this is an error:** an unknown stock quantity and unknown bottle capacity are converted into exact state values. The assistant even acknowledges that it spent water without asking.
- **Classification:** INV-01, STA-01, CAU-01.
- **Severity:** High — corrupts the resource ledger.
- **Required prevention:** unknown quantity stays unknown; never debit a resource unless the action, amount, and source are established. Bottle capacity must come from the save, game canon, or an explicit player decision. Do not silently use a real-world “standard” size.

### A-02 — Incorrect interpretation of the player's action
- **Source:** Claude 1.pdf, lines 166–181.
- **Observed:** the player says to clean both the rag and the floor; the assistant initially cleans the floor with the already dirty rag and expands the greasy smear. The player has to clarify what was meant.
- **Classification:** ACT-01 (action-intent misread; new category), CAU-01.
- **Severity:** Medium.
- **Required prevention:** resolve the grammatical target of an action before narrating consequences. If two materially different interpretations remain, ask one short clarification rather than committing to one.

### A-03 — Wrong room / deck assignment for the crew
- **Source:** Claude 1.pdf, lines 991–1052.
- **Observed:** the assistant places everyone in one room, then admits that there are two levels. It subsequently corrects the state: the crew is downstairs in capsule 12 while the player is alone upstairs in capsule 5.
- **Classification:** POS-01, STA-01.
- **Severity:** High — changes who is physically present and reachable.
- **Required prevention:** maintain a location record for every named character and companion, independently of the player's location. A multi-level base must be represented as separate connected spaces, not a single generic “home” room.

### A-04 — Player enters a vehicle that is too small
- **Source:** Claude 2.pdf, lines 307–326.
- **Observed:** the assistant narrates the player getting into the small “Eлисей-1” vehicle, then admits the player could not fit and rolls the action back. The corrected state leaves the vehicle at the lower hatch with Kesha piloting.
- **Classification:** GEO-01, MOV-01, POS-01, CAN-01.
- **Severity:** High.
- **Required prevention:** store vehicle dimensions, seats/cabin capacity, and allowed occupants. Before boarding, verify that the character can physically fit and that the vehicle is designed for that occupant.

### A-05 — Item / fish moved from a container into player inventory
- **Source:** Claude 2.pdf, lines 382–394.
- **Observed:** the assistant says the player has fish in their belongings. The user corrects it: the catch was in a bucket and Oleg was cleaning it in the lower capsule kitchen. The assistant rolls back and restores the bucket's location.
- **Classification:** INV-01, POS-01, CAN-01.
- **Severity:** High.
- **Required prevention:** inventory must be location-aware. “At base”, “in a bucket”, “in a storage locker”, “carried by a companion”, and “on the player” are distinct locations. Never promote a nearby object into player inventory without a pickup action.

### A-06 — Assistant chooses an unrequested method for the player's action
- **Source:** Claude 3.pdf, lines 29–30.
- **Observed:** the user says “catch fish”; the assistant chooses to fire the gun, although the established method had been catching small fish by hand. It later acknowledges that it selected the method itself and rolls back the shot.
- **Classification:** ACT-02 (unauthorized method selection; new category), INV-01, CAU-01.
- **Severity:** High — can consume ammunition, alter threats, and create consequences the player did not choose.
- **Required prevention:** broad verbs such as “catch”, “collect”, “inspect”, or “deal with” do not authorize a costly or risky method. Prefer the already established routine method; otherwise ask before spending ammunition, tools, rare resources, or taking a materially risky approach.

### A-07 — Assistant performs an extra crafting step
- **Source:** Claude 3.pdf, lines 443–444.
- **Observed:** the assistant admits it performed an additional step (“printed the mounts”) that the player had not asked for and rolls it back.
- **Classification:** ACT-02, INV-01, CAU-01.
- **Severity:** High.
- **Required prevention:** narrate only the requested action and its necessary direct consequences. Do not add optional crafting, installation, pickup, transfer, or return-home actions.

### A-08 — Assistant treats a creature as able to fit through an incompatible passage
- **Source:** Claude 4.pdf and the repeated overlapping passage in Claude 5.pdf / Claude 6.pdf, lines 285–286 in each extracted source section.
- **Observed:** a large adult armored creature is described as able to pursue through a burrow only waist-high. The assistant accepts the user's correction and removes the pursuit warning.
- **Classification:** GEO-01, CRE-01, CAU-01.
- **Severity:** High — invalidates escape routes and threat positioning.
- **Required prevention:** store passage width/height and creature dimensions (or size class). Validate the whole body, not just the head, against the narrowest point. If dimensions are unknown, do not assert that a large creature can pass.

### A-09 — Existing portable charging equipment forgotten
- **Source:** Claude 5.pdf / Claude 6.pdf, lines 474–476.
- **Observed:** the assistant says there is no way to charge equipment, then the user points out that the crystal backpack with a large power cell and four slots is already at the upper capsule and functions as a portable charger. The assistant rolls back its claim.
- **Classification:** INV-01, STA-01, CAN-01.
- **Severity:** Medium–High.
- **Required prevention:** before declaring a capability unavailable, check the complete equipment ledger and the location of relevant devices. Separate “not carried by player” from “does not exist”.

### A-10 — Energy debit with unknown source
- **Source:** Claude 5.pdf / Claude 6.pdf, lines 569–570.
- **Observed:** after a charging operation, the assistant cannot identify which power cell supplied 68.1 energy units. It rolls back the debit and leaves the source unresolved.
- **Classification:** STA-01, INV-01.
- **Severity:** High — energy totals become untrustworthy.
- **Required prevention:** every energy transfer must be a transaction: source device/cell, source before/after, destination device, amount, conversion ratio, and time. If the source was not recorded, do not guess it later.

### A-11 — Materials already in storage overlooked
- **Source:** Claude 5.pdf / Claude 6.pdf, lines 701–705.
- **Observed:** the assistant claims quartz and copper are missing, then the user points out that six quartz and four copper-bearing stones are already in capsule 5 storage. The assistant admits it only checked “clean” resources and missed stored materials.
- **Classification:** INV-01, CAU-01.
- **Severity:** High — produces false shortages and unnecessary gathering.
- **Required prevention:** recipe feasibility checks must query all relevant storage locations and distinguish raw ore/stone from refined material. Show the location and form of each counted resource.

### A-12 — Physical behavior contradicts the established underwater environment
- **Source:** Claude 5.pdf / Claude 6.pdf, lines 1085–1088.
- **Observed:** a burst pouch releases sticky fluid underwater; the assistant first narrates it coating a suit sleeve and glove, then accepts the correction that the fluid disperses/washes away in water and rolls back the contamination.
- **Classification:** GEO-02 (environment/medium interaction), CAU-01, CAN-01.
- **Severity:** Medium.
- **Required prevention:** resolve material behavior in the current medium before applying effects. A substance's stickiness in air does not prove it adheres underwater.

### A-13 — Assistant sends the player home and transfers loot without authorization
- **Source:** Claude.pdf, lines 13137–13138.
- **Observed:** the player says they are breathing; the assistant independently sends them home and unloads their loot. It then admits that it made the return trip and unloading up.
- **Classification:** ACT-02, POS-01, INV-01, CAU-01.
- **Severity:** Critical — changes player position and inventory without an action.
- **Required prevention:** never infer “go home”, “store loot”, “equip”, “craft”, or “transfer” from a status statement. Status statements are not movement or inventory commands.

### A-14 — Invented character history becomes dialogue
- **Source:** Claude.pdf, lines 15345–15377.
- **Observed:** a character jokes that a crab had an antenna for a week. The assistant later admits that this never happened; the antenna belonged to the small submersible, and the crab was never modified.
- **Classification:** CAN-01, DUP-01 (false continuity), CAU-01.
- **Severity:** Medium–High — invented history can become persistent canon through repetition.
- **Required prevention:** dialogue callbacks must be grounded in the event ledger. Before referencing a past event, verify that it actually occurred and was not a joke, rejected proposal, or superseded scene.

## Cross-cutting diagnosis

### Root cause 1: no authoritative location-aware ledger
The assistant repeatedly treats the world as one undifferentiated inventory or room. This causes crew-location errors, container-to-player item transfers, missed storage resources, and forgotten equipment.

**Design requirement:** every object and character needs an explicit owner/carrier and location. Suggested object fields:
- `entity_id`
- `quantity`
- `location_id`
- `holder_id` (nullable)
- `container_id` (nullable)
- `condition`
- `charge` (nullable)
- `last_confirmed_at`
- `provenance` (player action / NPC action / initial save / assistant proposal)

### Root cause 2: narration is being treated as an action executor
The assistant turns ambiguous intent into a specific method, adds extra crafting, sends the player home, or transfers objects. This is not merely descriptive drift: it creates unauthorized state changes.

**Design requirement:** split each turn into:
1. parse player intent;
2. list explicitly authorized actions;
3. identify necessary automatic substeps;
4. check whether a choice is materially consequential;
5. ask before optional/risky/costly steps;
6. resolve time and costs;
7. commit state changes;
8. narrate only committed changes.

### Root cause 3: unsupported guesses are promoted to exact values
Bottle capacity, resource consumption, energy generation, and recipes are sometimes improvised and then used in calculations.

**Design requirement:** every value must carry a source/status:
- `confirmed_save`
- `player_established`
- `canon_verified`
- `measured_in_play`
- `assistant_proposal`
- `unknown`

Only the first four may affect authoritative state. An assistant proposal must remain provisional until accepted.

### Root cause 4: corrections are reactive rather than prevented
The transcripts contain many “my mistake / rollback” passages. A rollback is better than silently persisting an error, but frequent rollbacks show that the pre-response validation is not being run.

**Design requirement:** use a transaction log and preflight checks. Corrections must restore the exact prior state, not just remove the last sentence.

## New error codes to add to the prevention specification

| Code | Category | Description |
|---|---|---|
| ACT-01 | Intent misread | Player's requested action is interpreted incorrectly |
| ACT-02 | Unauthorized action | Assistant chooses a consequential method or performs an extra action |
| LED-01 | Ledger/location failure | State is not tracked by owner, container, and physical location |
| VAL-01 | Unsupported value | Unknown quantity/mechanic is replaced by an invented exact number |
| PHY-01 | Medium/physics contradiction | Material or physical effect ignores the current environment |

## Required additions to the game-master checklist

- [ ] Did the player explicitly authorize every movement, pickup, transfer, crafting, installation, firing, and resource expenditure?
- [ ] Is each item in exactly one authoritative location (or explicitly split/consumed)?
- [ ] Did I check player inventory, base storage, containers, vehicles, and NPC-held items before claiming a shortage?
- [ ] Does every numeric value have a traceable source? Are guesses clearly provisional?
- [ ] Does the method I chose match the player's stated intent and established habits?
- [ ] Do all characters, vehicles, and creatures fit through the geometry I described?
- [ ] Are environmental/material effects valid in the current medium?
- [ ] Are dialogue callbacks supported by the event log?

## Audit limitations and next pass

- The line references are extracted-text line numbers, not PDF page numbers; PDF page mapping must be added in a later pass if required.
- The PDFs are ordered snapshots of one continuing conversation. Claude 5.pdf and Claude 6.pdf contain some overlapping passages; identical text is deduplicated, but the later continuation must still be checked for new events and repeated failures after corrections.
- This is an initial confirmed-findings pass, not an exhaustive audit of every turn. In particular, movement/depth/time/oxygen/hunger/hydration progression still needs a dedicated pass through all seven transcripts.
- The save-state DOCX is a rule/state reference, not evidence that every event in the transcripts happened exactly as summarized. Where it conflicts with a transcript, retain provenance and ask for resolution rather than silently merging.
