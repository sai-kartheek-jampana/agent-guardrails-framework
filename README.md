# Agent Guardrails Framework

**The agent proposes, policy disposes.**

A practical guardrail framework for AI agents that act in regulated systems — sending messages, updating records, booking appointments, or escalating to humans. Salesforce/Agentforce is the reference implementation; the pattern applies to any agent stack.

Created by Sai Kartheek Jampana, Senior Salesforce AI/DevOps Engineer.

## Why
Prompt engineering alone cannot prove an agent was allowed to act, checked current rules, escalated correctly, and left an auditable record. This framework separates three planes:

- **Conversation plane** — model, prompts, retrieval, topics
- **Control plane** — deterministic policy code that approves or blocks consequential actions
- **Evidence plane** — decision logs, metrics, regression tests

## What's inside
- `docs/checklist.md` — pre-launch adoption checklist
- `docs/failure-modes.md` — failure modes to design against
- `docs/metrics.md` — metric definitions beyond containment
- `apex/AgentOutreachGuard.cls` — fail-closed outreach guard
- `apex/AgentLeadRouter.cls` — illustrative reply routing with escalation
- `schemas/decision-log.md` — decision log schema
- `tests/scenarios.md` — behavioral scenario tests

## Core rules
1. Every consequential action is a proposal until deterministic policy approves it.
2. Missing information means do not proceed.
3. Guardrails must be strict, non-conflicting, related, and easy to understand.
4. Never collect SSN/PII for exact rate checks; never ask users for credentials.
5. Refusal and human escalation are product features.
6. Version prompts, topics, actions, and policy together; rehearse the kill switch.

## Status
v0.1 — initial public draft. Feedback and adoption reports welcome.

## License
MIT (proposed)
