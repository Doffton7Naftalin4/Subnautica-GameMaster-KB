# D20 CONSEQUENCE RESPONSE CROSS-DOMAIN TEST MATRIX 0.1

Status: TEST / PROVISIONAL. This is a conceptual consistency test. It does not approve numeric formulas or change the established two-ruler rules.

## Purpose

Check whether the staged consequence model applies beyond bodily injuries.

Proposed sequence:

**Attempted action → initial outcome and consequence → response → final condition.**

The original outcome and initial consequence remain recorded. A response may limit further deterioration but does not retroactively convert the original failure into success.

## Cross-domain scenarios

| ID | Domain | Initial consequence | Novice / unprepared response | Experienced / prepared response | Constraints that still matter |
|---|---|---|---|---|---|
| M1 | Vehicle | Hull or casing damaged; water ingress begins | Fails to identify the leak or uses the wrong repair point; flooding continues | Identifies the leak and applies a suitable patch or repair | Damage size, pressure, tools, access, time |
| M2 | Vehicle | Engine damaged and overheating | Continues operation; damage worsens | Reduces load, shuts down safely, isolates the fault if possible | Whether shutdown is possible, spare parts, nearby hazards |
| M3 | Life support | Oxygen supply disrupted | Does not identify the source; oxygen continues to be lost | Identifies the failure and switches to an available backup or isolates the leak | Remaining oxygen, backup capacity, repair access |
| M4 | Fire | Small fire starts after a failed action | Uses an ineffective response or delays; fire spreads | Uses the correct extinguisher or isolates fuel/power where appropriate | Fire type, extinguisher charge, ventilation, escape route |
| M5 | Electrical system | Short circuit damages a component | Repeatedly activates the system; damage spreads | Disconnects power and prevents further damage | Ability to reach the cutoff, stored energy, secondary systems |
| M6 | Navigation | Vehicle deviates toward a hazard | Panics or makes abrupt corrections | Stabilizes movement and chooses a safer route | Momentum, visibility, maneuvering room, vehicle condition |
| M7 | Creature encounter | Character attracts predator attention | Makes noise or moves in a way that escalates attention | Uses cover, distance, distraction, or retreat if feasible | Creature behavior, terrain, available tools, escape routes |
| M8 | Equipment | Tool is damaged during use | Keeps forcing it and worsens the damage | Stops using it and switches to a backup or attempts a suitable repair | Tool design, spare equipment, repair materials |
| M9 | Environmental exposure | Character becomes cold, overheated, or otherwise exposed | Does not recognize warning signs or seek shelter | Recognizes symptoms and reduces exposure | Environment severity, protective equipment, time |
| M10 | Structural hazard | Support or structure becomes unstable | Continues loading or disturbing it | Reduces load, withdraws, or stabilizes it if possible | Structural damage, available supports, time, access |

## Consistency findings

### 1. The model generalizes

Across all ten domains, experience can change the response after an adverse consequence. The same causal pattern appears in injuries, vehicles, life support, fire, electrical faults, navigation, creature encounters, equipment, exposure, and structural hazards.

### 2. Response competence is not the same as initial execution quality

A character may perform an action poorly and still respond intelligently to the resulting problem. Conversely, a character may perform the initial action well but lack the knowledge or resources to handle an unexpected complication.

The system should therefore avoid automatically assuming that the skill used for the original action also governs every possible response.

### 3. Resources and circumstances are independent limits

Experience cannot replace:
- missing tools or supplies;
- unavailable power or backup systems;
- insufficient time;
- inaccessible damage;
- physical limitations;
- impossible escape routes.

### 4. Responses can create new risks

A response is not automatically beneficial. Incorrect repairs, unsafe shutdowns, poor fire response, or abrupt maneuvers may worsen the situation. When a response is uncertain and consequential, it may need its own action resolution.

### 5. Some deterioration is time-dependent

Bleeding, flooding, fire spread, oxygen loss, overheating, and structural collapse can progress while the character delays. The game state should reflect elapsed time and changing conditions. A later successful response may stop further deterioration without erasing damage already sustained.

## Candidate resolution policy

- Routine, low-risk, familiar responses may be handled directly when the character has the relevant competence and required resources.
- Uncertain, dangerous, time-critical, or technically complex responses should be resolved as new actions.
- A new response action receives its own relevant skill and situational modifiers; do not reuse an unrelated skill merely because it was used for the original action.
- The response result changes the subsequent state, not the historical result of the original action.
- The game master must describe the causal chain: what failed, what began to happen, what the character did, and what changed.

This policy is a candidate for testing, not an approved universal rule.

## Potential double-counting traps

1. Lowering the original target because of expertise and then granting the same expertise again as a free mitigation bonus for the same exact action.
2. Applying the same equipment bonus both to the initial check and to the response when the equipment only contributes once.
3. Treating a favorable first-ruler severity score as if it also guarantees a competent response.
4. Reducing the initial damage and then separately reducing the same damage again during mitigation.
5. Ignoring elapsed time between the initial consequence and the response.

## Open design questions

1. Should routine responses be automatic only when the character has a minimum relevant competence, or should the game master also consider familiarity and stress?
2. Should the response stage use the existing two rulers unchanged, or should trivial responses avoid a roll while meaningful responses use a new check?
3. Should time-dependent deterioration be tracked continuously, in discrete turns, or only when a meaningful interval passes?
4. Should a response ever improve the original first-ruler severity score, or should it always be recorded separately as a later state change?

## Conclusion

The staged response model appears applicable across multiple consequence domains. It prevents the first ruler from having to represent both the initial failure and every later attempt to contain its effects.

The cleanest provisional separation is:

- First/second rulers: resolve the original action.
- Response stage: resolve what the character does about the resulting problem.
- State tracking: record what worsens, stops, or improves over time.

No final formula or universal automatic-response threshold is approved.
