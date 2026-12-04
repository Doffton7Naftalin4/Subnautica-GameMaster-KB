# D20 Success with Secondary Hazard — Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Test successful primary actions that create a separate, causally connected complication.  
**Rule status:** No new rule or formula is approved by this document. Existing D20 mechanics remain unchanged.

## 1. Core question

Can a character succeed at the declared action while poor execution, operating conditions, or a separate hazard creates damage?

**Working answer:** Yes. The primary outcome and the secondary complication must be recorded separately. A successful escape remains successful even if the manoeuvre damages the vehicle or injures the crew.

Example: a submarine pilot successfully evades a Leviathan, but accelerates or turns so aggressively that a torpedo cannot safely clear the launch tube. The torpedo detonates inside the torpedo compartment. The escape is still a success; the detonation is a secondary event with its own causal chain.

## 2. Required separation

Record these fields independently:

1. **Declared action and primary objective** — what the character attempted.
2. **Primary resolution** — the existing second-line result; this is not rewritten.
3. **Execution quality** — the existing first-line interpretation on success.
4. **Causal hazard conditions** — speed, angle, damaged equipment, obstruction, pressure, poor visibility, enemy interference, or other relevant conditions.
5. **Secondary event** — whether a complication actually occurs and what it affects.
6. **World-state consequences** — compartment damage, fire, flooding, injury, equipment loss, and so on.
7. **Follow-up actions** — containment, evacuation, repair, medical treatment; each is resolved as its own action when uncertain.

Low quality is not itself damage. It may make a known hazard more likely to manifest or make a risky operating condition consequential, but a concrete consequence still needs a causal mechanism.

## 3. Competing models

### Model A — Quality directly creates damage

A low quality score automatically produces a damage result.

**Assessment:** Reject as a default. It conflates poor workmanship with physical damage. It can punish harmless imperfect actions and invent damage where no mechanism exists.

### Model B — Quality exposes a consequence only when a causal hazard exists

Poor quality can increase the chance or severity of a complication when the action is performed under a relevant hazardous condition. Without such a condition, poor quality may simply mean wasted time, extra resource use, noise, or an imperfect result — or have no additional consequence.

**Assessment:** Strong candidate. Preserves causal reasoning and allows the same quality score to have different consequences in different situations. Exact thresholds and modifiers remain untested.

### Model C — Separate secondary-event check

After the primary action succeeds, the engine may perform a distinct event check if a defined hazard trigger exists.

**Assessment:** Viable for genuinely independent uncertainty, such as a torpedo's fuse malfunction or an unpredictable external impact. Risk: excessive extra rolls and double-counting. It must not be rolled after every successful action.

### Model D — Dedicated extra line for secondary consequences

A further line independently resolves whether a complication occurs and/or its severity.

**Assessment:** Not justified yet. It adds complexity and may duplicate Model B or C. Do not add a line merely because the event is recorded separately.

## 4. Scenario matrix

| # | Situation | Primary result | Secondary consequence | Test conclusion |
|---|---|---|---|---|
| 1 | Pilot evades Leviathan at safe speed and with good control | Success | None | Clean success |
| 2 | Pilot evades Leviathan but performs a rough, non-hazardous manoeuvre | Success | No damage required | Low quality alone is insufficient |
| 3 | Pilot evades Leviathan at excessive speed; torpedo is launched before the vessel stabilizes | Success | Torpedo detonates in launch compartment | Escape remains successful; compartment damage is separate |
| 4 | Same launch, but the launch system has a safety interlock that prevents firing | Success | Launch is blocked; perhaps time is lost | Existing safeguards can prevent the hazard |
| 5 | Torpedo detonates inside the compartment | Success | Blast damage, possible crew injury, fire or flooding depending on layout | Do not assume every possible consequence; apply only physically supported effects |
| 6 | Torpedo detonates, but compartment bulkhead contains the blast | Success | Localized damage | Containment limits spread; it does not erase the initial event |
| 7 | Pilot executes a good manoeuvre, but a pre-existing damaged launch tube causes detonation | Success | Equipment-caused complication | Poor execution is not required for a secondary event |
| 8 | Pilot makes a poor manoeuvre, but no torpedo is loaded and no other hazard is present | Success | No torpedo-related damage | No invented consequence |
| 9 | Launch compartment is damaged and begins flooding through a ruptured hull connection | Success | Ongoing flooding | Progression only while the causal leak remains active |
| 10 | Crew closes the isolation hatch successfully | Success for escape remains; separate containment action succeeds | Flooding stops spreading | Containment stops further spread, not existing water or damage |
| 11 | Crew repairs the damaged tube after containment | Separate repair action | Equipment restored if repair succeeds | Repair is not folded into the original escape roll |
| 12 | Crew fails to contain the flooding while escape was successful | Escape remains successful | Flooding continues or worsens if the leak mechanism supports it | Do not rewrite the escape as a failure |

