---
name: documentation-lifecycle
title: Documentation Lifecycle Skill
description: Updates and rechecks SiteTrade Markdown documentation with semantic versions, evidence, links, and changelog entries. Use when documentation is created, updated, versioned, audited, or explicitly rechecked.
version: 1.0.0
status: approved
updated: 2026-08-16
owners:
  - technical-writer
---

# Documentation Lifecycle

## Workflow

1. Read `docs/policies/documentation.md`, the target documents, and `CHANGELOG.md`.
2. Identify the request, affected decisions, owners, facts, links, and dependencies.
3. Recheck time-sensitive claims against primary sources when applicable; record
   source and access date. Do not present unverified assumptions as facts.
4. Edit only Markdown documentation unless implementation changes were requested.
5. Update each changed document's SemVer:
   - MAJOR for incompatible meaning;
   - MINOR for additive requirements or sections;
   - PATCH for corrections without changed obligations.
6. Set the real review date and appropriate status.
7. Update cross-links, `docs/README.md`, and root `CHANGELOG.md`.
8. Invoke `cross-role-review` when review is requested or meaning changed.
9. Report versions changed, evidence checked, review result, and open decisions.

## Validation

Run `powershell -File scripts/validate-docs.ps1`. Fix every error before
reporting completion.

## Restrictions

- Never bump only the date.
- Never silently replace an approved decision.
- Never mark a document approved without the designated owner decision.
- Keep unresolved conflicts visible.
