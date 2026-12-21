# Testing

The goal of this file is to document the testing artifacts of 'Poketra-Vy' project.

Those artifacts are grouped by screen > user story > acceptance criteria > test cases

## Templates

### User Story template


```markdown

# EXP-001

## User Story: View All Expenses

As a **user**, 

I want to view my recorded expenses so that I can review my spending history.

## Business Rules

* All recorded expenses are displayed.

* Each expense must display its relevant information:

    * Category (icon + summary)
    * Amount (formatted + currency)
    * Datetime (optional)

## Acceptance Criteria

### AC-001: 

Given that recorded expenses data exist, 

When the user opens the Expense List screen, 

Then all recorded expenses are displayed.

### AC-002: 

Given that expenses are displayed, 

When an expense is selected, 

Then its corresponding editing interface is opened.

```