## 5. Torpedo-compartment example: event chain

A coherent resolution could be recorded as follows:

- **Primary objective:** evade the Leviathan.
- **Primary result:** success; the submarine escapes immediate contact.
- **Execution quality:** poor or rough, according to the first line.
- **Hazard context:** excessive speed / unstable attitude / launch attempted outside safe operating conditions.
- **Secondary event:** torpedo fails to clear the launch tube and detonates in the compartment.
- **Immediate consequences:** damage to the tube and nearby systems; crew injury, fire, or flooding only where the vessel layout and blast path support them.
- **Ongoing state:** a fire or leak progresses only if it has a continuing source and is not contained.
- **Response:** isolate the compartment, extinguish fire, treat injuries, or repair the tube as distinct actions.

The exact physical mechanism must be selected consistently with the fictional vehicle's design. If the torpedo cannot physically be launched at that speed, the system may instead block the launch or cause a jam; an internal detonation requires a plausible fuse/impact/failure mechanism. Do not treat every failed launch as an automatic explosion.

## 6. Double-counting controls

- Do not subtract the same speed penalty twice: once from the primary roll and again as a hidden secondary penalty.
- Do not convert a successful escape into a failed escape because the torpedo compartment was damaged.
- Do not apply a generic damage amount solely because the quality score is low.
- Do not count the same blast as multiple independent damage events unless it has distinct effects on distinct systems.
- Do not apply ongoing progression after the cause has been contained.
- Do not erase existing damage when containment succeeds.
- Do not add a second roll if the secondary event is already determined by the primary resolution and a clearly specified causal rule.
- Conversely, do not force the primary roll to decide an independent equipment malfunction if the system has a separate uncertainty mechanism.

## 7. Provisional design recommendation

Keep the existing two-line resolution unchanged.

Use **Model B as the default conceptual approach**: execution quality can expose or worsen a complication only where a relevant causal hazard exists. Use **Model C selectively** when the secondary event is genuinely independent and uncertain. Do not add a permanent extra line yet.

The record should distinguish:
- primary success/failure;
- execution quality;
- secondary event occurrence;
- actual damage and current world state.

This lets a character win the immediate objective and still face serious consequences without logical contradiction.

## 8. Open questions for later testing

1. Should a hazard trigger be deterministic from operating limits, or should it sometimes call for a separate event check?
2. How should the system distinguish a launch prohibition, a jam, a misfire, and an in-compartment detonation?
3. Should quality affect the probability of a secondary event, its severity, or both — and under what domain-specific conditions?
4. How should vehicle design, safety interlocks, maintenance state, and crew procedures alter the causal chain?
5. Can the same framework handle non-vehicle examples (a successful climb that damages a handhold, a successful repair that creates a new leak, or a successful shot that reveals the character's position)?

**Conclusion:** A successful primary action can coexist with a serious secondary complication. The two outcomes are not contradictory and must not be collapsed into one success/failure label. Causality, not low quality by itself, determines whether the complication occurs.
