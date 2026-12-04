# OPEN-ENDED PLAYER ACTION RESOLUTION TEST 0.1

**Status:** PROVISIONAL / TEST DOCUMENT  
**Project:** Subnautica GameMaster / RPG Terminal  
**Purpose:** Define how the simulation handles player actions that were not explicitly anticipated by scenarios, menus, examples, or prepared action lists.

## 1. Core principle

The player is not limited to a catalogue of prepared choices.

The simulation must accept a natural-language intention, interpret it in the current context, and determine what would happen in the established world. Prepared examples are guidance for reasoning, not a closed list of permitted actions.

The system must not confuse:
- an action that was not anticipated;
- an action that is physically impossible;
- an action that is possible but difficult;
- an action whose result is uncertain;
- an action that is possible only after preparation or with missing resources.

An unexpected action is not automatically invalid, successful, or catastrophic.

## 2. Resolution pipeline

For each meaningful unanticipated action:

1. **Interpret intent.** Identify what the player is trying to achieve, without silently replacing the stated goal with a different one.
2. **Decompose the action.** Identify required steps, tools, materials, knowledge, access, time, and environmental conditions.
3. **Check objective possibility.** Compare requirements with the actual world state. Do not use a roll to make a physically impossible action possible.
4. **Identify uncertainty.** Separate known facts from unknown details. Do not invent missing capabilities or resources.
5. **Resolve relevant checks.** Use the established D20 procedure only where an uncertain, consequential attempt genuinely requires it. Use the actual game engine / PRNG for random results; an LLM must not fabricate a roll.
6. **Apply world changes.** Update only the state variables affected by the action.
7. **Propagate consequences.** Account for causal effects, interactions, time, and ongoing processes without counting the same cause twice.
8. **Report the observable result.** Show what the player can perceive, not hidden calculations or facts their character could not know.

Small routine actions should not trigger the entire pipeline at maximum detail. Increase reasoning depth when the action is dangerous, irreversible, complex, or affects multiple agents or systems.

## 3. Three-agent responsibility split

The proposed three-agent architecture can divide work as follows:

### Agent 1 — People, creatures, and other agents
- Interprets how individual agents perceive the event.
- Considers their own knowledge, goals, needs, memories, personality, relationships, and current condition.
- Determines plausible decisions and reactions without forcing every individual into the same response.
- Does not rewrite objective world facts.

### Agent 2 — World, environment, and events
- Maintains objective world state.
- Checks physical and environmental constraints.
- Resolves environmental changes, equipment interactions, ecology, and world events.
- Tracks ongoing processes and their causal links.

### Agent 3 — Calculations and consistency
- Performs D20 calculations and other deterministic rule calculations.
- Checks resource, time, damage, and state arithmetic.
- Audits for contradictions, duplicate consequences, impossible transitions, and double-counted modifiers.
- Does not invent fictional facts to fill gaps.

These are responsibility boundaries, not a requirement to run all three agents for every trivial action. A shared canonical state is authoritative. Agents must not maintain competing versions of reality or overwrite each other's state independently.

## 4. Example: importing equipment from another setting

A player attempts to construct or use Helldivers-style armor in the Subnautica world.

The simulation must not reject the action merely because the item is absent from a prepared item list. It should examine:
- whether the player has a design, blueprint, or sufficient understanding;
- whether the required materials and manufacturing processes exist;
- whether available tools can produce the components;
- whether the armor's power source and interfaces can function locally;
- its mass, buoyancy, mobility, sealing, pressure resistance, and durability;
- whether the finished equipment actually provides the protection the player expects.

If the player lacks a necessary component, the system identifies the missing requirement and lets the player improvise, acquire it, or change the design. It must not grant unexplained technology simply because the player named an item from another franchise.

The same method applies to other unexpected inventions, tactics, alliances, traps, repairs, and environmental interactions.

## 5. Player agency and prepared options

- Suggested choices may help a player who wants guidance, but must never define the full action space.
- The player may describe a different action in their own words.
- The system evaluates the stated action rather than forcing it into the nearest prepared option when that would change its meaning.
- If the intention is genuinely ambiguous, ask one focused clarification.
- If only part of the plan is possible, explain which part can be attempted and what blocks the rest.
- Do not secretly choose a different action on the player's behalf.

## 6. Avoiding infinite precomputation

The system must not attempt to calculate every conceivable action or every possible future branch in advance.

Use progressive detail:
- **Routine:** cheap deterministic update or reuse of a valid known result.
- **Meaningful:** evaluate the relevant agents, world state, and causal consequences.
- **High-impact:** perform deeper calculations and consistency checks, especially for irreversible, dangerous, cascading, or multi-agent outcomes.

Only recalculate what changed or what depends on the changed state. Preserve prior outcomes as history. Do not rerun an unchanged event simply because another action occurred.

The player sees a coherent living world and natural consequences. Internal calculations remain behind the scenes.

## 7. Failure modes to test

1. **Closed-menu failure:** the system rejects a valid action because it was not listed.
2. **Genre-policing failure:** the system rejects an action only because it belongs to another fictional setting.
3. **Free-invention failure:** the system grants materials, knowledge, or technology the player does not possess.
4. **Intent substitution:** the system silently changes what the player attempted.
5. **Automatic-success failure:** an unusual idea is rewarded without checking feasibility or execution.
6. **Automatic-failure failure:** an unusual idea is punished merely for being unusual.
7. **Overcomputation:** trivial actions trigger excessive agent calls and calculations.
8. **Contradictory-agent failure:** agents produce incompatible versions of the same world state.
9. **Duplicate-consequence failure:** one causal effect is applied more than once.
10. **Player-agency failure:** the simulation selects an option or makes a decision for the player's character.

## 8. Acceptance criteria

The design passes this test when:
- a player can attempt an action that was not prewritten;
- the system preserves the player's actual intention;
- feasibility is grounded in the current world state;
- uncertainty is handled honestly;
- checks and random outcomes use the established mechanics;
- consequences follow causal rules and update the shared state;
- agents remain consistent with one another;
- complexity scales with significance instead of expanding without limit;
- the player retains control of their own decisions.

## 9. Scope and approval

This document records a proposed architecture and test criteria. It does not change or replace the approved D20 geometry, target levels, roll procedure, or existing consequence rules. All unresolved mechanics remain provisional until separately tested and approved.
