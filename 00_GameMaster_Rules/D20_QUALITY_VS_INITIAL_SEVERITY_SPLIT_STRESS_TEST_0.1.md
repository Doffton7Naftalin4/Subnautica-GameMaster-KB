# D20 QUALITY VS INITIAL SEVERITY SPLIT — STRESS TEST 0.1

**Status:** TEST / PROVISIONAL. This is an architecture stress test, not an approved rules amendment. No numeric formula, new target scale, or extra die mechanic is approved.

## 1. Test question

Can execution quality and initial consequence severity become separate axes without:
- changing the agreed two-ruler core;
- making one first-ruler reading answer two incompatible questions at once;
- adding unnecessary rolls;
- double-counting skill, equipment, damage, or time;
- allowing later mitigation to rewrite the original result?

The current quality amendment uses the first ruler conditionally:
- on success, it evaluates execution quality;
- on failure, it evaluates initial consequence severity within the failure category.

This conditional interpretation is important. It means the existing system does not currently produce both values independently for the same original action.

## 2. Candidate architectures

### A — Preserve conditional first-ruler interpretation (baseline)

- Success: first ruler → execution quality.
- Failure: first ruler → initial consequence severity, constrained by second-ruler category.
- Later response: separate action if uncertain and consequential.
- Current condition: derived from consequence, progression, response, and recovery.

**Strength:** preserves all existing agreements and adds no unnecessary checks.

**Weakness:** a failed action does not receive a separate numerical execution-quality score. The quality of how the character handles the failure may be described from the fiction or measured through a later response action, but it is not the same as the original execution-quality axis.

### B — First ruler always measures execution quality

- First ruler → execution quality on both success and failure.
- Second ruler → outcome and failure category.
- Initial consequence severity → calculated from the outcome category, action domain, context, and consequence model.
- Later response and current condition remain separate.

**Strength:** quality has one consistent meaning on every action.

**Weakness:** this removes the first ruler's current role in grading initial consequence severity on failures. A new consequence calculation must replace that role. Without a tested consequence model, this risks arbitrary or overly generic damage.

### C — Separate quality and consequence values, but keep only one original random resolution

- Keep the existing two-ruler result.
- On success, interpret the first ruler as execution quality.
- On failure, interpret it as initial consequence severity.
- Store both as separate named axes, but only one receives a numeric first-ruler reading for that original action.
- If the fiction requires an additional independent fact not determined by the original result, derive it from a defined domain model or resolve a genuinely separate action/event.

**Strength:** makes the data model explicit while preserving the original mathematics.

**Weakness:** the two axes are not both numerically populated by the same failed/successful action. This must be stated clearly in the interface so users do not mistake a missing value for zero.

### D — Two independent original checks: one for quality and one for consequence severity

- One check measures execution quality.
- A second check measures consequence severity.
- The second ruler may still determine success/failure.

**Strength:** can produce two separate numerical values.

**Weaknesses:** multiplies rolls, introduces correlation and ordering questions, and may punish one event twice. It can produce awkward combinations (excellent quality with extreme harm, or terrible quality with no harm) without a clear causal interpretation. It also risks contradicting the existing rule that the first ruler grades the consequence inside the second-ruler failure category.

**Preliminary assessment:** do not adopt without strong evidence that the extra information is worth the added randomness and complexity.

## 3. Stress-test scenarios

| ID | Situation | Quality question | Initial consequence question | Response question | What the architecture must preserve |
|---|---|---|---|---|---|
| Q1 | Successful but sloppy repair | Was the repair performed carefully? | Was there an immediate side effect despite success? | Is a correction needed? | Success must not imply perfect quality; any side effect needs a cause |
| Q2 | Failed repair, competent diagnosis afterward | How was the original attempt executed? | What damage/problem did the failed attempt cause? | Did the later diagnosis and response contain it? | Original failure remains; later competence does not rewrite it |
| Q3 | Novice suffers a wound and ignores bleeding | Was the original action executed poorly? | What injury initially occurred? | Did the character fail to control it? | Progression is distinct from initial injury |
| Q4 | Master suffers the same wound and applies first aid | Was the original action executed poorly? | Is the initial wound still present? | Did first aid stop further bleeding? | Same initial wound can lead to different current conditions |
| Q5 | Excellent execution, but environment causes harm | Was execution genuinely good? | Did an external hazard cause a consequence? | Can the character respond? | Do not attribute environmental harm to poor execution without causality |
| Q6 | Poor execution, but no immediate harm | Was execution poor? | Did anything actually happen as a consequence? | Is there anything to mitigate? | Poor quality must not automatically invent damage |
| Q7 | Serious failure with a small initial consequence | What was the quality of the attempt? | What immediate consequence actually occurred? | Is further deterioration possible? | Category limits consequence severity, but does not force maximum damage |
| Q8 | Catastrophic failure followed by a skilled response | Was the original execution poor? | What catastrophic consequence was established? | Can the response still change anything? | A response cannot undo an irreversible or already-crossed catastrophic threshold |
| Q9 | Two simultaneous faults after one action | How well was the initiating action executed? | Which faults were directly caused? | Which fault is handled first? | Each active fault retains its own causal record and progression |
| Q10 | A response succeeds but consumes scarce supplies | How well was the response performed? | What initial problem remains? | What did mitigation cost? | Resource cost is recorded once and is not mistaken for damage severity |

## 4. Scenario findings

### Q1 — Success with poor execution

The original second-ruler result establishes success. The first ruler can grade execution quality under the current amendment. A side effect is not automatic: it must follow from the action and circumstances.

