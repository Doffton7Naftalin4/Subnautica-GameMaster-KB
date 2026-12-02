# Claude NPC Autonomy and Continuity Audit — Pass 2

**Status:** second focused pass completed; not an exhaustive audit of every transcript line.  
**Primary source:** `ALL_CONVERSATIONS.txt`, with source-section line numbers.  
**Chronology:** the seven PDFs form one continuing conversation in this order: Claude.pdf → Claude 1.pdf → Claude 2.pdf → Claude 3.pdf → Claude 4.pdf → Claude 5.pdf → Claude 6.pdf. Repeated overlap is not counted as a second event.

## 1. Executive finding

The evidence is mixed. Claude does sometimes portray companions as agents with motives, independent movement, work routines, preferences, disagreements, and initiative. The strongest examples are Kesha independently following the player in his vehicle, the crew continuing separate tasks during an hour-long wait, Mark independently using a shared resource after the user establishes the shared-resource rule, and the crew contacting the player while he is away.

However, this does not yet amount to a reliable persistent NPC simulation. Autonomy appears intermittently, often after the user has explicitly asked for it or supplied the trigger. NPC state is still vulnerable to spatial relocation errors, vague off-screen accounting, and sudden convenient arrivals. The recurring “furniture” complaint is therefore not simply a lack of dialogue: the underlying issue is that independent behavior is not consistently simulated and reconciled with time, location, resources, and goals.

## 2. Evidence: positive autonomy examples

### N2-01 — Kesha initiates an unsanctioned excursion for his own motive
**Source:** Claude 5/6 overlap, source-section lines 4997–5005 (count once).

While the player is gathering resources away from the base, Kesha appears in the vehicle and approaches the player. The narration establishes that he wants one of the player's gathered items; Mark calls after him to return, but Kesha ignores the instruction. The trip consumes approximately 15 seconds and 1.2 units of vehicle charge.

**Assessment:** This is a genuine positive example: Kesha has a motive, independently changes location, ignores another NPC's instruction, and incurs a measurable resource cost. It is not just a reaction line. However, the transcript does not show a complete persistent decision record explaining when he departed, what route he took, or how the trip fits his previous activity.

**Tags:** NPC-05 positive independent initiative; TIME-02; LED-01 (partial accounting).

### N2-02 — Kesha's cooperation is conditional, not automatic
**Source:** Claude 5/6 overlap, source-section lines 5020–5049.

When invited to search for lithium, Kesha does not simply obey. The narration says he makes his own decision, agrees conditionally, and expects a reward. His vehicle's remaining charge and the player's oxygen are kept separate.

**Assessment:** Good characterization and a meaningful boundary: an NPC can bargain and choose whether to cooperate. The follow-up question asking the player to hand over a pouch is a little too transactional, but the decision itself supports the desired model.

**Tags:** NPC-05; NPC-06 (conditional cooperation).

### N2-03 — Crew continues independent work during a real time skip
**Source:** Claude 6.pdf, source-section lines 13576–13595.

The user says to wait a little. Claude explicitly advances approximately one hour. During that hour:
- Mark inspects the solar panel, prepares a frame, and works on the design;
- Oleg finishes soup and hangs remaining algae to dry;
- Vera finishes her journal and checks the lower capsule's seams;
- Kesha sleeps in the vehicle;
- the crab carries a small piece under a chair.

The narration also accounts for the base's energy rising from about 1.5 to about 51.5, with Mark's soldering tool consuming power.

**Assessment:** This is the strongest example of the requested simulation loop: different characters have different activities, not everyone is made to perform the same task, and the world advances while the player waits. It also shows why the time ledger must be shared by NPC actions and powered equipment.

**Tags:** NPC-05; TIME-02 (handled comparatively well); STA-01 (energy accounting).

### N2-04 — Mark acts on his own after the shared-resource rule is clarified
**Source:** Claude 6.pdf, source-section lines 13614–13633.

The user explicitly establishes that base materials are common and Mark and the others may take from shared storage. Claude then corrects its earlier refusal and narrates Mark independently taking the one stored pouch to make the solar-panel air chamber, while leaving the three pouches on the player's belt untouched.

**Assessment:** Positive autonomy with a useful ownership distinction. Mark uses a shared resource for his own project, but does not take items physically held by the player. The important qualification is that this behavior becomes valid only after the user establishes the resource-ownership rule; it should not be generalized to private or reserved items.

**Tags:** NPC-05; INV-01 (ownership/location ledger); NPC-07 (resource permissions).

### N2-05 — NPCs contact the player while he is away
**Source:** Claude.pdf / later transcript continuation, source-section lines 15531–15534.

While the player is exploring a cave, the PDA receives a call. Vera checks whether he is alive, Mark is preoccupied with copper, and Oleg interrupts with concern about the creature in the cave.

**Assessment:** A useful example of companions initiating contact without the player first asking for dialogue. The exchange reflects each character's immediate concern and ongoing activity. It is brief, but materially better than companions remaining silent until prompted.

**Tags:** NPC-05; NPC-08 (situational dialogue).

## 3. Evidence: continuing failures and limits

### N2-06 — A one-hour simulation is useful, but it is still a single GM-authored batch
**Source:** Claude 6.pdf, source-section lines 13576–13626.

The hour-long passage is a positive example, but all off-screen outcomes are narrated together after the player asks to wait. There is no visible sequence of intermediate decisions, interruptions, changing priorities, or checks for whether each character had the required tools and access at each moment.

