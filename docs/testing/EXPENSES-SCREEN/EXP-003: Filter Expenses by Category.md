# EXP-003: Filter Expenses by Category

## User Story

As a **user**, 

I want to filter my expenses by category so that I can focus on specific types of spending.

## Business Rules

* Available category filters must reflect the configured categories.
* Applying a category filter must display only matching expenses.
* Filtering must not modify or delete expense records.
* Empty result state due to filtering does not indicate that the entire expense list is empty.

## Acceptance Criteria

### AC-001: 

Given that categories exist, When the user views the Expense List screen, Then the available category filter chips are displayed.

### AC-002: 

Given that expenses belong to different categories, When the user selects a category, Then only expenses belonging to that category are displayed.

### AC-003: 

Given that a category is selected, When the user selects the **all**-categories option, Then expenses from all categories are displayed.

### AC-004: 

Given that no expenses belong to the selected category, Then an appropriate empty result state is displayed.
