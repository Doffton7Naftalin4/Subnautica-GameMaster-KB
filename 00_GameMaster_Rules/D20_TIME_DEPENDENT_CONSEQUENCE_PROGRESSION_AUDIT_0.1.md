# D20 TIME-DEPENDENT CONSEQUENCE PROGRESSION AUDIT 0.1

Status: TEST / PROVISIONAL. Conceptual and state-transition audit only. No universal damage rates, turn duration, or numeric consequence formula is approved.

## Purpose

Test how consequences that worsen over time should interact with:
- the original two-ruler action resolution;
- the character's later response;
- elapsed in-world time;
- equipment, environment, and available resources.

The audit focuses on a key distinction:

**Stopping further deterioration is not the same as reversing damage already sustained.**

## Proposed state model

For a time-dependent problem, record these separate elements:

1. **Trigger:** the original action and its resolved outcome.
2. **Initial state:** the condition immediately after the consequence appears.
3. **Progression rule:** what continues to happen if nobody intervenes.
4. **Elapsed time:** how long the problem remains active.
5. **Response:** an action or automatic routine response that attempts to contain it.
6. **Residual state:** what remains after the response.
7. **Recovery/repair:** later actions needed to restore lost health, resources, or equipment condition.

This is a conceptual state model, not a requirement to track every tiny physical fluctuation.

## Cross-domain progression examples

| Problem | What worsens while unattended | What containment can do | What containment does not automatically undo |
|---|---|---|---|
| Bleeding | Blood loss and resulting weakness | Stop or reduce further blood loss | Blood already lost or tissue damage |
| Hull breach | Water ingress and pressure on systems | Seal or isolate the breach | Water already inside; damaged components |
| Oxygen leak | Remaining oxygen supply decreases | Isolate leak or switch supply | Oxygen already consumed or lost |
| Fire | Fire spreads and damages nearby objects | Extinguish fire or isolate its source | Burned objects and heat damage |
| Engine overheating | Temperature and component stress rise | Reduce load or shut down safely | Existing component damage |
| Electrical fault | Further components may be damaged | Disconnect power or isolate circuit | Already destroyed components |
| Structural instability | Load or vibration may worsen collapse risk | Reduce load, brace, or withdraw | Structural damage already sustained |
| Predator pursuit | Distance closes or danger increases, depending on behavior | Break line of sight, evade, distract, or retreat | Damage already received or resources spent |

## Timing principles

### 1. Time advances because of actions and events

Every meaningful response consumes in-world time according to what the character actually does. The world may continue changing during that interval.

### 2. Do not invent a universal deterioration rate

Bleeding, flooding, fire, oxygen loss, and overheating progress at different rates. Their rates depend on the fictional cause and conditions. Until domain-specific values are tested, describe progression qualitatively or use explicit scenario-specific values rather than pretending a universal rate exists.

### 3. Check progression at meaningful state boundaries

A state update is needed when:
- enough time has passed for a consequence to change materially;
- the character begins or completes a response;
- the environment changes;
- equipment is activated, depleted, repaired, or lost;
- a threshold is crossed that changes available actions or danger.

Do not create needless rolls or state updates for every imperceptible instant.

### 4. A response can race against deterioration

If the problem continues while the character responds, the response may arrive too late to prevent some damage. The result depends on the elapsed time, progression rate, response effectiveness, and available resources.

### 5. A later successful response does not rewrite history

If the character seals a breach after some flooding, the breach is now contained, but the water already inside remains. If the character stops bleeding, prior blood loss remains. If a fire is extinguished, burned equipment remains damaged.

## Test cases

### T1 — Early intervention

- A leak begins.
- The character identifies it quickly.
- The response takes effect before major deterioration.
- Expected: little secondary damage; the initial breach still exists until repaired.

### T2 — Delayed intervention

- The same leak begins.
- The character spends time on another task.
- The leak continues during the delay.
- Expected: more water enters before containment; later sealing does not remove that water.

### T3 — Ineffective intervention

- The character attempts a repair but uses an unsuitable method.
- The attempt consumes time.
- Expected: the original problem continues; the attempt may add a new consequence only if there is a clear causal reason.

### T4 — Successful containment, incomplete recovery

- The character successfully isolates an oxygen leak.
- Expected: further loss from that leak stops; the oxygen already lost is not restored.

### T5 — Missing resource

- The character knows the correct repair but lacks the required tool or material.
- Expected: knowledge can guide a workaround if one is physically plausible, but cannot create the missing resource.

### T6 — Multiple simultaneous problems

- A fire damages a power system while a hull breach is also active.
- Expected: the character must prioritize; resolving one problem does not freeze the other unless the fiction supports it.

### T7 — Catastrophic threshold crossed

- A consequence progresses past a point where ordinary intervention can no longer prevent the established catastrophic result.
- Expected: later expertise cannot arbitrarily reverse the already-crossed threshold.

### T8 — Stable problem

- A damaged but isolated component causes no further deterioration while inactive.
- Expected: no fictional damage tick should be added merely because time passed if the problem is not actively worsening.

## Interaction with the two rulers

- The original attempted action is resolved once by the two rulers.
- A later response is a new action if it is uncertain and consequential; it receives its own relevant check.
- Routine, low-risk responses may be automatic only if a future rule explicitly permits it and the character has the necessary competence, time, and resources.
- The response changes the ongoing state. It does not retroactively change the original roll or its category.
- The first ruler's initial consequence score should not be silently recalculated every time the condition changes. Later changes belong to the progression/response record unless a future rule explicitly defines otherwise.

## Avoiding double-counting

- Do not penalize the character once for the initial consequence and again for the exact same deterioration interval.
- Do not apply a skill bonus both to the original action and again to a response that is not a separate action.
- Do not count the same lost resource both as a progression cost and as a separate consequence.
- Do not erase accumulated damage when containment succeeds.
- Do not advance time twice for one action.

## Candidate bookkeeping record

For each active consequence, a future implementation could store:

- consequence ID;
- source action;
- initial category and severity;
- current condition;
- whether it is actively progressing;
- progression conditions or scenario-specific rate;
- elapsed time since onset or last meaningful update;
- containment status;
- remaining damage or recovery requirement.

This is a candidate data structure, not an approved code schema.

## Findings

The staged model remains coherent when consequences evolve over time, provided that:
- initial consequence, ongoing deterioration, response, and recovery are recorded separately;
- elapsed time is accounted for once;
- progression is causal and domain-specific;
- successful containment stops or reduces future deterioration but does not erase accumulated damage;
- later responses do not rewrite the original outcome.

## Unresolved design decisions

1. Whether progression should be continuous, turn-based, or updated only at meaningful events.
2. Whether the game should use fixed scenario-specific rates or qualitative thresholds for each hazard.
3. Which routine responses are automatic and which require a separate check.
4. Whether a first-ruler score should remain immutable as the initial consequence record, with later changes stored separately. This audit recommends testing that separation but does not approve it as final.

## Conclusion

Time-dependent consequences can be modeled as evolving world state rather than repeatedly rerolling the original failure. The original two-ruler result remains historical; progression and response determine the character's current condition.

No numeric rate, universal time unit, automatic-response threshold, or final implementation schema is approved by this audit.
