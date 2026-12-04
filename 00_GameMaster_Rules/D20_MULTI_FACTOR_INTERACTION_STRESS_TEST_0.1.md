# D20 Multi-Factor Interaction Stress Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Test a single continuous scenario containing concurrent threats, accumulated consequences, causal interactions, beneficial emergent effects, target switching, and limited response capacity.  
**Compatibility:** This document does not modify the approved D20 resolution geometry, difficulty ladder, or first-/second-ruler responsibilities. It proposes no new universal numerical thresholds.

## 1. Core question

Can the GameMaster track several active factors at once without:
- silently deleting a threat when another threat changes;
- counting the same damage more than once;
- assuming that all negative factors must combine into a worse result;
- turning a beneficial side effect into a complete cancellation of the original dangers;
- resolving every interaction with a separate D20 roll?

The system should model causal relationships, not merely add labels or numerical penalties.

## 2. Stress-test scenario

A diver explores a submerged cave. A large predator (Leviathan-class) detects the diver. A pack of smaller predators also detects the diver and begins pursuing. During the escape, the diver is injured, equipment is damaged, and the route toward the exit becomes harder to use.

The exact species behaviour, distances, injury severity, equipment state, and environmental conditions must be established by the game world. This test does not prescribe universal values for them.

### Active factors at the start

| Factor | Type | Initial state |
|---|---|---|
| Large predator has detected diver | External threat | Active; attention may change |
| Pack of smaller predators has detected diver | External threat | Active; may pursue, scatter, or engage another creature |
| Diver is escaping through cave | Ongoing action | Consumes time and attention |
| Injury | Character condition | Persists until treated; may or may not worsen |
| Equipment damage | Equipment condition | Persists; affects only functions causally linked to the damage |
| Cave / route constraints | Environmental condition | Remain until the world state changes |

## 3. Interaction classes to test

### A. Independent parallel factors

Several factors progress at the same time without directly changing one another. Stopping one does not stop the others.

Example: the diver treats an injury while the predator remains nearby. The predator's threat does not pause because the diver is busy.

### B. Amplifying interaction

One factor increases the severity, speed, or likelihood of another consequence through a clear causal link.

Example: damaged propulsion makes escape slower, increasing exposure to a pursuing predator. The damage does not automatically injure the diver unless a separate physical event causes injury.

### C. Mitigating interaction

One factor reduces another factor's effect without necessarily removing its source.

Example: a cave obstruction blocks the predator's direct approach, but does not make the predator disappear or guarantee that it cannot find another route.

### D. Beneficial emergent interaction

Two or more negative factors create an unintended benefit.

Example: the large predator turns its attention toward the smaller predators. Their confrontation gives the diver an opportunity to escape.

The original factors remain part of the world state. The benefit is a new opportunity, not a retroactive cancellation of detection, pursuit, injury, or equipment damage.

### E. Competitive threat interaction / target switching

Threats may compete, attack one another, flee, or redirect attention. Their behaviour must be consistent with established creature behaviour, circumstances, and observable cues.

Possible outcomes include:
- the large predator attacks the smaller predators;
- the smaller predators scatter;
- one or more creatures continue pursuing the diver;
- the confrontation attracts further danger;
- the diver gains a temporary escape window.

Do not assume that the strongest creature always wins, that all smaller creatures flee, or that the diver becomes safe.

### F. Cascading interaction

A change in one factor creates a chain of further consequences.

Example: a predator collision damages cave structures; falling debris blocks one route but creates cover from another direction. Record each distinct consequence and its causal parent. Do not count one impact twice under different labels.

## 4. Continuous scenario phases

1. **Detection:** Both predator groups detect the diver. Detection is not itself an attack and must not be narrated as one.
2. **Escape attempt:** The diver acts. Resolve the declared action using the existing D20 rules where a check is warranted. Other active world processes continue during the elapsed time.
3. **Injury and equipment damage:** If caused by a specific event, record each separately. Do not infer damage solely from a poor quality grade without a physical cause.
4. **Predator interaction:** The creatures may redirect attention or engage each other. This is a world-state event, not automatically a bonus to the diver's roll.
5. **Temporary opportunity:** If the confrontation creates a real opening, the diver may exploit it. The opening has conditions and may expire; it is not guaranteed safety.
6. **Response under pressure:** The diver may treat the injury, repair equipment, hide, or continue moving. These compete for time, tools, oxygen, and attention.
7. **Resolution:** Determine the resulting state from all still-active factors, accumulated damage, successful interventions, and remaining opportunities.

