# D20 Human Character Model and Player Agency Test 0.1

**Status:** TEST / PROVISIONAL  
**Purpose:** Define the player-controlled character as a coherent, persistent virtual human rather than a collection of game statistics.  
**Core principle:** The player controls the character's intended choices; the simulation resolves perception, capability, execution, consequences, and any reactions that the player did not explicitly specify.

---

## 1. Foundational principle

The character is intended to behave like a real person in a simulated world. The player is the character's decision-maker, not an external force that can dictate objective reality.

The player may decide:
- what the character wants;
- what the character intends to attempt;
- what the character chooses when faced with a decision;
- what the character says or deliberately communicates;
- what risks the character is willing to take;
- whether the character acts against fear, habit, advice, or their usual disposition.

The simulation determines or tracks:
- what the character can physically and mentally do in the current state;
- what the character perceives and understands;
- whether an attempted action succeeds;
- how well it is executed;
- what consequences follow;
- how the world and other characters respond;
- involuntary or unspecified reactions, where relevant.

The system must not silently replace the player's chosen intention with a supposedly more sensible action.

## 2. Separate intention, decision, attempt, execution, and outcome

These are distinct stages and must not be collapsed into one result.

1. **Desire:** What the character wants or feels an urge to do.
2. **Intention:** What the character plans or means to do.
3. **Decision:** What the character chooses among available options.
4. **Attempt:** The character begins carrying out that choice.
5. **Execution:** The action unfolds under actual physical, cognitive, environmental, and social constraints.
6. **Outcome:** The objective result in the world.
7. **Interpretation:** What the character thinks the outcome means.
8. **Response:** What the character does next.

Example: The player decides that the character will jump across a gap. The system does not veto the decision because it is dangerous. It evaluates whether the jump is possible, resolves the attempt, and describes the result. A failed jump is still a valid player-chosen attempt.

## 3. Player agency and its boundaries

### The system must preserve
- Freedom to choose risky, irrational, emotional, self-sacrificing, impulsive, or unconventional actions.
- Freedom to change one's mind before or during an action when the situation permits.
- Freedom to act against personality traits, habits, fear, or advice.
- The distinction between choosing an action and guaranteeing its success.
- The ability to attempt something beyond the character's competence, while respecting physical impossibility and actual constraints.

### The system must not
- Refuse an action merely because it is unwise.
- Force the character to behave according to a personality label.
- Automatically choose the statistically safest or most efficient option.
- Treat a low skill level as an inability to make an attempt when an attempt is physically possible.
- Convert player intention into a guaranteed outcome.
- Invent an unrequested decision for the player when a meaningful choice belongs to them.

When an action is physically impossible, the simulation should explain the constraint and distinguish an impossible result from a possible attempt with a very low chance of success.

## 4. Human model: interacting layers

A virtual human should be represented through interacting layers rather than one universal personality score.

### 4.1 Personality and dispositions
Relatively persistent tendencies, such as:
- humility;
- sympathy and antipathy;
- curiosity;
- stubbornness;
- patience and impulsiveness;
- generosity and selfishness;
- sociability and reservedness;
- cautiousness and risk tolerance;
- honesty, suspiciousness, and willingness to cooperate.

These are tendencies, not commands. Their expression depends on context.

### 4.2 Emotional state
Time- and event-sensitive emotions, such as:
- fear, anger, joy, sadness, shame, guilt, disgust;
- affection, jealousy, relief, frustration, grief;
- surprise, anxiety, excitement.

Several emotions may coexist or conflict. An emotion can influence attention, judgement, motivation, and behaviour without dictating them.

### 4.3 Psychological and cognitive condition
Current functional state, including:
- stress and panic;
- concentration and distraction;
- confidence and uncertainty;
- exhaustion and sleep deprivation;
- pain and shock;
- confusion and cognitive overload;
- intoxication or other impairments.

These conditions can change what the character notices, remembers, understands, or can execute.

### 4.4 Needs and drives
Changing bodily and social requirements, such as:
- food, water, oxygen, sleep, warmth, and physical safety;
- belonging, companionship, autonomy, recognition, and purpose.

Needs create pressure and priorities but do not automatically dictate a decision.

### 4.5 Knowledge, memory, and beliefs
Track separately:
- what objectively happened;
- what the character perceived;
- what they noticed;
- what they remember;
- what they believe;
- what they know with sufficient confirmation.

Memory may be incomplete or mistaken. Beliefs can be revised after new evidence. The character's beliefs must not rewrite objective world state.

### 4.6 Skills, experience, and habits
- Skills describe trained capability.
- Experience records exposure and lessons learned.
- Habits describe learned or repeated response patterns.
- None guarantees perfect judgement or execution.
- Experience may improve recognition and response while leaving fear, uncertainty, and mistakes possible.

### 4.7 Relationships
Relationships are specific to particular people and may include separate dimensions:
- sympathy or antipathy;
- trust or distrust;
- respect or contempt;
- affection or attachment;
- compassion;
- loyalty;
- resentment and unresolved conflict.

A relationship can be mixed, asymmetric, and change over time. Two characters need not feel the same way about each other.

### 4.8 Values, goals, and commitments
A character may have:
- immediate goals;
- long-term goals;
- moral principles;
- personal boundaries;
- duties and promises;
- competing priorities.

Values are not identical to personality traits. A character can feel an impulse but choose according to a value, or fail to follow a value under pressure.

## 5. Contradictions are part of human behaviour

The model must permit combinations such as:
- brave but cautious;
- sympathetic but distrustful;
- humble but stubborn;
- confident but ashamed;
- frightened but determined;
- selfish in one situation and self-sacrificing in another;
- experienced but mistaken;
- affectionate toward someone while angry with them.

