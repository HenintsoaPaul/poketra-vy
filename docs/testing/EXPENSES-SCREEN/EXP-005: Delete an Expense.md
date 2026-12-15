# EXP-005: Delete an Expense

## User Story

As a **user**, 

I want to delete an expense so that I can remove records that I no longer want to keep.

## Business Rules

* An expense can be deleted using the swipe interaction.

* Deletion requires user confirmation.

* Cancelling deletion must preserve the original expense.

* Confirmed deletion must remove the expense from the list and local persistence.

## Acceptance Criteria

### AC-001: 

Given an existing expense, when the user performs the delete swipe interaction, then a confirmation prompt is displayed.

### AC-002: 

Given that the confirmation prompt is displayed, when the user confirms deletion, then the expense is removed from the list.

### AC-003: 

Given that the confirmation prompt is displayed, when the user cancels deletion, then the expense remains in the list.

### AC-004: 

Given that an expense is deleted, when the application is restarted, then the deleted expense is no longer displayed.