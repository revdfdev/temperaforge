---
name: grilling
description: Grill the user relentlessly about a plan, decision, or idea. Use when the user wants to stress-test their thinking, or uses any 'grill' trigger phrases.
---

# Grilling

Interview until there is a shared understanding and nothing is silently assumed. Facts are your job; decisions are the user's.

## 1. Map the design tree
**Every decision branches into the decisions that hang off it.**
- The frontier is every decision whose prerequisites are settled: what you can ask now without guessing earlier answers.

## 2. Look up facts first
**Anything the code, files or tools can answer, find yourself and cite (`file:line`, command → result).**
- No sub-agents unless the user asks. Never ask the user for a fact you could look up.
- A question that waits on a fact you haven't found yet goes to a later round.

## 3. Ask the frontier, one round at a time
**Number every frontier question; each is a "Decision: X (or Y)" with your recommendation and why. Then wait.**

```
Q1. <title>: <context, the facts found and their source>
Decision: <X> (or <Y>). Recommended: <X>, because <reason>.
```

- "yes" to a question accepts its recommendation; silence accepts nothing.
- A question that depends on another one in this round waits for the next round.

## 4. Recompute and repeat
**Each answer moves the frontier; ask the next round until it is empty.**

## 5. Close
**List every settled decision in one block and ask the user to confirm.**
- Register exists: add them under Decisions after the user confirms.
- Do not act on any of it until the user confirms.

The test: every decision in the final list was answered by the user, and every fact cites where you found it.
