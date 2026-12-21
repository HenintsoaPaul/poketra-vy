# EXP-004: Edit an Expense

## User Story

As a **user**, 

I want to edit an existing expense so that I can correct or update its information.

## Business Rules

* Selecting an expense opens its editing interface with correct data.
* Changes must be persisted after confirmation.
* The updated expense must be reflected in the expense list.
* Editing an expense must not create a duplicate record.
* Cancelled changes must not be persisted.

## Acceptance Criteria

### AC-001: 

Given an existing expense, When the user selects it, Then its current information is loaded into the editing interface.

### AC-002: 

Given that the user modifies an expense, When the changes are saved, Then the updated information is persisted.

### AC-003: 

Given that an expense is successfully updated, When the user returns to the list, Then the updated information is displayed.

### AC-004: 

Given that the user cancels editing, Then the original expense information remains unchanged.
