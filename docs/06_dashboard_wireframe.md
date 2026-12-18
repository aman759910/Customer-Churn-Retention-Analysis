# Dashboard Wireframe
Wireframes agreed before building, so users approve the layout first.

## Page 1: Churn Overview
```
┌──────────────────────────────────────────────────────────────────────────┐
│ StreamNest: Customer Churn Overview                    [Plan ▾][Contract ▾]│
├──────────────┬──────────────┬──────────────┬──────────────┬──────────────┤
│ Total        │ Churned      │ Churn Rate   │ Revenue Lost │              │
│ Customers    │ Customers    │ %            │ per Month ₹  │  (4 KPI      │
│ 2,000        │ 593          │ 29.7%        │ 270,107     │   cards)     │
├──────────────┴──────────────┼──────────────┴──────────────┴──────────────┤
│ Churn Rate by Contract Type │ Churn Rate by Tenure Band                   │
│ (bar)                       │ (column, ordered 0-6 → 25+)                 │
├─────────────────────────────┼─────────────────────────────────────────────┤
│ Churn Rate by Plan (bar)    │ Churned Customers per Month (line)          │
└─────────────────────────────┴─────────────────────────────────────────────┘
Headline text: "Monthly contracts churn 5x more than annual (43.7% vs 8.6%)"
```

## Page 2: Why They Leave and Who Is At Risk
```
┌──────────────────────────────────────────────────────────────────────────┐
│ Why Customers Leave and Who To Contact                                    │
├─────────────────────────────┬────────────────────────────────────────────┤
│ Churn Reasons: customers +  │ Churn Rate by Support-Ticket Band           │
│ revenue lost (bar)          │ (column: 0 / 1-2 / 3-4 / 5+)                │
├─────────────────────────────┼────────────────────────────────────────────┤
│ Churn by Age / City /       │ At-Risk Active Customers (score 4-5)        │
│ Payment Method (bars)       │ ID | Plan | Contract | Tenure | Tickets |   │
│                             │ Risk Score                                  │
└─────────────────────────────┴────────────────────────────────────────────┘
```

## Design rules
- Left-to-right, top-to-bottom: summary first, detail below.
- One colour for churn (dark red/orange) and one neutral for context; avoid red-green pairs.
- Every visual has a title; percentages show 1 decimal place; currency shows ₹.
- Slicers sit in the right-hand column of page 1 and filter every page-1 visual (page 2 shows the full population).
