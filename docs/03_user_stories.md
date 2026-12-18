# User Stories and Acceptance Criteria
Customer Churn & Retention Analytics Dashboard. *Fictional scenario, personal portfolio project.*

Format: **As a** [role], **I want** [capability], **so that** [benefit]. Acceptance criteria use Given / When / Then.
Priority uses MoSCoW (Must / Should / Could). Estimates are story points (Fibonacci).

---
### US-01 View headline churn numbers  | Must | 2 pts | Traces: BR-01, FR-01
**As the** Head of Customer Success, **I want** to see total customers, churned customers, churn rate and monthly revenue lost on one screen, **so that** I understand the size of the problem in seconds.
- **Given** the dashboard is open with no filters, **when** the overview page loads, **then** it shows 2,000 customers, 593 churned, 29.7% churn rate and ₹270,107 revenue lost.
- **Given** a slicer is applied, **when** the page refreshes, **then** all four cards recalculate for that segment.

### US-02 Compare churn by contract type  | Must | 2 pts | Traces: BR-02, FR-03
**As a** Marketing Manager, **I want** to compare churn between monthly and annual contracts, **so that** I can design a campaign to move customers to annual plans.
- **Given** no filters, **when** I view the contract chart, **then** Monthly shows 43.7% and Annual shows 8.6%.
- **Given** the chart, **when** I hover a bar, **then** I see customers, churned customers and churn rate.

### US-03 See churn by tenure  | Must | 3 pts | Traces: BR-02, FR-04
**As a** Marketing Manager, **I want** churn by how long customers have been subscribed, **so that** I know when to run retention offers.
- **Given** no filters, **when** I view the tenure chart, **then** bands appear in order 0-6, 7-12, 13-24, 25+ months with 52.6%, 35.9%, 16.0% and 2.3%.

### US-04 Understand why customers leave  | Must | 3 pts | Traces: BR-03, FR-07
**As a** Product Manager, **I want** churn reasons ranked with the revenue each costs, **so that** I can prioritise fixes.
- **Given** no filters, **when** I view the reasons chart, **then** "Poor customer service" is first with 196 customers and ₹90,304 monthly revenue lost.
- **Given** the chart, **when** I filter to Plan = Premium, **then** the reasons update for that plan only.

### US-05 Test whether support tickets relate to churn  | Must | 3 pts | Traces: BR-04, FR-06
**As the** Support Team Lead, **I want** churn rate by number of tickets raised, **so that** I can judge whether repeat contacts predict cancellation.
- **Given** no filters, **when** I view the ticket chart, **then** bands show 26.8% (0), 27.4% (1-2), 38.2% (3-4) and 49.5% (5+).
- **Given** a customer with no tickets, **when** the chart is calculated, **then** that customer is counted in the "0 tickets" band, not dropped.

### US-06 Get a list of at-risk customers  | Must | 5 pts | Traces: BR-05, FR-09, FR-10
**As a** Customer Success Manager, **I want** a ranked list of active customers most likely to leave, **so that** I can contact them before they cancel.
- **Given** the At-Risk table, **when** it loads, **then** it shows only active customers, sorted by risk score highest first (then tickets), listing all active customers with a score of 4 or 5 (92).
- **Given** a monthly-contract customer with 3+ tickets and 6 or fewer months' tenure, **when** the score is calculated, **then** it equals 5.
- **Given** the whole customer base, **when** I count active customers scoring 4 or 5, **then** the result is 92.

### US-07 Filter everything by segment  | Should | 3 pts | Traces: BR-07, FR-02
**As a** Marketing Manager, **I want** slicers for plan, contract, city, age group, payment method and signup year, **so that** I can focus on the group I am targeting.
- **Given** I select Contract = Annual, **when** the dashboard refreshes, **then** the churn rate card shows 8.6% and every visual reflects Annual customers only.
- **Given** two slicers are applied together, **when** I clear one, **then** the other stays applied.

### US-08 See the churn trend  | Should | 2 pts | Traces: BR-06, FR-08
**As the** Head of Customer Success, **I want** churned customers per month, **so that** I can see whether things are getting better or worse.
- **Given** no filters, **when** I view the trend, **then** it shows one point per month from March 2023 to November 2025.

### US-09 Explore demographic and payment patterns  | Should | 2 pts | Traces: BR-02, FR-11
**As a** Marketing Manager, **I want** churn by age group, city and payment method, **so that** I can spot unexpected hotspots.
- **Given** page 2, **when** it loads, **then** Net Banking shows 38.4%, Kolkata 35.8% and age group 18-25 shows 34.2%.

### US-10 Trust the numbers  | Must | 3 pts | Traces: FR-12, NFR-06
**As a** Finance Analyst, **I want** the data quality checks to pass before the dashboard is refreshed, **so that** I can trust the totals.
- **Given** a new data extract, **when** the five quality checks run, **then** each returns 0 issues.
- **Given** any check returns more than 0, **then** the refresh is stopped and the issue is logged.

### US-11 Share a snapshot  | Could | 1 pt | Traces: BR-08, FR-13
**As the** Head of Customer Success, **I want** to export the dashboard to PDF, **so that** I can share it in a leadership meeting.
- **Given** the finished report, **when** I choose Export to PDF, **then** a 2-page PDF is produced with all visuals visible.

---
## Backlog summary
| Priority | Stories | Points |
|---|---|---|
| Must | US-01, 02, 03, 04, 05, 06, 10 | 21 |
| Should | US-07, 08, 09 | 7 |
| Could | US-11 | 1 |
| **Total** | **11 stories** | **29** |

**Definition of Done:** acceptance criteria pass in UAT, numbers reconcile with SQL, visuals have titles, and documentation is updated.
