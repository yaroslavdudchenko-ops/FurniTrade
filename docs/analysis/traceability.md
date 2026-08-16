---
title: Матрица трассировки SiteTrade MVP
version: 0.1.0
status: in-review
updated: 2026-08-16
owners:
  - system-analyst
  - qa-engineer
reviewers:
  - business-analyst
  - technical-writer
---

# Матрица трассировки SiteTrade MVP

| Бизнес-требование | Требования продукта | User Stories | Use Cases | FS |
|---|---|---|---|---|
| BR-001 | FR-001–005, FR-014 | US-001–011 | UC-01–03 | 5–9 |
| BR-002 | Правила каталога | US-002–003 | UC-02, UC-05 | 6, 11 |
| BR-003 | FR-002 | US-006–008 | UC-02 | 8 |
| BR-004 | FR-015, FR-017 | US-008, US-011 | UC-03, UC-07 | 8–9, 13 |
| BR-005 | FR-016–017 | US-001, US-010 | UC-03 | 3, 9 |
| BR-006 | FR-004 | US-010–011 | UC-03 | 9 |
| BR-007 | FR-019 | US-012–013 | UC-07 | 13 |
| BR-008 | FR-010, FR-018 | US-015 | UC-06 | 12 |
| BR-009 | FR-008, FR-010, FR-019 | US-013–017 | UC-05–09 | 10–15 |
| BR-010 | FR-007, FR-011–012 | US-009, US-016 | UC-08 | 14 |
| BR-011 | FR-013 | US-018 | — | 16 |
| BR-012 | FR-015–018 | US-007–011 | UC-02–03 | 8–9, 12 |
| BR-013 | NFR-008, open legal decisions | US-008, US-010 | UC-03 | 4, 8–9 |

## Покрытие нефункциональных требований

| NFR | Реализация FS | Проверка |
|---|---|---|
| NFR-001 | §18 API performance | integration/load test |
| NFR-002 | §7, §18 search performance | search load test |
| NFR-003 | §18 availability | monitoring/SLO review |
| NFR-004 | §7, §17–18 accessibility | axe + manual keyboard/screen reader |
| NFR-005 | §10, §18 security | security test and config review |
| NFR-006 | §18 backup | restore drill |
| NFR-007 | §15 audit retention | retention test/config review |
| NFR-008 | §9, §15–16 data minimization | privacy review |
| NFR-009 | §17 integration isolation | fault injection |
| NFR-010 | §14 and P1 adapter policy | contract/integration test in P1 |

## Правило обновления

Новое обязательное требование не принимается в реализацию без ссылки хотя бы на
одну User Story/Use Case или техническое обоснование, раздел FS и способ проверки.
Удаление требования требует обновить все связанные артефакты и CHANGELOG.
