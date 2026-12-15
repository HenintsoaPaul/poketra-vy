# EXP-001: View All Expenses

## User Story

As a **user**, 

I want to view my recorded expenses so that I can review my spending history.

## Business Rules

* All recorded expenses are displayed.

* Each expense must display its relevant information.

## Acceptance Criteria

### AC-001: 

Given that recorded expenses data exist, 

When the user opens the Expense List screen, 

Then all recorded expenses are displayed.

### AC-002: 

Given that expenses are displayed, 

When an expense is selected, 

Then its corresponding editing interface is opened.

### AC-003:

Given that expenses are displayed, 

Then each expense must display its relevant information:

* Category (icon)
* Amount formatted + currency
* Description (chunked if too long)
