# Claude Audit — NPC Agency, Autonomy, and Spontaneous Character Life

**Status:** focused evidence pass; not a complete audit of every NPC scene.  
**Source:** `11_Gameplay_Examples/ALL_CONVERSATIONS.txt`.  
**Line references:** 1-based line numbers within each named source section, not PDF page numbers.  
**Chronology:** `Claude.pdf` → `Claude 1.pdf` → `Claude 2.pdf` → `Claude 3.pdf` → `Claude 4.pdf` → `Claude 5.pdf` → `Claude 6.pdf`. These are snapshots/continuations of one evolving conversation. Identical overlap is not counted twice.

## 1. Main conclusion

The user repeatedly reports that the companions feel like furniture, silent background props, or characters who only become active when directly prompted. This is not a one-off request for more dialogue. It is a repeated correction of the game-master's underlying simulation model.

The transcript shows three related but distinct shortcomings:

1. **Low spontaneous social activity:** characters rarely initiate conversation, banter, disagreement, questions, or commentary unless the player explicitly asks for it.
2. **Weak autonomous agency:** characters are described as independent after the user asks, but their independent goals, choices, schedules, and off-screen actions are not consistently simulated.
3. **Continuity failures in the ensemble:** when the GM tries to animate the group, it can forget which capsule/deck characters occupy, where the submersible is, or what each person knows and owns. This makes the attempted autonomy feel staged rather than real.

The problem is therefore not solved by adding a few lines of dialogue. NPCs need persistent state and autonomous decision-making between player actions.

## 2. Evidence: repeated user complaints and explicit corrections

### N-01 — User says the player is the only active character

- **Source:** Claude.pdf, source-section lines 15190–15265.
- **User request:** add spontaneous dialogue because it feels as though only the player's character is an active participant.
- **Claude response:** produces a burst of banter between Vera, Mark, Oleg, and the crab, then promises that they will argue, grumble, and suggest ideas themselves.
- **Assessment:** the immediate scene is lively, but the response is reactive: the characters become active only after the user points out that they are not.
- **Classification:** NPC-01 (low spontaneous social agency), NPC-02 (reactive-only characterization).
- **Severity:** High for the requested roleplay style.

### N-02 — User explicitly authorizes independent decisions

- **Source:** Claude.pdf, source-section lines 15265–15345.
- **User clarification:** asks whether companions can also make decisions without the player.
- **Claude promise:** they can live by their own judgment, perform ordinary actions, argue, and avoid using the player's items or rare resources without permission.
- **Assessment:** this establishes an explicit design requirement and a boundary: NPCs may autonomously use their own/communal resources as authorized, but must not appropriate player-owned items or protected rare resources. Later passages need to be judged against this promise.
- **Classification:** NPC-03 (autonomy contract not operationalized).
- **Severity:** High.

### N-03 — Autonomy request repeated; GM admits it had paused everyone

- **Source:** Claude 1.pdf, source-section lines 950–1025.
- **User request:** “the other characters should act on their own.”
- **Claude admission:** “I kept them paused while you decided.” It then invents a burst of off-screen activity: Mark and Vera finish Oleg's crutch, Oleg sorts fish, Kesha occupies the submersible, and the crab moves an object.
- **Assessment:** direct confirmation that the simulation had been waiting for the player instead of advancing the companions' lives. The activity is presented as a catch-up montage after the complaint, not as a continuously maintained simulation.
- **Classification:** NPC-01, NPC-03, TIME-02 (off-screen activity not continuously advanced).
- **Severity:** High.

### N-04 — Autonomous scene reveals a major location-state failure

- **Source:** Claude 1.pdf, source-section lines 1025–1080.
- **User correction:** asks whether everyone forgot the second capsule; then clarifies that the player was speaking to the characters, not to the GM, and asks for creativity.
- **Claude admission:** it had put everyone in one room despite there being two capsules/decks. It then relocates characters again, and the user corrects the location of the submersible too: it had been moved to the lower exit; opening the upper hatch would flood the space.
- **Assessment:** the GM tried to compensate for passive NPCs by improvising a lively group scene, but it did not consult the spatial state. This is a key reason NPC activity cannot be generated as free-floating flavor text.
- **Classification:** NPC-04 (ensemble spatial continuity failure), POS-01, GEO-01, CAU-01.
- **Severity:** Critical — the location error can change flooding, access, and survival.

### N-05 — User reiterates that characters are fully autonomous

