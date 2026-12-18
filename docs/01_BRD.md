# Business Requirements Document (BRD)
## Customer Churn & Retention Analytics Dashboard

| Field | Detail |
|---|---|
| Project | Customer Churn & Retention Analytics Dashboard |
| Company | StreamNest (a **fictional** subscription video-streaming company) |
| Prepared by | Aman, Business Analyst (personal practice project) |
| Version / Date | 1.0 / December 2026 |
| Status | Approved for build (simulated sign-off) |

> **Disclaimer.** StreamNest, its stakeholders and its data are fictional and were created for a portfolio project. Stakeholder needs were written as realistic scenarios. They were **not** gathered in real interviews with a real client.

---

## 1. Executive Summary
StreamNest has 2,000 subscribers in the analysed period. **593 (29.7%) have cancelled**, which removes **₹270,107 of monthly recurring revenue (28.5% of the ₹947,500 revenue base)**. Leadership cannot currently see *who* is leaving or *why*. Reports are built by hand in Excel once a quarter, so by the time the numbers arrive, the customers are already gone.

This project delivers an interactive dashboard and a documented SQL analysis that show churn by segment, reason and support experience, and that list active customers who are most likely to leave, so the Customer Success team can act early.

## 2. Business Problem
- Churn is high but not understood. Nobody can say which customer groups leave most.
- Cancellation reasons are captured but never analysed alongside support history.
- Retention offers are sent to everyone, which wastes budget instead of targeting the customers at risk.
- Reporting is manual, quarterly and inconsistent between teams.

## 3. Business Objectives (SMART)
| ID | Objective | Measure of success |
|---|---|---|
| OBJ-1 | Give one trusted view of churn | Single dashboard replaces the manual quarterly Excel report |
| OBJ-2 | Identify the highest-churn segments | Top 3 churn drivers identified and ranked within the first release |
| OBJ-3 | Enable targeted retention | A ranked list of at-risk active customers available to Customer Success |
| OBJ-4 | Reduce churn (proposed target) | Churn rate from 29.7% towards 25% within 2 quarters of acting on insights *(target proposed by BA for sponsor to confirm)* |

## 4. Scope
**In scope**
- Analysis of customer, plan, contract, tenure, demographic and support-ticket data
- A SQL analysis script and a 2-page Power BI dashboard
- A rule-based churn-risk score for active customers
- Documentation: BRD, FRD, user stories, traceability matrix, data dictionary, wireframe, UAT cases

**Out of scope**
- A machine-learning churn prediction model (a possible Phase 2)
- Sending retention campaigns or integrating with the CRM
- Real-time or live data feeds (this release uses a monthly data extract)
- Payment or billing system changes

## 5. Stakeholders *(fictional)*
| Stakeholder | Role | Interest | Influence |
|---|---|---|---|
| Head of Customer Success | **Project sponsor** | Wants churn down, needs the at-risk list | High |
| Marketing Manager | Primary user | Designs retention offers, needs segment insight | High |
| Support Team Lead | Primary user | Wants to know whether ticket volume drives churn | Medium |
| Finance Analyst | Secondary user | Needs revenue-lost figures to match finance reports | Medium |
| Product Manager | Secondary user | Wants cancellation reasons to guide the roadmap | Medium |
| BI / Data Team | Delivery | Owns the data extract and refresh | Medium |

## 6. Current State (AS-IS) and Future State (TO-BE)
**AS-IS:** Data team exports customer and ticket files, an analyst joins them in Excel each quarter, builds pivot tables and emails a static report. Takes about a week. Cannot be filtered. Numbers differ between teams.

**TO-BE:** Monthly data extract is validated by SQL quality checks, loaded into Power BI, and the sponsor opens one interactive dashboard. At-risk customers are listed by score for outreach.

