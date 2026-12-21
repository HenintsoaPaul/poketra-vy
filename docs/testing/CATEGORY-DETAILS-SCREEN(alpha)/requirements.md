# Category Details Screen

**Screen ID:** CAT-DET  
**Feature:** Category Details  
**Status:** Experimental – Draft

## CAT-DET-UI-001: Category Details Layout

**User Story**

As a user, I want to see the details of a category in one place so that I can understand its spending activity.

**UI Expectations**
- The screen must display the selected category's icon and name.
- The screen must display the number of expense records associated with the category.
- The screen must display the total expenses associated with the category.
- The screen must display the associated expenses grouped by month.
- Each expense must display its relevant information.

**Acceptance Criteria**
- AC-001: Given that a category is selected, when the user opens its details screen, then its icon and name must be displayed.
- AC-002: Then the number of associated expense records must be displayed.
- AC-003: Then the total expenses associated with the category must be displayed.
- AC-004: Then the associated expenses must be displayed in monthly groups.
- AC-005: Given that expenses exist across multiple months, then each month must have its own group.
- AC-006: Given that the user scrolls through the expense history, then all associated expenses must remain accessible.

---

## CAT-DET-FN-001: View Category Details

**User Story**

As a user, I want to access a category's details so that I can review its spending statistics and associated expenses.

**Business Rules**
- The details must correspond to the selected category.
- The number of records must represent the number of associated expense entries.
- The total expenses must represent the sum of the amounts of associated expense entries.
- Only expenses associated with the selected category must contribute to its statistics.

**Acceptance Criteria**
- AC-001: Given that a category has associated expenses, when its details are opened, then the displayed record count must match the number of associated expenses.
- AC-002: Given that a category has associated expenses, then the displayed total must equal the sum of their amounts.
- AC-003: Given that a category has no associated expenses, then its record count must be zero and its total must be zero.

---

## CAT-DET-FN-002: View Category Expenses Grouped by Month

**User Story**

As a user, I want to view the expenses associated with a category grouped by month so that I can review my spending history over time.

**Business Rules**
- Only expenses associated with the selected category must be displayed.
- Expenses must be grouped according to their expense date.
- Each month must be displayed as a separate group.
- Expenses must be assigned to the correct month based on their expense date.

**Acceptance Criteria**
- AC-001: Given that expenses exist across multiple months, when the category details are displayed, then expenses must be grouped by month.
- AC-002: Given that multiple expenses belong to the same month, then they must appear under the same monthly group.
- AC-003: Given that an expense belongs to another category, then it must not appear in the selected category's expense history.
