# Functional Requirements Document (FRD)
## Customer Churn & Retention Analytics Dashboard
Version 1.0, December 2026. Prepared by Aman. *Fictional scenario for a portfolio project.*

The BRD says **what the business needs**. This document says **what the system must do** to meet it.

## 1. System Overview
Two CSV extracts (customers, tickets) are validated with SQL, loaded into Power BI as a star-style model, and shown on a 2-page dashboard.

```
customers.csv ─┐
               ├─► SQL quality checks ─► Power BI model (DAX) ─► Dashboard (2 pages) ─► PDF export
tickets.csv  ──┘
```

## 2. Functional Requirements
| ID | Requirement | Traces to | Priority |
|---|---|---|---|
| FR-01 | The overview page shall show four KPI cards: Total Customers, Churned Customers, Churn Rate %, Monthly Revenue Lost | BR-01 | Must |
| FR-02 | The dashboard shall provide slicers for Plan, Contract Type, City, Age Group, and Payment Method (Signup Year was dropped during the build: a cohort-by-year comparison misleads because newer signups have had less time to churn), and every page-1 visual shall respond to them | BR-07 | Should |
| FR-03 | The system shall show Churn Rate % by Contract Type as a bar chart | BR-02 | Must |
| FR-04 | The system shall show Churn Rate % by Tenure Band (0-6, 7-12, 13-24, 25+ months) as a column chart in that order | BR-02 | Must |
| FR-05 | The system shall show Churn Rate % by Plan | BR-02 | Must |
| FR-06 | The system shall show Churn Rate % by Support-Ticket Band (0, 1-2, 3-4, 5+) | BR-04 | Must |
| FR-07 | The system shall show churned customers and monthly revenue lost by Churn Reason | BR-03 | Must |
| FR-08 | The system shall show churned customers per month as a line chart | BR-06 | Should |
| FR-09 | The system shall show a table of active customers with a risk score of 4 or 5 (92), sorted by score then tickets, with ID, plan, contract, tenure, tickets and score | BR-05 | Must |
| FR-10 | The system shall calculate the risk score as: Monthly contract = 2 points, 3+ tickets = 2 points, tenure 6 months or less = 1 point (maximum 5), for active customers only | BR-05 | Must |
| FR-11 | Age Group, City and Payment Method churn views shall be available on page 2 | BR-02 | Should |
| FR-12 | Data quality checks (duplicate IDs, orphan tickets, churned customers without a date, retained customers with a reason, non-positive tenure) shall return zero issues before each refresh | BR-01 | Must |
| FR-13 | The report shall be exportable to PDF | BR-08 | Could |

## 3. Business Rules
| ID | Rule |
|---|---|
| RULE-01 | A customer is **churned** when `churned = "Yes"`. Active customers have no churn date and no churn reason. |
| RULE-02 | **Churn Rate %** = Churned Customers ÷ Total Customers (in the current filter context). |
| RULE-03 | **Monthly Revenue Lost** = sum of `monthly_charge` for churned customers. |
| RULE-04 | A customer with no tickets counts as **0 tickets**, never excluded. |
| RULE-05 | Tenure bands are 0-6, 7-12, 13-24 and 25+ months. |
| RULE-06 | Churn rate on a total row is recalculated, never averaged from rows. |

## 4. Non-Functional Requirements
| ID | Category | Requirement |
|---|---|---|
| NFR-01 | Performance | Each page loads and responds to a slicer click in under 3 seconds |
| NFR-02 | Usability | One headline message per page, readable on a 1080p screen; no more than 6 visuals per page |
| NFR-03 | Accessibility | Colours must not rely on red/green alone; every chart has a title and axis labels |
| NFR-04 | Data privacy | Only anonymous customer IDs are used; no names, phone numbers or emails |
| NFR-05 | Maintainability | All measures are documented in `powerbi/dax_measures.txt`; SQL is commented |
| NFR-06 | Accuracy | Dashboard totals must reconcile exactly with the SQL results |

## 5. Data Requirements
See `05_data_dictionary.md`. Two tables, one relationship: `customers[customer_id]` (one) to `tickets[customer_id]` (many), single direction.

## 6. User Interface Requirements
See `06_dashboard_wireframe.md`.

## 7. Use Case: Identify customers to contact this month
| Item | Detail |
|---|---|
| Actor | Customer Success Manager |
| Precondition | Latest monthly extract has been loaded and passed quality checks |
| Main flow | 1. Opens the dashboard. 2. Reads the churn KPIs. 3. Filters Contract Type = Monthly. 4. Opens the At-Risk table. 5. Selects the top customers by score. 6. Exports or notes the IDs for outreach. |
| Alternate flow | If the table is empty after filtering, the manager clears filters and tries again |
| Postcondition | Manager has a prioritised contact list |

## 8. Assumptions and Dependencies
- Data refresh is manual and monthly in this release.
- Power BI Desktop is available to users, or the PDF export is shared.
