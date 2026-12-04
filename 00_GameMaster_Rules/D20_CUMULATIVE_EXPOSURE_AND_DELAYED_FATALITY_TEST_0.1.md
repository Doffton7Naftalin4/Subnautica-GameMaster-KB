# D20 Cumulative Exposure and Delayed Fatality — Test 0.1

**Status:** TEST / PROVISIONAL  
**Related tests:** D20_CAUSAL_SEPARATION_CROSS_DOMAIN_TEST_0.1.md and D20_MULTI_CAUSE_FAILURE_ATTRIBUTION_TEST_0.1.md  
**Purpose:** Test repeated successful actions that accumulate a harmful condition and produce delayed consequences, including death.  
**Rule status:** No approved D20 rule or formula is changed by this test.

## 1. Core principle

Several actions can each succeed while their combined effects cause a catastrophic outcome.

A character can successfully find and inject two syringes. If both contain an opioid, the injections can produce cumulative respiratory depression. The character may die from respiratory failure even though both declared injection actions were completed successfully.

**Success at performing an action does not mean the resulting condition is beneficial, safe, or survivable.**

This is not necessarily a secondary event that happens independently after the action. The harmful state can be a direct physiological consequence of what the character successfully did.

## 2. Worked example: repeated unknown injections

1. The character finds a syringe. Finding it succeeds.
2. The character injects its contents. The injection action succeeds.
3. The substance is an opioid; the character may or may not know this.
4. The character finds a second syringe and injects it. That action also succeeds.
5. The combined exposure causes increasing central nervous system and respiratory depression.
6. Breathing becomes dangerously suppressed. Without timely effective intervention, the character dies from respiratory failure.

Correct interpretation:
- Finding syringe one: success.
- First injection: success.
- Finding syringe two: success.
- Second injection: success.
- Resulting physiological state: severe poisoning/overdose.
- Final character state: may be incapacitated and die.

Do not rewrite either injection as a failed action merely because the character dies afterward.

## 3. Distinguish action success from beneficial outcome

The action "inject the contents of this syringe" is different from:
- "take a safe medication";
- "treat the character's condition";
- "avoid poisoning";
- "survive the injection."

If the character's declared objective is simply to inject the contents, successful administration resolves that objective. If the declared objective is to receive a safe or effective treatment, unknown or harmful contents mean the broader objective was not achieved.

The objective's scope must be established before the roll, not changed after the outcome is known.

## 4. Cumulative-state model

Track the relevant condition as a world/character state over time, rather than treating every injection as an isolated event.

A useful record separates:

1. **Exposure event:** what entered the character's body.
2. **Substance identity:** known, suspected, or unknown to the character.
3. **Prior exposure:** whether the character already has an active amount/effect in their system.
4. **Combined physiological state:** the total effect of all active exposures and relevant character conditions.
5. **Progression:** whether the effect is increasing, stable, or resolving.
6. **Symptoms and functional impairment:** what the character can perceive and what they can physically do.
7. **Intervention window:** whether an effective response is still possible.
8. **Final outcome:** recovery, lasting harm, incapacitation, or death.

This is a conceptual tracking model, not a medical dosing calculator. No real-world dose thresholds or injection instructions are provided or implied.

## 5. Scenario matrix

| # | Action | Substance/state | Outcome | Correct interpretation |
|---|---|---|---|---|
| 1 | Character injects one syringe | Harmless or appropriate substance | No harmful effect | Injection succeeds; outcome depends on contents |
| 2 | Character injects one syringe | Unknown opioid | Respiratory depression develops | Injection succeeds; poisoning is a consequence |
| 3 | Character injects a second syringe | First exposure remains active | Combined respiratory depression worsens | Second action succeeds; cumulative state becomes more dangerous |
| 4 | Character injects a second syringe | First exposure has already resolved | No cumulative overlap | Do not assume accumulation if the prior effect is no longer active |
| 5 | Character injects two syringes | Contents differ and interact | Combined effect is more harmful | Resolve the interaction from the fictional substance model |
| 6 | Character injects two syringes | Contents are unknown and indistinguishable to character | Severe poisoning | Hidden information affects world state, not the character's knowledge |
| 7 | Character recognizes warning symptoms and seeks help | Effective help is available | Condition may be stabilized | Response is a separate action; early action can change the outcome |
| 8 | Character is already unconscious | No one intervenes | Respiratory failure progresses | Character cannot make a response check they are physically unable to perform |
| 9 | Character receives timely effective intervention | Severe but reversible condition | Survival possible | Intervention may prevent death but does not erase the exposure |
| 10 | Character receives intervention too late | Irreversible injury has occurred | Death may still follow | A later successful response does not guarantee reversal of established damage |
| 11 | Character injects a substance correctly | Syringe itself is contaminated | Infection or poisoning may develop | Correct administration does not certify sterility or safety |
| 12 | Character injects one syringe | Substance is inactive or degraded | No expected pharmacological effect | Action succeeds; intended benefit fails |

## 6. Time-dependent progression

Cumulative exposure requires a timeline.

- Effects may begin immediately or after a delay.
- A second exposure can occur before the first has worn off.
- Active effects can combine or intensify.
- Symptoms can reduce the character's ability to recognize danger or take action.
- Loss of consciousness can remove the character's ability to respond.
- An effective intervention may halt further deterioration without erasing existing physiological harm.
- Death should follow from the established progression and absence or failure of effective intervention, not from an arbitrary timer.

Do not advance the condition by an invented universal rate. The progression model must be appropriate to the fictional substance and situation. Do not model real-world dosing or treatment instructions.

## 7. Knowledge, uncertainty, and responsibility

Separate what is true in the world from what the character knows:

- **Known contents:** character can make an informed decision.
- **Suspected contents:** clues or labels may justify caution or inspection.
- **Unknown contents:** character cannot be penalized for failing to know hidden information they had no reasonable way to discover.
- **Discoverable contents:** inspection or analysis may reveal information if the character chooses and has the means.

A character who knowingly repeats a dangerous exposure is making a different decision from one who reasonably believes the syringes contain harmless treatment. The physical outcome can be similar while the knowledge and decision context differ.

## 8. Avoid double-counting

- Do not count each injection as a separate full respiratory failure if the actual mechanism is one cumulative toxic state.
- Do not reset the prior exposure when a second injection occurs.
- Do not apply a generic injury penalty and then separately count the exact same physiological impairment as an unrelated injury.
- Do not assume the second injection is independently fatal; evaluate the combined active state.
- Do not assume every repeated exposure necessarily accumulates if prior effects have ended or the fictional substance model says otherwise.
- Do not add a separate death roll if the established physiological progression already determines the outcome.
- Do not grant automatic survival because the injections themselves succeeded.

## 9. Cross-domain generalization

The same model can represent:
- repeated blood loss accumulating toward shock;
- multiple hull breaches increasing flooding;
- repeated electrical damage worsening a power system's condition;
- multiple impacts weakening a structure until collapse;
- repeated exposure to a fictional toxin accumulating over time;
- heat buildup from successive operations without sufficient cooling.

The state variable differs by domain, but the logic is shared: track active accumulated effects, their progression, and whether the cause has been stopped.

## 10. Provisional recommendation

Keep the existing D20 action resolution unchanged.

Add cumulative exposure/condition tracking to the world-state layer. A successful action can add to a harmful state. Later actions may worsen, stabilize, or resolve that state. Use separate rolls only for uncertain actions or events that genuinely require them.

**Conclusion:** A character can successfully perform two injections and still die because their combined contents cause respiratory failure. Action success, physiological effect, cumulative condition, response opportunity, and survival must remain separate records.
