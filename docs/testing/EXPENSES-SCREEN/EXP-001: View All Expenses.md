# EXP-001: View All Expenses

## User Story

As a **user**, 

I want to view my recorded expenses so that I can review my spending history.

## Business Rules

* All recorded expenses are displayed.
* Each expense must display its relevant information.
* Empty expense list shows a corresponding message.
* Long expense descriptions are chunked using "..." at end if it more than 1 line.

## Acceptance Criteria

### AC-001: 

Given that recorded expenses data exist, When the user opens the Expense List screen, Then all recorded expenses are displayed.

### AC-002: 

Given that expenses are displayed, When an expense is selected, Then its corresponding editing interface is opened.

### AC-003:

Given that expenses are displayed, Then each expense must display its relevant information:

* Category (icon)
* Amount formatted + currency
* Description (chunked if too long)

### AC-004:

Given that no expense data has been recorded yet, When the user opens the Expense List screen, Then show the "EmptyExpenseList" with the corresponding message.

### AC-005:

Given that one or more expenses with long descriptions(more than 1 line) exist, When the user opens the Expense List screen, Then all recorded expenses are displayed, and long descriptions are chunking using "..." with it reaches the end of line so it doesn't overlap with the amount and currency informations.
