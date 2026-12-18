# Data Dictionary
All data is **synthetic** (generated with a fixed random seed for a fictional company). Files are in `/data`.

## customers.csv: 2,000 rows, one per customer
| Column | Type | Description | Allowed values / example |
|---|---|---|---|
| customer_id | Text (PK) | Unique anonymous customer ID | C1000 to C2999 |
| signup_date | Date | Date the customer subscribed | 2023-01-03 to 2025-10-23 |
| plan | Text | Subscription plan | Basic (₹299), Standard (₹499), Premium (₹799) |
| contract_type | Text | Billing commitment | Monthly, Annual |
| city | Text | Customer city | Bengaluru, Mumbai, Delhi, Hyderabad, Chennai, Pune, Kolkata, Ranchi |
| age_group | Text | Age band | 18-25, 26-35, 36-45, 46+ |
| payment_method | Text | How the customer pays | UPI, Credit Card, Debit Card, Net Banking |
| monthly_charge | Integer | Monthly fee in ₹, set by plan | 299 / 499 / 799 |
| tenure_months | Integer | Months subscribed until churn or until the data cut-off (Dec 2025) | 1 or more |
| churned | Text | Whether the customer has cancelled | Yes / No |
| churn_date | Date | Cancellation date. **Blank for active customers.** | 2023-03-07 to 2025-11-30 |
| churn_reason | Text | Stated cancellation reason. **Blank for active customers.** | Poor customer service, Price too high, Found better competitor offer, Not using the service, Technical issues |

## tickets.csv: 2,719 rows, one per support ticket
| Column | Type | Description | Allowed values / example |
|---|---|---|---|
| ticket_id | Text (PK) | Unique ticket ID | T5001 |
| customer_id | Text (FK) | Links to customers.customer_id | C1001 |
| ticket_date | Date | Date raised | 2023 to 2025 |
| category | Text | Ticket type | Billing, Technical, Service Quality, Account, Other |
| status | Text | Ticket status | Resolved, Open |

## Relationship
`customers (1) ──< tickets (many)` on `customer_id`. Customers with no tickets are valid (649 of 2,000).

## Data quality rules
| # | Rule | Result |
|---|---|---|
| 1 | customer_id is unique | 0 duplicates |
| 2 | Every ticket links to a customer | 0 orphans |
| 3 | Churned = Yes always has a churn_date | 0 exceptions |
| 4 | Churned = No never has a churn_reason | 0 exceptions |
| 5 | tenure_months is greater than 0 | 0 exceptions |

## Derived fields (created in SQL / DAX, not stored)
| Field | Logic |
|---|---|
| Ticket count | Count of rows in tickets per customer (0 if none) |
| Ticket band | 0 / 1-2 / 3-4 / 5+ |
| Tenure band | 0-6 / 7-12 / 13-24 / 25+ months |
| Risk score | Monthly contract = 2, 3+ tickets = 2, tenure 6 months or less = 1 (max 5), active customers only |

## Known limitations
- Synthetic data: patterns were designed in, so results illustrate the method and are not real-world findings.
- Tenure for active customers is measured to a December 2025 cut-off; recent signups have had less time to churn.
