---
name: cross-role-review
title: Cross-Role Review Skill
description: Runs structured SiteTrade documentation reviews through every project role. Use when the user asks for team review, all-role review, approval readiness, or documentation verification.
version: 1.1.0
status: approved
updated: 2026-08-16
owners:
  - technical-writer
  - stakeholder
---

# Cross-Role Review

Read `docs/team/roles.md` and `docs/team/review-process.md` before reviewing.

## Review sequence

Evaluate the target from every role:

1. stakeholder — goals, budget assumptions, launch decision;
2. business analyst — customer value, process, metrics, business rules;
3. market analyst — demand, competitors, sources, prices, review trends;
4. liquidity business analyst — turnover, margin, seasonality, assortment risk;
5. system analyst — completeness, states, data, API, traceability;
6. platform architect — boundaries, security, operations, technical risks;
7. furniture designer — interior fit, ergonomics, materials, visual language;
8. furniture engineer — construction, loads, dimensions, safety, manufacturability;
9. sales consultant — offer clarity, objections, pricing, consultation flow;
10. UI/UX developer — usability, accessibility, responsive behavior;
11. backend developer — feasibility, integrity, authorization, audit;
12. QA engineer — testability, edge cases, acceptance and nonfunctional checks;
13. technical writer — terminology, links, versions, status and readability.

## Output

For each role provide decision, prioritized findings, checked sections, risks, and
the reviewed document version. Then provide:

- blocking findings;
- disagreements and decision owner;
- traceability gaps;
- aggregate status: `approved`, `approved-with-comments`, or `changes-requested`.

AI role reviews are recommendations until confirmed by accountable humans.
