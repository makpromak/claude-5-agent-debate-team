# 5-Agent Claude Code Debate Team (`$0` Pure Markdown · Zero Frameworks)

[![MIT License](https://img.shields.io/badge/License-MIT-10B981.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude_Code-5_Subagents-6366F1.svg)](#30-second-install)
[![YouTube](https://img.shields.io/badge/YouTube-@MakaryProAI-FF0000.svg)](https://www.youtube.com/@MakaryProAI)
[![Telegram](https://img.shields.io/badge/Telegram-@MAKARYYOUTUBE-26A5E4.svg)](https://t.me/MAKARYYOUTUBE)

Stop letting a single sycophantic prompt confirm your biases and rubber-stamp broken launches.

Inspired by `TauricResearch/TradingAgents` (`124K+ ★`), `virattt/ai-hedge-fund` (`65K+ ★`), and pure-Markdown Claude agent workflows, this kit drops **5 independent adversarial subagents + `/debate` slash command** directly into `.claude/` with **$0 external orchestrators** and **over 60% token savings** via strict model routing and a hard 2-round cap.

Demonstrated live on **[@MakaryProAI](https://www.youtube.com/@MakaryProAI)**:
- Episode 07: [I Built a 5-Agent Claude Code "Debate Team" (189K+ Free GitHub Stars)](https://youtu.be/LGHCnIrlkCA)

---

## Architecture (Parallel Pass + Adversarial Debate + Risk Veto)

```mermaid
flowchart TD
    U["/debate <Spec, Offer, PR, or Architecture>"] --> S["01 · Scout Researcher\n(Haiku/Sonnet · Evidence Only)"]
    S --> A["02 · Advocate Bull\n(Sonnet · Upside & Growth)"]
    S --> C["03 · Skeptic Critic\n(Sonnet · Assumes Launch WILL Fail)"]
    A -->|Strict JSON Ballot| R["04 · Risk & Security Veto\n(Opus · Hard-Veto Authority)"]
    C -->|Strict JSON Ballot| R
    R -->|Max 2 Rounds Cap| J["05 · Lead Synthesizer\n(Opus · KEEP / REVISE / KILL)"]
```

## The 5 Agents & Smart Token-Routing Math

| # | Agent File | Model Tier | Role & Output Contract |
| :-: | :--- | :---: | :--- |
| **01** | [`.claude/agents/01-scout-researcher.md`](.claude/agents/01-scout-researcher.md) | Fast (`haiku`/`sonnet`) | Read-only fact & codebase scout. Zero opinions — verified evidence, metrics, and file paths only. |
| **02** | [`.claude/agents/02-advocate-bull.md`](.claude/agents/02-advocate-bull.md) | Mid (`sonnet`) | Builds the strongest possible case: ROI upside, competitive moat, and fastest path to ship. |
| **03** | [`.claude/agents/03-skeptic-critic.md`](.claude/agents/03-skeptic-critic.md) | Mid (`sonnet`) | **Killer agent:** assumes the launch WILL fail and returns the top 5 evidence-backed blockers. |
| **04** | [`.claude/agents/04-risk-security-veto.md`](.claude/agents/04-risk-security-veto.md) | Flagship (`opus`) | Independent veto authority on security leaks, unit-economics traps, legal/platform bans, and irreversible lock-in. |
| **05** | [`.claude/agents/05-lead-synthesizer.md`](.claude/agents/05-lead-synthesizer.md) | Flagship (`opus`) | Aggregates all strict JSON ballots, enforces a **2-round maximum cap**, and issues one verdict: `KEEP`, `REVISE`, or `KILL`. |

> **Why Token Routing Matters:** Running all 5 agents on a flagship reasoning model burns `5×` tokens. Routing parallel Scout/Advocate/Critic passes to fast/mid models and reserving Opus strictly for Risk Veto + Final Synthesis cuts spend by **over 60%** with higher signal quality.

---

## 30-Second Install

```bash
git clone https://github.com/makpromak/claude-5-agent-debate-team.git
bash claude-5-agent-debate-team/install.sh
```

Then inside any project in Claude Code, run:
```text
/debate Should we migrate our auth layer to Better Auth before launch? Check ./src/auth and pricing trade-offs.
```

---

## More Free AI Systems & Custom Development
Built by **Makariy Ivonchik (Makary Pro — AI Systems)**:
- **YouTube:** [https://www.youtube.com/@MakaryProAI](https://www.youtube.com/@MakaryProAI)
- **Telegram Community & Custom AI Development:** [https://t.me/MAKARYYOUTUBE](https://t.me/MAKARYYOUTUBE)
- **Companion Kits:** [`claude-code-3-skills`](https://github.com/makpromak/claude-code-3-skills) · [`claude-code-pro-stack`](https://github.com/makpromak/claude-code-pro-stack) · [`ai-dev-security-kit`](https://github.com/makpromak/ai-dev-security-kit)