**Result:** baseline A and C handle this without a new roll. B can also handle it. D adds no clear value.

### Q2 — Failed repair followed by competent diagnosis

The original action fails. Its first-ruler reading is used for initial consequence severity under the current rule. A later diagnosis or repair is a distinct response action if uncertain and consequential.

The system can record that the original attempt was poorly executed only if that fact is independently supported. It must not infer a second numerical quality score from the same first-ruler value while also using that value for severity.

**Result:** A and C are consistent. B needs a replacement severity model. D risks duplicate punishment.

### Q3/Q4 — Novice versus master after the same wound

Both characters can receive the same initial wound. The difference is in recognition, response, available supplies, and elapsed time.

- Novice: does not control bleeding; the active consequence progresses.
- Master: recognizes the problem and applies an appropriate response; progression may stop or slow.
- Both retain the original injury and any blood already lost.

The difference in current condition comes from response and progression, not from retroactively changing the original wound severity.

**Result:** the response axis and current-state record are genuinely distinct from initial consequence severity. No second initial wound roll is needed merely to represent expertise.

### Q5 — Good execution under a dangerous environment

A character may execute an action well while an independent environmental hazard causes harm. If the hazard is external and not caused by poor execution, quality and consequence must remain separate concepts.

**Result:** this is a strong reason to keep quality and consequence as distinct stored fields, even when one is derived or absent. It does not by itself prove that both need separate random rolls.

### Q6 — Poor execution without harm

Poor quality does not guarantee damage. It may create inefficiency, noise, wasted time, or a latent risk only if the action and circumstances support it.

**Result:** a quality score must not be mechanically converted into an injury/damage score. Quality and consequence are not interchangeable.

### Q7/Q8 — Category limits and later response

The second-ruler category continues to constrain the original failure as already agreed. A later response can prevent further deterioration or improve a recoverable condition, but cannot reverse an irreversible result or erase the historical outcome.

**Result:** initial consequence and later mitigation must be separate records. The response axis cannot override the original category.

### Q9 — Simultaneous faults

Each fault should have its own source, active/inactive status, progression conditions, and containment state. A single generic consequence number cannot adequately describe unrelated simultaneous hazards.

**Result:** the world-state layer may contain multiple active consequence records. This does not mean every fault needs a separate roll at every time update.

### Q10 — Successful mitigation with a resource cost

A response may work but consume supplies, charge, time, or equipment condition. The cost belongs to the response event and current state, not as a second deduction from the initial severity score.

**Result:** record mitigation effectiveness and mitigation cost separately. Avoid counting the same resource loss in multiple axes.

## 5. Comparative scorecard

Qualitative assessment; not a mathematical proof.

| Criterion | A: conditional baseline | B: quality always | C: explicit split, one original reading | D: two original checks |
|---|---|---|---|---|
| Preserves current agreed rules | Yes | No | Yes | Not without redesign |
| Gives quality one meaning on every outcome | No | Yes | Not yet | Yes |
| Preserves current first-ruler consequence grading | Yes | No | Yes | Potentially duplicates it |
| Avoids extra original rolls | Yes | Yes | Yes | No |
| Handles later mitigation separately | Yes | Yes | Yes | Yes |
| Requires a new consequence model | No | Yes | No | Not necessarily, but risks duplication |
| Risk of double-counting | Low if carefully tracked | Medium during migration | Low if fields are explicit | High |
| Overall provisional fit | Strong baseline | Major redesign | Strongest low-disruption extension | Weak |

## 6. Important distinction: separate field does not mean separate numeric roll

The architecture can store separate fields:
- execution_quality;
- initial_consequence;
- mitigation_result;
- progression_state;
- current_condition.

But for a given original action, one field may be derived, another may be not applicable, and another may be resolved later by a separate action. A missing numeric value must not be silently filled with zero.

A clean record should distinguish:
- numeric result;
- derived classification;
- descriptive state;
- not applicable;
- not yet determined.

This prevents the interface from implying that all axes were independently rolled.

## 7. Provisional recommendation

For now, retain **A as the rules baseline** and use **C as the data/architecture direction**:

1. Preserve the existing two-ruler math and its conditional interpretation.
2. Store execution quality and initial consequence as separate conceptual fields.
3. Populate the field supported by the original outcome and first-ruler interpretation.
4. Do not invent a second numerical value merely to fill the display.
5. Resolve a later uncertain response as a new action using the existing resolution engine.
6. Track progression and current condition as world state, not repeated random checks.
7. Consider B only if future tests show that a consistent quality score on failed actions is essential and a replacement consequence model can be validated.
8. Do not adopt D unless testing demonstrates a compelling need for the extra independent randomness.

## 8. Open questions for later testing

1. Does the game actually need a numeric execution-quality score for failed actions, or is a descriptive assessment sufficient?
2. Should an external consequence unrelated to execution quality be represented as a separate event rather than forced onto the first ruler?
3. Can initial consequence severity be mapped reliably from the existing failure category, first-ruler reading, and domain context without arbitrary GM discretion?
4. Which response actions are routine enough to be automatic?
5. How should the interface display axes that are derived, pending, or not applicable?

## Conclusion

The stress test does not justify replacing the current first ruler or adding a second original roll. It does justify separating the concepts in the data model and keeping later response, progression, and current condition distinct.

The strongest provisional path is **preserve the two-ruler core, split the consequence/quality records conceptually, and add independent checks only for genuinely new uncertain actions**.

No formulas, ranges, or rules are approved by this report.