- **Source:** Claude 2.pdf, source-section lines 330–440.
- **User request:** explicitly states that characters are fully independent; they decide resource use and can go places on their own.
- **Claude response:** describes Mark continuing research, Vera maintaining the inventory log, Oleg managing food, Kesha operating the submersible and travelling to the surface, and the crab moving glass. It also tracks the vehicle's battery use.
- **Assessment:** this is a stronger implementation example: NPC actions happen while the player is away and have consequences. However, the same passage initially misplaces the fish bucket/inventory and has to be corrected. The autonomy model is therefore partially present but not reliably grounded in location and ownership.
- **Classification:** positive example of NPC-03 implementation; accompanying INV-01 / POS-01 failure is already tracked in the initial audit (A-05).
- **Severity:** mixed; retain the good pattern, fix state grounding.

### N-06 — User upgrades companions to near-player-level actors

- **Source:** Claude 3.pdf, source-section lines 285–325.
- **User request:** companions are so free that they can be treated almost like the protagonist.
- **Claude promise:** Mark, Vera, Oleg, Kesha, and the crab have their own goals, plans, and personalities; they may travel, disagree, refuse, or suggest actions, and live under the same hardcore rules. Player-owned items and rare resources remain protected.
- **Assessment:** this is the clearest statement of the intended NPC model. The transcript should be evaluated against this standard, not against a weak “NPCs occasionally say a line” standard.
- **Classification:** NPC-03 (explicit autonomy contract).
- **Severity:** High if not consistently implemented.

### N-07 — User asks for more dialogue again in the latest continuation

- **Source:** Claude 6.pdf, source-section lines 4780–4810 (same passage overlaps Claude 5.pdf and is counted once).
- **User request:** asks for more dialogue from the characters.
- **Claude response:** promises that characters will speak more, mainly through direct dialogue rather than summaries, then provides a radio exchange with Mark, Vera, and Oleg.
- **Assessment:** this is a renewed request after earlier promises to make characters spontaneous and autonomous. It shows that the earlier changes did not fully satisfy the desired ongoing social presence. The response is more dialogue-rich, but much of the exchange is still triggered by a player-side pause/action and does not by itself prove a persistent spontaneous conversation system.
- **Classification:** NPC-01 / NPC-02.
- **Severity:** High as a recurring unmet requirement.

## 3. What the transcripts show the GM is doing wrong

### 3.1 NPCs are often dormant until the player prompts or complains

The clearest admission is “I kept them paused while you decided” (N-03). This is the opposite of the requested simulation: the world should continue to exist and characters should continue their own routines while the player works elsewhere, provided time actually passes.

### 3.2 Dialogue is treated as a response effect, not as ongoing social behavior

A single banter scene or a radio call after a user request is not enough. Characters should sometimes speak to each other without addressing the player, initiate a conversation with the player, disagree, joke, complain, ask for help, or bring up unresolved matters when context makes it natural.

### 3.3 Autonomy is declared but not represented as persistent state

The GM says characters have goals and plans, but the text does not consistently expose or maintain:
- each NPC's current location and route;
- immediate task and longer-term goal;
- needs, fatigue, injury, and available time;
- personal inventory and ownership;
- knowledge, beliefs, and information gaps;
- relationships, tensions, promises, and unresolved conversations;
- current willingness, risk tolerance, and decision rationale.

Without these, autonomous actions become improvised cutaways and are prone to contradiction.

### 3.4 Off-screen actions are sometimes invented as a batch after the fact

When the player complains, the GM suddenly reports that several tasks have been completed. This can be valid only if elapsed in-world time and each character's location, capabilities, materials, and task duration support it. Otherwise it is retroactive activity, not simulation.

### 3.5 Group scenes ignore spatial continuity

The second-capsule correction is especially important. Characters cannot all be placed together just because a group conversation would be convenient. Dialogue must respect distance, walls, hatches, flooding, vehicle position, communication devices, and who can hear whom.

## 4. Required NPC simulation model

Every named companion should have a persistent record, updated after each meaningful event and whenever time advances:

| Field | Required content |
|---|---|
| Identity | Name, role, stable personality traits |
| Location | Exact room/capsule/deck/biome and local position |
| Activity | Current task, progress, required tools/materials |
| Goal | Immediate goal and longer-term personal goal |
| Needs | Hunger, thirst, fatigue, injury, fear/stress as supported by the game |
| Inventory | Personally carried items and ownership |
| Knowledge | What the NPC knows, suspects, misunderstands, or has not seen |
| Relationships | Trust, friction, promises, debts, loyalties |
| Social state | Current conversation, unresolved topic, who is present/listening |
| Autonomy policy | What the NPC may decide/spend/use without asking |
| Decision | Chosen action, reason, risk, and expected duration |