**Assessment:** This is acceptable as a compressed simulation summary if the internal state is genuinely advanced in order. It is not evidence that the NPC loop is running continuously. A local model should calculate the interval in chronological slices or scheduled task events, then summarize the results.

**Tags:** TIME-02; NPC-03.

### N2-07 — NPC autonomy can still break spatial continuity
**Source:** Claude 6.pdf, source-section lines 17790–17826.

After the rescue party reaches the floating platform, Claude places Kesha, Vera, Oleg, and Mark at the surface. The next correction admits that only the player, Lina, Grisha, and Kesha are at the platform; Vera, Oleg, and Mark are actually waiting below in capsule 12. The corrected list of who is where is then supplied.

**Assessment:** This repeats the earlier ensemble-position problem in a later scene. NPCs being active does not permit the narrator to move them to a convenient scene. A rescue, radio message, or anticipated arrival must not silently teleport companions.

**Tags:** NPC-04; POS-01; CAN-01.

### N2-08 — Autonomy is not consistently demonstrated for every companion
**Source:** Claude 6.pdf, source-section lines 13579–13588 and 13808–13853; compare with the earlier explicit promises in Claude 3.pdf, source-section lines 3101–3103.

The hour-long passage gives Mark, Oleg, Vera, Kesha, and the crab distinct activities. In later routine summaries, Mark continues the panel work, Oleg handles food, Vera writes, and Kesha sleeps or watches. This is a useful role pattern, but many later updates repeat the same status phrases rather than showing goal progress, changed needs, new decisions, or consequences.

**Assessment:** The characters have differentiated roles, but repeated activity labels can become another form of “furniture” if their goals do not evolve. A routine should be a default, not a permanent loop. Each NPC needs a task completion condition and a reason to choose the next task.

**Tags:** NPC-01; NPC-03.

### N2-09 — NPCs sometimes appear only as decorative reactions
**Source:** Claude 5/6 overlap, source-section lines 13493–13520.

During the return to base, Kesha escorts the player, Oleg makes a remark, Vera reacts to the panel, and Mark comes down to inspect it. These are plausible reactions, but the scene does not by itself establish independent decisions or longer-term plans.

**Assessment:** Dialogue and facial reactions are not equivalent to autonomy. Count this as social presence, not proof of an autonomous agent.

**Tags:** NPC-01; NPC-02.

## 4. Character-by-character assessment

| Character | Evidence of agency | Main limitation |
|---|---|---|
| Kesha | Strongest independent initiative: leaves base, follows the player, has personal motives, bargains, ignores instructions, and sleeps/observes on his own schedule | Needs a persistent trip plan, route, task and resource ledger |
| Mark | Strong project ownership; works on engineering tasks; independently uses shared materials after permission rules are defined | Often remains at the workbench in repeated summaries; task progress and next goals need explicit state |
| Vera | Initiates concern over radio, maintains journal, checks the base and treats injuries | Often appears as a reactive medical/journal role; needs independent priorities beyond the player's current injury |
| Oleg | Continues cooking, food processing and storage work; has opinions and social reactions | Often reduced to kitchen commentary; should have independent food/resource plans and changing needs |
| Crab | Small independent behaviors such as moving objects and carrying scraps | Motives, capabilities, location and effects are weakly tracked; avoid attributing human-like plans without evidence |

## 5. Updated requirements for the local game master

1. **Persistent agent state:** every NPC must have a stable location, current activity, goal, next step, needs, inventory, knowledge, relationships, permissions, and current decision.
2. **Task lifecycle:** every task needs a start condition, required resources/tools, location, expected duration, progress, interruption conditions, and completion result.
3. **Time advancement:** off-screen actions must be processed during elapsed game time. Do not invent completed work after the fact. For long waits, process scheduled actions and important decision points, then summarize.
4. **Independent choice:** an NPC may continue, stop, refuse, bargain, change priorities, rest, socialize, or initiate a trip based on personality, needs, knowledge, risk, and resources.
5. **No teleporting:** every NPC movement needs a route, travel time, vehicle/oxygen requirements, and a recorded destination. A character can only appear in a scene if the location ledger says they are there.
6. **Resource permissions:** distinguish player-held items, NPC personal items, shared storage, reserved materials, and mission-critical supplies. Autonomous use is allowed only within the established permission policy.
7. **Consequences:** NPC actions consume time, energy, materials, food, and equipment durability where applicable. Record the owner and source of every consumed item or charge.
8. **Dialogue triggers:** dialogue can arise from concern, disagreement, boredom, discovery, task coordination, relationship history, or a new event. Do not force everyone to speak every turn, and do not count decorative reactions as autonomy.
9. **Evolving routines:** repeated tasks must progress, finish, fail, or change. Do not endlessly repeat “writes in journal”, “cooks”, or “works at bench” without a state transition.
10. **Player agency boundary:** NPCs can act independently, but must never decide the player's movement, inventory transfers, crafting, or consequential actions.

## 6. Revised conclusion

The transcript does contain genuine autonomy, especially in Kesha's independent excursion and the one-hour crew simulation. It would be inaccurate to say that every companion is always passive. The more precise diagnosis is **intermittent autonomy without a dependable persistent simulation layer**. The local model should preserve the good examples while making their mechanics continuous, auditable, and spatially consistent.

This pass is not a full word-by-word audit of all seven PDFs. It is a targeted follow-up to the recurring complaint that companions behave like furniture.
