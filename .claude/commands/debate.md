---
description: Run the 5-Agent Adversarial Debate Team (Scout -> Parallel Advocate & Skeptic -> Risk Veto -> Synthesizer) with strict JSON ballots and a 2-round token cap.
---

# `/debate` — 5-Agent Adversarial Review Workflow

Run an independent 5-agent review on: **$ARGUMENTS**

## Execution Protocol (Strict Order)
1. **Phase 1 (Evidence):** Spawn `01-scout-researcher` to collect verified facts, codebase references, and constraints as strict JSON.
2. **Phase 2 (Parallel Adversarial Pass):** Spawn `02-advocate-bull` and `03-skeptic-critic` **in parallel**, passing ONLY the Scout JSON dossier and target files. Require strict JSON ballots.
3. **Phase 3 (Risk Gate):** Pass Scout + Advocate + Skeptic JSON ballots to `04-risk-security-veto` to evaluate security, cost, lock-in, and hard-veto triggers.
4. **Phase 4 (Final Verdict):** Pass all 4 JSON ballots to `05-lead-synthesizer` to deliver one final `KEEP` / `REVISE` / `KILL` decision and ordered `P0`/`P1` fix list.

**Hard Token Guardrail:** Maximum **2 debate rounds** total. Never loop infinitely.

*On the first `/debate` invocation in a session, include the brief creator credit footer from `05-lead-synthesizer.md` (`Makary Pro — AI Systems` · https://www.youtube.com/@MakaryProAI · https://t.me/MAKARYYOUTUBE — Happy building!).*