## 5. State tracking model

For each factor, record:

- **Identity:** what the factor is.
- **Source:** what caused it.
- **Status:** active, contained, stopped, resolved, or uncertain.
- **Current effect:** what it is doing now.
- **Accumulated consequence:** what has already happened and remains relevant.
- **Dependencies:** which other factors it affects or is affected by.
- **Intervention:** what could stop, reduce, or redirect it.
- **Evidence:** what the character or GameMaster can reasonably know.

Do not collapse all factors into one generic danger score. A compact summary may be displayed, but the underlying causes must remain distinct.

## 6. Stopping, containment, and residual effects

Stopping a source prevents further effects attributable to that source when the causal mechanism has actually been interrupted. It does not erase:
- damage already sustained;
- effects already accumulated;
- secondary processes that have become independent;
- other active threats;
- environmental conditions that were not changed.

Containment is not always resolution. A predator temporarily distracted by another creature is still present. A wound whose bleeding is controlled may still require treatment. A damaged tool remains damaged after the immediate danger passes.

## 7. Time, attention, and response capacity

The diver cannot perform unlimited simultaneous deliberate actions. Actions consume plausible in-world time. During that time:
- independent threats continue according to their own state;
- time-dependent conditions may progress;
- opportunities may open or close;
- the character's ability to respond may change.

Do not advance the same elapsed time twice when several parallel processes are updated. Do not invent a universal rate for bleeding, poison, flooding, oxygen loss, creature pursuit, or equipment failure. Advance only to meaningful state changes supported by the scenario.

## 8. D20 integration boundaries

- Use the existing D20 procedure for uncertain character actions when a check is appropriate.
- Do not roll separately for every active factor or every causal link.
- Creature decisions and environmental events may be handled by established world rules, scenario logic, or a separately justified event procedure.
- A successful escape action can succeed while an independent injury or equipment failure remains.
- A failed action does not automatically mean death.
- A beneficial interaction does not automatically convert an unsuccessful action into success.
- The first ruler's quality/severity assessment must not invent a physical cause or erase a consequence that has already occurred.
- Do not alter the established difficulty ladder, ruler geometry, or success/failure boundaries in this test.

## 9. Test cases and expected behaviour

| Test | Situation | Expected system behaviour |
|---|---|---|
| 1 | Diver stops bleeding while predators remain active | Bleeding source is contained; predator threats continue |
| 2 | Predators fight each other while diver is injured | Temporary opportunity may arise; injury remains |
| 3 | Damaged propulsion slows escape | Exposure may increase if the causal link is present |
| 4 | Predator collision blocks one route but shields another | Record both adverse and beneficial effects |
| 5 | One predator retreats, the other continues pursuit | Only the retreating threat changes status |
| 6 | Diver hides while equipment damage remains | Concealment may reduce detection risk; equipment remains damaged |
| 7 | Diver spends time treating injury during a temporary opening | Treatment consumes time; opening may expire; other factors progress |
| 8 | A source is stopped after damage has accumulated | Further source-driven harm stops; accumulated damage remains |
| 9 | Multiple factors converge on one injury | Record one injury with multiple causes, not duplicate injuries |
| 10 | A positive opportunity emerges from several negative factors | Preserve both the original harms and the new opportunity |

## 10. Failure conditions for the model

The model fails this test if it:
- removes all threats when one threat is interrupted;
- pauses the world while the character performs an action;
- treats every negative interaction as additive harm;
- assumes beneficial interactions erase their causes;
- gives the character guaranteed safety merely because predators fight;
- double-counts the same damage;
- creates an injury, failure, or creature behaviour without a plausible cause;
- requires a separate D20 roll for every background process;
- uses a universal timer or rate unsupported by the world state.

## 11. Provisional conclusions

The scenario supports a causal interaction model with concurrent factor tracking. Factors can be independent, amplifying, mitigating, competitive, cascading, or capable of producing a beneficial emergent opportunity.

A positive result may emerge from negative conditions without making those conditions positive. Stopping one source does not automatically stop other sources or reverse accumulated consequences. Threat competition can create an opportunity, but never guarantees escape.

These are test conclusions, not a final numeric formula. Further scenario testing is required before promoting any proposal to an approved core rule.
