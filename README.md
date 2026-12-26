# Banking Transaction Management System (BTMS)
## QA / Database Testing Project

A portfolio project focused on validating the database layer of a Banking Transaction Management System.

## Project overview
BTMS covers customer management, accounts, financial transactions, transaction categories, fees, branches, and employees.

## Testing scope
The original test plan covers:
- INSERT and UPDATE operations, with SELECT queries for validation
- Primary-key and foreign-key integrity
- Mandatory fields, unique values, CHECK and ENUM constraints
- Trigger-driven account-balance and fee behavior
- Deposits, withdrawals, transfers, bill payments, and daily limits

Out of scope: front-end UI, APIs/service-layer testing, reporting dashboards, DELETE workflows, and production database testing.

## Repository structure
```text
.
├── database/
│   └── schema_from_brd.sql
├── docs/
│   └── PROJECT-DOCUMENTATION.md
├── test-cases/
│   └── README.md
└── README.md
```

## Planned coverage and execution status
The Test Plan estimates **60 test cases** across six functional requirements and cross-requirement/non-functional coverage. This is a planning estimate, not evidence of execution.

The available Test Closure Report is marked **Draft** and states **Testing Not Closed** because executed test results, execution evidence, a defect register, retest outcomes, and exit-criteria approval were not available. No pass rate or defect totals are claimed.

## Database setup
The schema script is based on the supplied BRD and targets MySQL syntax. Review it against the exact MySQL version and project requirements before execution. Business rules such as balance updates, transfer atomicity, daily limits, and automatic fees require additional trigger/transaction logic and are not fully implemented by table DDL alone.

## Team
- Test Team Lead: Ziad Elsayed
- QA Team: Mohamed Adel, Nesreen, Aya, Toqa

## Next improvements
- Add detailed test cases with preconditions, SQL steps, expected/actual results, and status.
- Add trigger scripts and controlled test data.
- Attach execution evidence and defect reports.
- Update the closure report after verified execution.

---
**Portfolio reminder:** This is a public repository. Review teammate names and project documents before sharing it.
