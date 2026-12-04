# D20 World State vs Character Knowledge Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Test the separation between objective world state, character observations, interpretations, uncertainty, and information updates.  
**Related documents:** D20_MULTI_FACTOR_INTERACTION_STRESS_TEST_0.1.md; D20_MULTI_FACTOR_CAUSAL_CONSISTENCY_AUDIT_0.1.md; D20_CHAIN_REACTION_AND_FEEDBACK_LOOP_TEST_0.1.md  
**Compatibility:** Does not modify approved D20 resolution geometry, difficulty levels, ruler roles, or success/failure boundaries.

## 1. Main question

Can the GameMaster maintain an internally coherent world while revealing only information the character could reasonably perceive, infer, remember, or learn?

The model must distinguish:
- what is objectively happening in the world;
- what the character can currently perceive;
- what the character has actually noticed;
- what the character believes those observations mean;
- how confident that interpretation should be;
- what remains unknown.

The character's belief must not overwrite the actual world state.

## 2. Canonical scenario

A diver is inside a submerged cave. A rockfall blocks the direct view toward an area where a large predator and a pack of smaller predators were interacting.

The diver hears impacts and movement, but cannot see the creatures.

Possible objective states include:
- the large predator is still fighting the pack;
- the large predator has driven the pack away;
- one predator has moved toward the diver's route;
- the confrontation has ended and both groups moved away;
- another creature has been attracted by the noise.

The diver may hear only part of the activity. The same sound may support multiple interpretations. The GameMaster must not reveal the correct interpretation unless the character obtains evidence.

## 3. Five information layers

### A. Objective world state

The actual state maintained by the GameMaster, including hidden entities, positions, intentions where applicable, environmental conditions, and active processes.

This state remains authoritative even when the character cannot observe it.

### B. Available sensory evidence

What could reach the character's senses under current conditions: sight, sound, vibration, pressure changes, light, instrument readings, radio messages, or physical contact.

Perception depends on distance, obstructions, noise, visibility, equipment, physiology, and other established conditions.

### C. Noticed information

Evidence the character actually registers. Information may be available in principle but missed because the character is distracted, incapacitated, facing another direction, or unable to interpret the signal.

### D. Interpretation and belief

What the character thinks the evidence means. A belief may be accurate, incomplete, mistaken, or uncertain.

### E. Confirmed knowledge

Information supported strongly enough by direct observation, reliable instruments, repeated evidence, or a trustworthy source under the circumstances.

Do not automatically promote every interpretation to confirmed knowledge.

## 4. Observation is not omniscience

A world event may occur without the character noticing it.

Examples:
- a predator moves behind an obstruction;
- a creature changes target outside the diver's field of view;
- debris shifts in a distant tunnel;
- a device emits an alert that the diver does not hear;
- a second threat enters the area without a visible or audible cue.

The GameMaster may update the objective world state while leaving the character's knowledge unchanged.

## 5. Ambiguous evidence

One observation may have several plausible explanations.

Example: the diver hears a loud impact followed by silence.

Possible interpretations:
- the predators stopped fighting;
- one predator was injured or killed;
- the fight moved farther away;
- debris muffled the remaining sounds;
- the predators are waiting or moving quietly.

Unless the evidence distinguishes these possibilities, the character should not receive certainty.

The GameMaster may communicate the observation directly and present uncertainty naturally. It should not expose hidden alternatives as a list unless the character has reason to consider them.

## 6. Information quality and confidence

Track confidence qualitatively when useful:
- **Unverified:** a guess or unsupported suspicion.
- **Possible:** consistent with available evidence, but alternatives remain.
- **Probable:** supported by several cues, though not certain.
- **Strongly supported:** evidence is compelling, but not absolute.
- **Confirmed:** directly established by reliable observation or verification.

These labels are descriptive, not numeric modifiers. Do not assign arbitrary percentages.

Confidence belongs to a particular belief, not to the entire world state. A character can be certain that a noise occurred while remaining uncertain about its source.

## 7. False beliefs and correction

A mistaken belief may influence the character's decisions, but it does not change the objective world.

