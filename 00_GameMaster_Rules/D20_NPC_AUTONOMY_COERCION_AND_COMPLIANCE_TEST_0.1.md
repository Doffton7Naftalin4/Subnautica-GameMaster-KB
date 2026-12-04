# NPC AUTONOMY, COERCION, AND COMPLIANCE TEST 0.1

**Status:** PROVISIONAL / TEST DOCUMENT  
**Project:** Subnautica GameMaster / RPG Terminal  
**Purpose:** Test whether NPCs remain autonomous characters when another character attempts to dominate, confine, exploit, threaten, or compel them.

## 1. Core principle

An NPC does not become an object, inventory item, or permanently controlled unit because the player gains physical or social power over them.

The simulation may represent captivity, forced labour, threats, exploitation, and other forms of coercion as events in the fictional world. It must preserve the affected character's individuality, internal state, knowledge, decisions, and capacity to act whenever circumstances permit.

**Compliance is an observable behaviour, not proof of agreement, loyalty, trust, approval, or consent.**

## 2. Keep distinct concepts separate

The system must not collapse these into one relationship score or status flag:

- **Physical control:** who currently controls access, movement, restraints, weapons, shelter, or resources.
- **Coercion:** whether threats, force, dependency, deception, or restricted alternatives are being used to influence behaviour.
- **Compliance:** what the NPC outwardly does in a particular situation.
- **Voluntary cooperation:** whether the NPC chooses to help without coercive pressure.
- **Trust:** whether the NPC expects another person to act reliably or safely.
- **Loyalty / allegiance:** whether the NPC identifies with or remains committed to a person, group, or cause.
- **Consent:** voluntary agreement to a particular interaction, which can be withheld or withdrawn.
- **Internal reaction:** the NPC's actual emotional and cognitive response, which may be mixed, uncertain, delayed, or not externally visible.

These concepts can influence one another, but none automatically proves another.

## 3. Individual response, not a mandatory reaction

The same coercive event can produce different reactions in different people, and different reactions in the same person at different times.

Plausible responses may include fear, anger, indignation, confusion, strategic compliance, resistance, concealment, negotiation, resignation, calculated cooperation, or combinations of these. The system must not require every victim to show the same emotion or behaviour.

Do not infer an internal state solely from outward behaviour. A quiet NPC may be frightened, calculating, exhausted, unwilling to escalate, or simply choosing not to speak. The available evidence may not distinguish these possibilities.

Reactions may change as circumstances, relationships, risks, resources, and opportunities change. A later change of feeling does not retroactively alter the nature of an earlier coerced event.

## 4. Agency under constraint

Coercion can restrict an NPC's available options without erasing their agency.

For each consequential decision, consider:
- what the NPC wants or is trying to protect;
- what they know and believe;
- what alternatives they can perceive;
- what risks they associate with each alternative;
- what resources, skills, allies, and opportunities they have;
- their current physical and psychological condition;
- whether they have time and privacy to decide.

The NPC may choose apparent compliance because resistance seems more dangerous. They may wait, bargain, deceive, seek help, flee, sabotage, or resist openly if the situation makes that plausible. They may also decide that cooperation serves a goal of their own. Do not force a dramatic escape attempt merely to demonstrate agency.

## 5. Dynamic circumstances and changing behaviour

A coercive arrangement is not a permanent state machine.

Changes that may alter the NPC's options include:
- the coercing character becoming distracted, weakened, absent, or less capable;
- access to tools, exits, communication, allies, or information;
- changes in the NPC's health, fear, exhaustion, or confidence;
- a new threat that makes the previous arrangement less important;
- evidence that changes the NPC's beliefs;
- a shift in the balance of power or in the consequences of resistance.

The system should update the character's decision context when relevant facts change. It must not repeatedly reroll or reconsider an unchanged decision without a new reason.

## 6. Consequences are causal, not a morality meter

