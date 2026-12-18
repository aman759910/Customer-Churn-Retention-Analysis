# Customer Churn & Retention Analytics (SQL + Power BI + full BA documentation)

A business-analyst portfolio project for a **fictional** subscription streaming company, **StreamNest**. It shows the whole BA workflow: understand the problem, document requirements, analyse the data, design the dashboard, and plan the testing.

- **Tools:** SQL (SQLite-compatible), Power BI, DAX, Markdown documentation
- **Type:** Personal practice project (fictional scenario, synthetic data)
- **Data:** 2,000 customers and 2,719 support tickets (see `data/`)

> The company, stakeholders and data are fictional. Stakeholder needs are written as realistic scenarios; they were not gathered from a real client.

## The business problem
593 of 2,000 customers (**29.7%**) cancelled, costing **₹270,107 a month** (28.5% of the revenue base). Leadership could not see who was leaving or why, and retention offers were sent to everyone.

## Key findings
- **Contract type:** monthly contracts churn at **43.7%**, annual at **8.6%**.
- **Tenure:** **52.6%** of customers leave in their first 6 months; **84.1%** of churners leave within 12 months.
- **Support tickets:** customers with 5+ tickets churn at **49.5%** versus **26.8%** with none.
- **Reasons:** poor service (33.1%) and price (29.2%) explain **62.2%** of churn.
- **Compounding risk:** monthly contract + 3+ tickets = **57.2%** churn.
- **Retention list:** **92** active customers score 4-5 on a transparent risk score (₹40,808 monthly revenue).

## BA documentation (`/docs`)
| Document | Purpose |
|---|---|
| [01_BRD.md](docs/01_BRD.md) | Business problem, objectives, scope, stakeholders, requirements, findings |
| [02_FRD.md](docs/02_FRD.md) | What the system must do: functional requirements, business rules, NFRs, use case |
| [03_user_stories.md](docs/03_user_stories.md) | 11 user stories with Given/When/Then acceptance criteria and MoSCoW priority |
| [04_traceability_matrix.md](docs/04_traceability_matrix.md) | Business need → requirement → story → test |
| [05_data_dictionary.md](docs/05_data_dictionary.md) | Every field, relationship and data quality rule |
| [06_dashboard_wireframe.md](docs/06_dashboard_wireframe.md) | Planned layout of both dashboard pages |
| [07_UAT_test_cases.md](docs/07_UAT_test_cases.md) | 14 test cases with expected results from the SQL |
| [08_insights_and_recommendations.md](docs/08_insights_and_recommendations.md) | One-page summary for the sponsor |

## Repository structure
```
data/        customers.csv, tickets.csv
sql/         analysis_queries.sql   (13 queries: quality checks, KPIs, segments, risk list)
powerbi/     dax_measures.txt       (columns, measures, expected test values)
docs/        BRD, FRD, user stories, RTM, data dictionary, wireframe, UAT, insights
BUILD_GUIDE.md   step-by-step Power BI build
Churn_Dashboard.pbix   the Power BI file (open in Power BI Desktop)
Churn_Dashboard.pdf    exported 2-page dashboard
images/          dashboard previews
```

## How to reproduce
1. Load the two CSVs into SQLite (or any SQL database) as tables `customers` and `tickets`.
2. Run `sql/analysis_queries.sql`. Check the five data-quality checks return 0.
3. Build the dashboard with `BUILD_GUIDE.md` and `powerbi/dax_measures.txt`.
4. Test against `docs/07_UAT_test_cases.md`.

## Limitations
- Synthetic data: patterns were designed into the dataset, so the findings illustrate the method and are not real-world results.
- The risk score is a simple rule-based scorecard, not a machine-learning model.
- Correlation is not causation: the analysis shows association between tickets and churn, not proof of cause.

## Dashboard (Power BI)
![Churn Overview page](images/dashboard_overview.png)
![Why They Leave and Who Is At Risk page](images/dashboard_risk.png)

Full PDF: [Churn_Dashboard.pdf](Churn_Dashboard.pdf)

`Churn_Dashboard.pbix` has two pages: **Churn Overview** (KPI cards, churn by contract, plan, tenure, monthly churn trend, 5 slicers) and **Why They Leave and Who Is At Risk** (reasons, ticket bands, age, payment, city, and an at-risk table of active customers scoring 4-5, sorted by score then tickets). Open it in Power BI Desktop; the CSVs are in `data/`.

## Build notes and learnings
- Power BI rounds half up, so 593/2000 = 29.65% shows as **29.7%**; Python/SQLite showed 29.6. Always reconcile tools and state the rounding rule.
- First data version had a fake December spike (churners dated after the data cut-off); fixed by censoring.
- Scope change: Signup Year slicer dropped (newer cohorts look better only because they had less time to churn).
- Requirement refined after build: the at-risk list shows all active customers scoring 4-5 (92), not a fixed top 10, because ties at score 5 make "top 10" arbitrary.
- Revenue figures use the thousands format ₹270,107.
- Fictional company and synthetic data; practice project, no real client.
