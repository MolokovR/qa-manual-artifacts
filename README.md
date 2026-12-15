# QA Manual Testing, API & SQL Portfolio Artifacts

Comprehensive manual QA documentation, test design artifacts, bug reports with Chrome DevTools & `axe-core` evidence, REST API test suite (Postman), and SQL validation queries based on **ISTQB Foundation Level v4.0** and **ISO/IEC/IEEE 29119-3** standards.

## Repository Structure

```text
├── 01-test-plan-and-checklists/
│   ├── test-plan-saucedemo.md        # One-Page Test Plan (Scope, Entry/Exit Criteria, Risks)
│   └── checklist-saucedemo.md        # Risk-based Smoke & Regression checklist (standard_user vs problem_user)
├── 02-test-cases/
│   └── test-cases-saucedemo.md       # Detailed test cases (EP, BVA, Decision Table, Positive Flow)
├── 03-bug-reports/
│   ├── BUG-001-accessibility-login-page.md     # WCAG 2.2 audit defect (axe-core logs)
│   ├── BUG-002-checkout-last-name-blocked.md   # Blocker defect on Checkout form (problem_user)
│   ├── BUG-003-catalog-add-remove-buttons.md   # Major defect on catalog cart buttons
│   └── BUG-004-product-card-id-mismatch.md     # Major defect on product card ID shift & ITEM NOT FOUND
├── 04-api-and-sql/
│   ├── rest-api-qa-suite.postman_collection.json # Automated REST API CRUD & 404 tests in Postman
│   ├── saucedemo_store.db                        # Local SQLite database for QA data validation
│   └── sql-practice-saucedemo.sql                # SQL queries (WHERE, ORDER BY, INNER/LEFT JOIN, GROUP BY, HAVING)
└── templates/                        # Reusable ISTQB v4.0 documentation templates & QA guide
```

## Key Highlights

- **Exploratory & Functional Testing:** Discovered and documented 4 reproducible defects (including 1 `Blocker` and 3 `Major` issues) on `https://saucedemo.com` with Chrome DevTools element selectors and `axe-core` logs.
- **Test Design:** Applied Equivalence Partitioning (EP), Boundary Value Analysis (BVA), and Decision Table techniques.
- **API & SQL Validation:** Built a 6-request automated Postman collection (`10/10 assertions passed`) and verified relational database integrity using multi-table `JOIN`, `GROUP BY`, and `HAVING` queries.
