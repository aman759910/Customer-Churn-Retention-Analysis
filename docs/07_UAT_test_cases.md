# User Acceptance Test (UAT) Cases
Expected results come from the SQL analysis (`sql/analysis_queries.sql`). Actual results are filled in after the dashboard is built.

| ID | Requirement | Steps | Expected result | Actual | Pass/Fail |
|---|---|---|---|---|---|
| TC-01 | FR-01 / US-01 | Open page 1 with no filters | Total 2,000; churned 593; churn rate 29.7%; revenue lost ₹270,107 | | |
| TC-02 | FR-01 / NFR-06 | Compare KPI cards with SQL Q1 | All four values identical | | |
| TC-03 | FR-03 / US-02 | View churn by contract type | Monthly 43.7%; Annual 8.6% | | |
| TC-04 | FR-04 / US-03 | View churn by tenure band | 0-6: 52.6%; 7-12: 35.9%; 13-24: 16.0%; 25+: 2.3%; shown in that order | | |
| TC-05 | FR-05 | View churn by plan | Basic 33.4%; Standard 27.6%; Premium 25.7% | | |
| TC-06 | FR-07 / US-04 | View churn reasons | Poor customer service first: 196 customers, ₹90,304 | | |
| TC-07 | FR-06 / US-05 | View churn by ticket band | 0: 26.8%; 1-2: 27.4%; 3-4: 38.2%; 5+: 49.5%; customers with 0 tickets included (649) | | |
| TC-08 | FR-09 / US-06 | Open the At-Risk table | 92 rows (score 4-5), all active customers, sorted by score then tickets | | |
| TC-09 | FR-10 / US-06 | Check scores | Customer C1517 (Monthly, 1 month tenure, 7 tickets) scores 5; 92 active customers score 4 or 5 | | |
| TC-10 | FR-11 / US-09 | View page 2 breakdowns | Net Banking 38.4%; Kolkata 35.8%; age 18-25 34.2% | | |
| TC-11 | FR-08 / US-08 | View monthly trend | One point per month, March 2023 to November 2025; no spike in December 2025 | | |
| TC-12 | FR-12 / US-10 | Run the 5 quality checks | Each returns 0 issues | | |
| TC-13 | FR-02 / US-07 | Select Contract = Annual | Churn rate card shows 8.6%; all page-1 visuals update; clearing the slicer restores 29.7% | | |
| TC-14 | FR-13 / US-11 | Export to PDF | 2-page PDF, all visuals visible, nothing cut off | | |

## Negative / edge tests
| ID | Scenario | Expected |
|---|---|---|
| TC-N1 | Apply slicers that return no rows | Cards show blank or 0 and do not display errors or divide-by-zero |
| TC-N2 | Customer with no tickets | Counted in the "0 tickets" band, not dropped |
| TC-N3 | Two slicers together (Annual + Premium) | Both filters apply; clearing one keeps the other |

## Defect log (template)
| Defect ID | Test | Description | Severity | Status |
|---|---|---|---|---|
| | | | | |

## UAT sign-off
Tester: ____________ Date: ________ Result: Pass / Fail