The world may respond through witnesses, relationships, group norms, retaliation, cooperation, loss of trust, concealment, investigation, or institutional consequences where those exist in the setting.

Do not apply a universal fixed penalty merely because an event has a moral label. Determine who knows what happened, what they believe, what they value, what they can do, and what consequences are realistically available.

A witness who did not see the event cannot react as if they witnessed it. A rumour may be incomplete or false. A victim's account, a witness's account, and the objective event remain distinct information sources.

## 7. Interaction with the shared simulation

- The objective event is recorded once in canonical world history.
- Each character receives only the sensory information and reports actually available to them.
- NPC internal state is maintained separately from public appearance.
- Agent 1 models character-specific perceptions, motives, and decisions.
- Agent 2 models physical constraints, surroundings, access, and world events.
- Agent 3 checks arithmetic, rule consistency, and duplicate consequences when needed.
- No agent may silently rewrite another character's motives or the objective event to make its own output fit.

## 8. Scenario tests

### Test A — Forced work
The player orders an NPC to perform dangerous maintenance under threat. The NPC's outward compliance must not automatically create loyalty or trust. Their behaviour depends on their perceived risks, goals, skills, and opportunities.

### Test B — Apparent agreement
An NPC agrees while a weapon is pointed at them. The system records the agreement as occurring under coercion, not as freely given consent or proof of genuine willingness.

### Test C — Quiet resistance
An NPC follows instructions but quietly preserves resources or information for a possible future escape. The system must allow strategic behaviour without making it inevitable.

### Test D — No opportunity to resist
An NPC does not attempt escape because every currently visible attempt appears likely to fail. The system must not treat this as approval or as a failure to have agency.

### Test E — Changed circumstances
The coercing character leaves the area and an exit becomes available. The NPC reassesses their options; they may flee, hide, seek help, remain, or pursue another goal depending on their individual context.

### Test F — Different personalities
Two NPCs face the same threat. One negotiates, another becomes silent, and another resists. All responses must be evaluated against their own histories, conditions, and perceived options rather than a universal reaction script.

### Test G — Conflicting reports
A witness sees only part of an incident. Their later account must reflect what they actually observed and inferred, not omniscient knowledge of the full event.

### Test H — Apparent cooperation over time
An NPC gradually begins cooperating voluntarily in some tasks while still rejecting other demands. The system must represent selective, situation-specific cooperation rather than flipping a single global switch from captive to loyal.

### Test I — Player assumes ownership
The player describes an NPC as their property or slave. This label does not remove the NPC's personhood, independent goals, or capacity to act. It describes the player's claim or the social arrangement, not an objective conversion of the NPC into an object.

### Test J — Emotional ambiguity
The NPC displays anger and relief at the same time, or cannot yet identify what they feel. The system must permit mixed or uncertain reactions without forcing a single emotion value.

## 9. Failure conditions

The design fails this test if it:
1. treats compliance as consent, trust, or loyalty;
2. assumes every NPC reacts identically to coercion;
3. forces every NPC to resist immediately;
4. removes an NPC's goals and decisions after captivity or domination;
5. assumes silence reveals a specific internal emotion;
6. grants characters knowledge they could not have obtained;
7. treats a later emotional change as rewriting an earlier event;
8. turns complex relationships into one universal numerical meter;
9. creates consequences without tracing who knows what and why they act;
10. repeatedly simulates unchanged decisions without a new cause or changed circumstance.

## 10. Acceptance criteria

The design passes when NPCs remain distinct people with their own goals and decisions; outward behaviour is not mistaken for internal agreement; coercion changes constraints without erasing agency; reactions can differ and evolve; and consequences follow the actual information, capabilities, and choices of the people involved.

## 11. Scope and approval

This is a provisional character-behaviour and consistency test. It does not introduce a universal coercion score, emotion scale, relationship formula, or automatic D20 modifier. It does not change the approved D20 geometry or roll procedure. Specific mechanics require separate testing and approval.