Do not resolve these combinations by deleting one trait. Determine which factors are relevant, how they conflict, and what the character chooses.

A character can also be inconsistent across time. This may reflect changing state, new information, pressure, learning, or ordinary human inconsistency rather than a simulation error.

## 6. Internal reactions versus player-controlled decisions

The simulation may model reactions that are not deliberate decisions:
- a startle response to a sudden noise;
- involuntary pain response;
- momentary hesitation;
- attention drawn to a sudden movement;
- physiological effects of panic or exhaustion.

However:
- An involuntary reaction should not be used as a pretext to take over an extended sequence of meaningful decisions.
- The system should distinguish an impulse from acting on that impulse.
- If the character is incapacitated, unconscious, or genuinely unable to exercise control, the simulation may resolve what follows from that state.
- If control is impaired but not absent, preserve whatever meaningful agency remains.

For consequential ambiguity, ask the player rather than inventing a major decision.

## 7. Other characters are also people

Non-player characters should use the same broad human model:
- separate knowledge and beliefs;
- distinct personalities and temporary states;
- personal goals and relationships;
- limited attention, information, and capability;
- the ability to make mistakes, change their minds, cooperate, refuse, or act irrationally.

They should not behave as omniscient tools, quest dispensers, or predictable extensions of the player's intentions.

Their behaviour should be generated from their own situation and motives, not from knowledge they do not possess.

## 8. Scenario tests

### Test A — Deliberately dangerous choice
The player chooses to approach a dangerous predator despite being warned.
- The system allows the attempt.
- It resolves detection, distance, movement, and danger from the actual situation.
- It does not secretly substitute retreat.
- The outcome is not guaranteed by the player's decision.

### Test B — Action against personality
A usually cautious character chooses to take a risk to save a companion.
- The action remains valid.
- The system may recognise the unusual choice but must not block it.
- The reason may be sympathy, duty, urgency, guilt, or a deliberate override of fear.

### Test C — Fear without automatic surrender
A frightened character chooses to remain and help.
- Fear remains real and may affect attention or execution.
- The character is not automatically forced to flee.
- The action's outcome is resolved independently.

### Test D — Impulse versus decision
A character feels an urge to strike someone after an insult but the player chooses to walk away.
- Anger may remain.
- The character does not attack merely because anger is high.
- The deliberate choice is respected unless a clearly established impairment removes control.

### Test E — Limited capability
The player orders an inexperienced character to perform a difficult repair.
- The character may attempt it if physically possible.
- Skill and conditions affect the chance and quality.
- The system does not confuse low competence with inability to try.

### Test F — Competing needs
A hungry, exhausted character chooses to continue searching for a missing companion.
- Needs may impair performance or create risk.
- They do not automatically cancel the chosen priority.
- The consequences follow from the duration and actual condition.

### Test G — Conflicting relationship dimensions
A character sympathises with another but does not trust them.
- They may help cautiously, demand evidence, or refuse a particular request.
- No single relationship number should force the result.

### Test H — NPC with incomplete knowledge
An NPC hears a distant noise but does not see its source.
- They react to the sound and their interpretation.
- They do not know what caused it unless they obtain evidence.
- Their response depends on personality, state, goals, and available options.

### Test I — Meaningful decision under impairment
A character is badly injured and confused but still conscious.
- The system describes the impairment and available information.
- It preserves meaningful choices where possible.
- It does not assume total loss of agency merely because the character is impaired.

### Test J — Objective impossibility
The player chooses to breathe underwater without equipment.
- The intention is valid.
- The physical result is not granted by intention.
- The simulation explains the constraint and resolves the resulting danger according to the world rules.

## 9. Practical decision protocol

For a meaningful action or decision, the Game Master should internally check:

1. What exactly did the player choose?
2. Is the player describing a desire, an intention, or an already attempted action?
3. What does the character actually know and perceive?
4. What physical and mental constraints apply?
5. Which personality traits, emotions, needs, memories, relationships, and goals are relevant?
6. Do any factors conflict, and can the character consciously choose between them?
7. Is a resolution roll required by the existing action rules?
8. What objectively happens?
9. What does the character notice, feel, believe, and remember afterward?
10. What meaningful decision, if any, must return to the player?

Do not display this checklist after every trivial action. Use it as a consistency procedure and present only the information relevant to play.

## 10. Mechanical integration safeguards

- This document does not modify the existing D20 geometry, difficulty scale, or two-ruler resolution.
- Personality traits do not automatically become D20 modifiers.
- Do not roll separately for every emotion, thought, or internal conflict.
- Use an action roll when the attempted action has meaningful uncertainty under the established resolution rules.
- Use state tracking for ongoing conditions and consequences.
- Use character knowledge and perception rules to determine what information is available.
- Use relationship and personality models to guide plausible decisions, not to dictate them.
- Do not double-count the same factor as a personality effect, state penalty, and situational modifier.
- A player-selected action remains the selected action even if the outcome is failure.

## 11. Provisional conclusions

1. Treat the player-controlled character as a persistent virtual human, not a build or stat block.
2. Preserve player authority over intentions and deliberate choices.
3. Keep intention, attempt, execution, outcome, interpretation, and response distinct.
4. Model personality, emotions, cognitive state, needs, memory, knowledge, skills, relationships, values, and goals as interacting but separate layers.
5. Permit contradiction, irrationality, mistakes, growth, and deliberate action against one's usual disposition.
6. Model involuntary reactions without using them to seize control of meaningful decisions.
7. Apply the same human principles to NPCs, with their own limited knowledge and independent motives.
8. Never confuse freedom to attempt an action with a guarantee of success.

**Current status:** TEST / PROVISIONAL. This is a foundational architecture proposal and requires integration tests with the existing consequence, knowledge, relationship, and action-resolution documents before final adoption.
