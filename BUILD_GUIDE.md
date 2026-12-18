# Build Guide: Power BI Dashboard (about 60-90 minutes)

You need **Power BI Desktop** (free from the Microsoft Store). Keep `docs/06_dashboard_wireframe.md` open as your blueprint.

## 1. Load the data
1. Home → **Get data → Text/CSV** → choose `data/customers.csv` → **Load**.
2. Repeat for `data/tickets.csv`.
3. Open **Model view**. Drag `customers[customer_id]` onto `tickets[customer_id]`. Confirm: one-to-many, single direction.

## 2. Add the calculated columns and measures
Open `powerbi/dax_measures.txt`. For each item under "Calculated columns", select the **customers** table → **New column** and paste it. For each under "Measures", use **New measure**.
Then in Data view select `Ticket Band` → **Column tools → Sort by column → Ticket Band Sort**. Do the same for `Tenure Band`.

## 3. Check the numbers BEFORE making visuals
Drop the measures into a Card and compare with the expected values at the bottom of the DAX file (2,000 / 593 / 29.7% / 270,107). If they differ, fix the model first.

## 4. Page 1: Churn Overview
| Visual | Fields |
|---|---|
| 4 Cards | Total Customers, Churned Customers, Churn Rate %, Revenue Lost |
| Clustered bar | Axis: contract_type, Values: Churn Rate % |
| Clustered column | Axis: Tenure Band, Values: Churn Rate % |
| Clustered bar | Axis: plan, Values: Churn Rate % |
| Line chart | Axis: Churn Month, Values: Churned Customers |
| Slicers | plan, contract_type, city, age_group, payment_method |

## 5. Page 2: Why They Leave and Who Is At Risk
| Visual | Fields |
|---|---|
| Bar chart | Axis: churn_reason, Values: Churned Customers (tooltip: Revenue Lost). Filter out blank reasons |
| Column chart | Axis: Ticket Band, Values: Churn Rate % |
| Bars (3) | age_group, city, payment_method vs Churn Rate % |
| Table | customer_id, plan, contract_type, tenure_months, Ticket Count, Risk Score. Filter: churned = No; **Top N = 10 by Risk Score**; sort Risk Score descending |

## 6. Polish
- Rename every visual title in plain English; format Churn Rate % as 0.0%.
- Add a headline text box per page ("Monthly contracts churn 5x more than annual").
- Use one accent colour for churn. Avoid red/green pairs.
- Slicers sit on page 1 only; page 2 shows the full population (optional improvement: View → Sync slicers).

## 7. Test and export
Run the test cases in `docs/07_UAT_test_cases.md`, fill the "Actual" column, then **File → Export → PDF**.

## 8. Publish
Save as `Churn_Dashboard.pbix`, add it and the PDF to the repository, and add a screenshot to the README.