## 7. Business Requirements
| ID | Requirement | Priority | Objective |
|---|---|---|---|
| BR-01 | The business must see overall churn: customers, churned customers, churn rate and monthly revenue lost | Must | OBJ-1 |
| BR-02 | The business must see churn broken down by contract, plan, tenure, age group, city and payment method | Must | OBJ-2 |
| BR-03 | The business must see why customers leave, with the revenue each reason costs | Must | OBJ-2 |
| BR-04 | The business must be able to test whether support-ticket volume relates to churn | Must | OBJ-2 |
| BR-05 | The business must receive a ranked list of active customers at highest risk of leaving | Must | OBJ-3 |
| BR-06 | The business should see the churn trend month by month | Should | OBJ-1 |
| BR-07 | The business should be able to filter all views by customer segment | Should | OBJ-2 |
| BR-08 | The business could export a PDF snapshot for leadership meetings | Could | OBJ-1 |

## 8. Key Findings from the Analysis (inputs to the requirements)
All figures come from `sql/analysis_queries.sql` run on `data/customers.csv` and `data/tickets.csv`.

| # | Finding | Evidence |
|---|---|---|
| 1 | **Contract type is the strongest driver.** Monthly-contract customers churn at 43.7% versus 8.6% on annual contracts. Monthly customers make up 88.4% of all churners. | Q2 |
| 2 | **The first year is the danger zone.** 52.6% of customers with 0 to 6 months' tenure churn. After 25 months only 2.3% do. 84.1% of all churners leave within 12 months. | Q5 |
| 3 | **Heavy support use signals risk.** Customers with 5+ tickets churn at 49.5%, versus 26.8% for customers with no tickets. | Q4 |
| 4 | **Service and price are the main stated reasons.** Poor customer service (33.1%) and price too high (29.2%) account for 62.2% of churn. Poor service alone cost ₹90,304 of monthly revenue. | Q7 |
| 5 | **Risk compounds.** Monthly-contract customers with 3+ tickets churn at 57.2%; annual customers with 0 to 2 tickets churn at only 7.1%. | Q8 |
| 6 | **Smaller effects.** Basic plan churns more (33.4%) than Premium (25.7%). Net-banking payers churn at 38.4% versus 25.7% for credit card. Ages 18 to 25 churn at 34.2% versus 21.6% for 46+. | Q3, Q6 |
| 7 | **92 active customers score 4 or 5 out of 5 on the risk score**, carrying ₹40,808 of monthly revenue. This is the first retention target list. | Q12 |

> **Analyst caveat.** The 2025 signup cohort shows 16.1% churn against about 36% for earlier cohorts. This is **not** an improvement. These customers have simply had less time to churn. Cohorts must be compared at the same tenure, not by calendar year.

## 9. Recommendations
1. Offer monthly-contract customers a discounted annual plan in their first 6 months.
2. Trigger proactive outreach when a customer raises a third support ticket.
3. Review the support process for repeat contacts, since service quality is the top reason for leaving.
4. Test a price-sensitive "lite" offer for customers who cite price.
5. Use the at-risk list for a pilot campaign and measure the result against a control group.

## 10. Assumptions, Constraints and Risks
| Type | Item |
|---|---|
| Assumption | The monthly data extract is complete and customer IDs are unique |
| Assumption | `churn_reason` is captured at cancellation and is reliable |
| Constraint | Dataset is synthetic and small (2,000 customers), so results are illustrative |
| Constraint | Power BI Desktop (free) is the delivery tool |
| Risk | Self-reported reasons may not show the real cause. Mitigation: read them next to ticket data |
| Risk | The rule-based risk score is simple. Mitigation: documented, transparent weights; ML is Phase 2 |
| Risk | Customer data is personal. Mitigation: only anonymous IDs are used, no names or contact details |

## 11. Success Criteria and Acceptance
- Dashboard totals reconcile with the SQL results (2,000 customers, 593 churned, 29.7%).
- All Must requirements pass UAT (see `07_UAT_test_cases.md`).
- Sponsor can answer "who is leaving and why" in under 5 minutes without help.

## 12. Sign-off *(simulated)*
| Name (fictional) | Role | Status |
|---|---|---|
| Head of Customer Success | Sponsor | Approved |
| Marketing Manager | User representative | Approved |
