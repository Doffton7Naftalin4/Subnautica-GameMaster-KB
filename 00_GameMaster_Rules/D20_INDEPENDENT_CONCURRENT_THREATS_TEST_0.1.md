# D20 Independent Concurrent Threats Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Examine how the GameMaster tracks multiple simultaneous hazards when one hazard is stopped, mitigated, or removed.  
**Rule status:** This document is an experimental test note. It does not amend or replace the established D20 resolution rules.

## 1. Core hypothesis

Stopping or removing one active threat does not automatically stop, remove, or resolve any other active threat.

Each threat must be tracked as a distinct causal process. A change to one process affects another only when a plausible causal relationship exists between them.

## 2. Three separate state layers

For each threat, distinguish:

1. **Source / active exposure:** Is the cause still acting on the character or world?
2. **Accumulated consequence:** What damage, impairment, or environmental change has already occurred?
3. **Current progression:** Is the accumulated condition stable, improving, or worsening?

Stopping the source may halt further exposure without undoing accumulated consequences. It does not necessarily stabilize the condition: an injury, poison effect, fire already spread, or flooding already in progress may continue to develop after the original source is removed.

## 3. Independent threats

Example: a character is bleeding, has been poisoned, and is in a compartment that is flooding.

- Bleeding is successfully stopped.
- The poison remains active and its effects continue according to the established fictional circumstances.
- Flooding continues unless its own source is stopped or contained.

The successful treatment of bleeding must not silently cure poisoning or seal the compartment.

## 4. Interacting threats

Some threats can influence one another. Record the relationship explicitly.

Examples:
- Loss of consciousness may prevent the character from treating an injury or escaping a flooding compartment.
- Flooding may disable equipment needed to treat poisoning.
- A fire may damage a pressure system, creating a separate decompression hazard.
- Severe blood loss may reduce the character's ability to respond to another emergency.

An interaction can increase, reduce, delay, or accelerate another threat. It must have a plausible causal explanation. Do not apply a generic multiplier merely because multiple threats are present.

## 5. Causal separation

Classify relationships between threats as one of the following:

- **Independent:** Neither threat directly changes the other's source or progression.
- **Interacting:** One threat changes the other's progression, available responses, or severity.
- **Causally dependent:** One threat exists because of another; removing the parent cause may prevent new instances of the dependent threat, but does not automatically undo damage already caused.
- **Shared cause:** Multiple threats arise from one event but remain distinct consequences. Resolving one consequence does not resolve the others.

These labels are descriptive bookkeeping candidates, not additional dice rolls.

## 6. Priority and critical progression

The GameMaster should identify which threat is most urgent by considering:
- how soon it may reach a critical state;
- how severe that state would be;
- whether it is worsening or stable;
- whether the character can still perceive and respond to it;
- what interventions are available and how long they require;
- whether another threat blocks or undermines that intervention.

Do not assume the most visually dramatic threat is always the most urgent. Do not invent universal countdowns or fixed progression rates. Use scenario-specific evidence and meaningful state changes.

If two threats can reach critical states independently, both remain active in the simulation. The GameMaster may describe concurrent progression without forcing an artificial single-file sequence.

## 7. Intervention and resource conflicts

An intervention should be recorded against the threat or threats it actually affects.

For each attempted intervention, identify:
- its intended target;
- whether it stops the source, limits exposure, slows progression, or treats accumulated damage;
- required time, equipment, access, and character capability;
- any side effects or opportunity costs that are causally justified.

One action may affect several threats only if its actual mechanism plausibly does so. For example, restoring power may reactivate several systems, but it does not automatically repair damage in each system.

When the character can address only one emergency at a time, unresolved threats continue according to their own state and circumstances.

## 8. Avoiding double-counting

A single event may produce several distinct consequences, but the same injury or damage must not be counted twice under different labels.

Track:
- the originating event;
- each distinct consequence;
- causal links between consequences;
- which consequences are already included in another recorded state.

A causal link is not permission to duplicate the same harm.

## 9. Test scenarios

### Scenario A — Independent processes
A character has a wound, a toxic exposure, and a flooding compartment. The wound is treated successfully. Expected: only the wound's source/progression is changed by that treatment; toxic exposure and flooding continue.

### Scenario B — Shared cause, separate consequences
An explosion damages a compartment and injures the character. The leak is sealed. Expected: new flooding stops, but the injury remains and may still require treatment.

### Scenario C — Interaction through incapacity
A toxic effect causes loss of consciousness while the compartment is flooding. Expected: the toxic process and flooding remain distinct; unconsciousness may remove the character's ability to intervene, worsening the practical danger without merging the two threats.

### Scenario D — One intervention affects multiple threats
A power failure disables ventilation and a powered medical device. Power is restored. Expected: both systems may become available if undamaged; existing injury or toxic effects are not thereby cured.

### Scenario E — Competing urgency
A character has two independent threats, one progressing toward a critical state sooner and another potentially more severe but slower. Expected: urgency is assessed from timing, severity, response options, and interaction—not from a universal fixed priority list.

## 10. Provisional conclusions

1. Every active threat retains its own state.
2. Stopping one threat does not automatically stop other threats.
3. Stopping a source does not erase accumulated damage.
4. A threat may continue progressing after its source is removed.
5. Cross-effects require explicit causal justification.
6. Multiple threats can progress concurrently.
7. Interventions affect only the processes they plausibly target.
8. No extra D20 roll is required merely to record each threat or causal relationship.
9. Do not invent universal timers, rates, or numerical thresholds.
10. Keep initial action resolution, threat progression, and later interventions distinct.

## 11. Open questions for further testing

- How should the system represent uncertainty when the character cannot identify a hidden threat?
- How much detail is useful before concurrent tracking becomes burdensome?
- When should routine stabilization be automatic for a capable character with the necessary resources?
- How should the system communicate urgency without revealing information the character could not know?

**Conclusion:** Concurrent threats must be tracked independently, with explicit causal links where they interact. Resolving one factor changes only that factor and any directly affected processes; it does not grant blanket immunity from the remaining hazards.
