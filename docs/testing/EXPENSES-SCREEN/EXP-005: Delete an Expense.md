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

### AC-005: Incomplete swipe gesture

Given an existing expense,

When the user performs a swipe gesture without completing the delete interaction,

Then the expense must remain in the list and no deletion confirmation prompt must be displayed.

### AC-006: Prevent overlapping confirmation dialogs

Given that a deletion confirmation prompt is already displayed for an expense,

When the user attempts to initiate another deletion on a different expense,

Then another confirmation prompt must not be displayed while the current prompt is active.

### AC-007: Display the correct expense details in the confirmation prompt

Given multiple existing expenses,

When the user initiates deletion of a specific expense,

Then the confirmation prompt must display the details of the selected expense,

And those details must correspond to the expense targeted by the deletion action.