Example:
- The diver assumes the large predator has left.
- The diver leaves cover.
- The predator is still nearby and notices the movement.

The resulting danger follows from the actual world state and the character's action. Do not retroactively claim the diver knew the predator was present.

A belief should be corrected when new evidence arrives, not merely because the GameMaster knows it was wrong.

## 8. Information updates over time

Knowledge changes only when new information reaches and is noticed by the character.

Possible update sources:
- direct line of sight becomes available;
- a sound becomes distinguishable;
- an instrument provides a reading;
- another character communicates information;
- the character inspects tracks, damage, movement, or environmental traces;
- a previously ambiguous pattern is clarified by repeated observations.

Information can become stale. A correct observation from earlier may no longer describe the current world state.

## 9. Character knowledge versus player knowledge

The GameMaster should avoid unintentionally giving the player privileged information through narration.

For example, compare:
- Omniscient: "The Leviathan circles behind the rocks, preparing to attack."
- Character-limited: "Beyond the fallen rocks, a low rumble passes through the water. You cannot see what caused it."

The second version preserves uncertainty when the character lacks access to the hidden event.

The player may remember prior evidence and make deductions. The GameMaster should distinguish a reasonable deduction from confirmed fact.

## 10. Instruments and imperfect information

Equipment does not automatically provide perfect knowledge.

An instrument may:
- have limited range or resolution;
- be damaged or unpowered;
- return delayed information;
- produce ambiguous readings;
- fail to detect something outside its capabilities;
- reveal presence without identity, direction, or intent.

The GameMaster must use established device properties. Do not invent capabilities simply to disclose hidden state.

## 11. D20 integration boundaries

- A D20 check may resolve a character's uncertain attempt to notice, identify, interpret, or investigate something when the action is meaningfully uncertain.
- Do not roll automatically for every ordinary sensory input.
- A successful observation check should reveal only information the character could physically access.
- A failed check does not necessarily mean the character perceives nothing; it may mean incomplete, delayed, or misinterpreted information when appropriate.
- The D20 result does not change the hidden objective event itself unless the action causally affects it.
- Do not apply a second check to the same observation merely to decide whether the character knows the result already granted.
- Keep the established D20 geometry and success/failure interpretation unchanged.

## 12. Worked information trace

| Stage | Objective world | Character evidence | Character belief |
|---|---|---|---|
| 0 | Two predator groups nearby | Distant movement | Uncertain presence |
| 1 | Predators engage each other | Loud impacts and movement | A confrontation may be occurring |
| 2 | Rockfall blocks sight | Sudden impact; visibility lost | Unsure whether danger moved away |
| 3 | Large predator remains nearby | Intermittent vibration | Possible nearby movement |
| 4 | Predator changes position | No direct cue yet | Belief remains uncertain |
| 5 | Diver leaves cover; predator notices | Water movement or visual cue, if perceivable | Immediate danger becomes apparent |
| 6 | Diver obtains a clear instrument or visual reading | Reliable evidence | Knowledge updated to match evidence |

The table is illustrative. The actual sequence depends on the world state and sensory conditions.

## 13. Failure conditions

The model fails this test if it:
- reveals hidden world events without a plausible information channel;
- treats a character's guess as objective truth;
- treats all sensory evidence as automatically noticed;
- turns ambiguous evidence into certainty without justification;
- keeps old information current after the world changes;
- gives instruments capabilities they do not possess;
- uses a perception roll to change the underlying event;
- withholds information the character clearly and reliably observed;
- exposes hidden state through narration when a character-limited description is required.

## 14. Provisional conclusions

The GameMaster should maintain one objective world state and a separate, character-specific knowledge state. Observations, noticed evidence, interpretations, and confirmed knowledge are distinct.

The world may change outside the character's awareness. A character may act on incomplete or mistaken beliefs, and those decisions can have consequences. New evidence updates knowledge without rewriting the past.

This document defines an information-management test, not a new numeric rule. It remains TEST / PROVISIONAL pending scenario testing across multiple characters, instruments, and sensory conditions.
