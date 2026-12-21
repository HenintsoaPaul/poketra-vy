# CAT-004: Delete Category

## User Story

As a **user**, 

I want to delete an existing category so that I can remove categories that I no longer need.

## Business Rules

* Each category must have a delete action.
* Deleting a category must require user confirmation.
* The confirmation dialog must identify the category being deleted.
* The dialog must provide Cancel and Delete actions.
* Cancelling deletion must leave the category unchanged.
* Confirming deletion must remove the category from the category list.
* The application must provide feedback after successful deletion.

## Acceptance Criteria

### AC-001: 
Given an existing category, when the user selects its delete action, then a confirmation dialog must be displayed.

### AC-002: 
Given that the confirmation dialog is displayed, then it must identify the category being deleted and provide Cancel and Delete actions.

### AC-003: 
Given that the confirmation dialog is displayed, when the user selects Cancel, then the dialog must close and the category must remain unchanged.

### AC-004: 
Given that the confirmation dialog is displayed, when the user confirms deletion, then the category must be removed from the category list.

### AC-005: 
Given that a category is successfully deleted, then a success notification must be displayed.