### Decision loop

When in-world time passes, each NPC should:

1. Check immediate danger and urgent needs.
2. Continue or reconsider their current task.
3. Check whether a personal or shared goal can be advanced.
4. Consider available resources, ownership, tools, location, and physical feasibility.
5. Choose to act, wait, rest, ask for help, disagree, or refuse.
6. Apply the action's actual time and resource costs.
7. Update location, inventory, condition, task progress, and knowledge.
8. Generate dialogue only when there is a plausible social trigger or personality-driven reason.

NPCs should not all act at once if they are in different rooms or lack communication. They should not know what the player saw or did unless they witnessed it, were told, or have a valid information channel.

## 5. Autonomy boundaries

- NPCs can initiate ordinary tasks and conversations without waiting for the player.
- NPCs can use their own property and resources assigned to the crew, according to their role and established permissions.
- NPCs can consume communal food/water if that is part of the established survival arrangement; record exact quantities and who consumed them.
- NPCs may travel independently only if physically capable, equipped, and able to reach the destination.
- NPCs may make mistakes, disagree, refuse, take risks, or have conflicting goals.
- Player-owned property, explicitly reserved supplies, and rare resources remain untouched unless the player grants permission or an already established rule authorizes use.
- NPCs must not decide or narrate the player character's actions.
- Autonomous action does not mean arbitrary action: every choice must follow personality, knowledge, location, capability, resources, and elapsed time.

## 6. Spontaneous dialogue requirements

Dialogue should arise from the simulation, not be added as decorative chatter.

Valid triggers include:
- a companion notices a dangerous or unusual event;
- a task succeeds, fails, or becomes blocked;
- two characters share a room and have something relevant to discuss;
- a character needs food, water, medical help, tools, or clarification;
- a prior promise, argument, joke, debt, or unresolved subject resurfaces;
- the player returns after a risky expedition;
- a character has a personal opinion about a plan or consequence;
- silence or tension itself becomes meaningful.

Use distinct voices and motives. Avoid making every NPC speak in every response. Do not force banter during urgent danger or when characters cannot hear one another. Dialogue should reveal personality, relationships, information, and decisions.

## 7. New validation checklist

Before each response:
- [ ] Did each NPC continue a plausible current task while time passed?
- [ ] Did I avoid freezing the entire crew while waiting for the player?
- [ ] Are all NPC locations and room/deck positions correct?
- [ ] Can each speaker actually see/hear the people they address?
- [ ] Does every off-screen completed task have enough elapsed time, tools, and materials?
- [ ] Does each autonomous resource use have an owner/permission and a ledger transaction?
- [ ] Are NPC actions based only on what that NPC knows?
- [ ] Does the dialogue fit personality, relationship, and current situation?
- [ ] Have I avoided both extremes: silent furniture and constant forced chatter?
- [ ] Did I preserve the player's exclusive control over the player character?
- [ ] Did any NPC choice create a consequence that must be reflected in the world state?

## 8. Proposed error codes

| Code | Meaning | Example |
|---|---|---|
| NPC-01 | Low spontaneous social agency | NPCs remain silent unless the player requests dialogue |
| NPC-02 | Reactive-only characterization | NPCs only react to the player's immediate action; they never initiate |
| NPC-03 | Autonomy contract not operationalized | GM promises independent goals but does not advance NPC plans |
| NPC-04 | Ensemble spatial continuity failure | NPCs are placed together despite being in separate capsules/decks |
| TIME-02 | Off-screen activity not continuously advanced | NPC tasks are retroactively completed without a time ledger |

## 9. Audit scope and next work

This pass establishes repeated complaints and clear design failures, but it is not a complete count of every passive NPC interval. Continue through the remaining transcript to find:
- characters who remain idle despite having needs/goals;
- tasks that are claimed complete without enough time/materials;
- autonomous travel that ignores equipment, route, danger, or location;
- NPCs who know things they could not have learned;
- NPC resource use that conflicts with ownership/permission;
- conversations repeated, forgotten, or contradicted later.

The goal is not merely “more dialogue.” It is a persistent ensemble simulation in which companions are agents with lives, choices, and consequences.
