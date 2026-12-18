# Requirements Traceability Matrix (RTM)
Shows that every business need is covered by a functional requirement, a user story and a test, with nothing built that nobody asked for.

| Business Req | Objective | Functional Req | User Story | Test Case | Status |
|---|---|---|---|---|---|
| BR-01 Overall churn view | OBJ-1 | FR-01, FR-12 | US-01, US-10 | TC-01, TC-02, TC-12 | Covered |
| BR-02 Churn by segment | OBJ-2 | FR-03, FR-04, FR-05, FR-11 | US-02, US-03, US-09 | TC-03, TC-04, TC-05, TC-10 | Covered |
| BR-03 Why customers leave | OBJ-2 | FR-07 | US-04 | TC-06 | Covered |
| BR-04 Tickets vs churn | OBJ-2 | FR-06 | US-05 | TC-07 | Covered |
| BR-05 At-risk list | OBJ-3 | FR-09, FR-10 | US-06 | TC-08, TC-09 | Covered |
| BR-06 Monthly trend | OBJ-1 | FR-08 | US-08 | TC-11 | Covered |
| BR-07 Segment filters | OBJ-2 | FR-02 | US-07 | TC-13 | Covered |
| BR-08 PDF export | OBJ-1 | FR-13 | US-11 | TC-14 | Covered |

## Coverage check
- 8 business requirements, 13 functional requirements, 11 user stories, 14 test cases.
- Every BR maps to at least one FR, one story and one test: **no gaps**.
- Every FR traces back to a BR: **no orphan features** (no gold-plating).
- NFR-06 (accuracy) is verified by TC-01, TC-02 and TC-12.
