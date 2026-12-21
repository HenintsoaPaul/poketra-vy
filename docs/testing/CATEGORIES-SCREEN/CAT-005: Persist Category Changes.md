# CAT-005: Persist Category Changes

## User Story

As a **user**, 

I want my category modifications to be saved locally so that I do not lose my changes when I close or restart the application.

## Business Rules

* Category creation, modification, and deletion must be persisted in local storage.
* The category list must reflect persisted data.
* Failed persistence operations must not be presented as successful operations.

## Acceptance Criteria

### AC-001: 
Given that a category is successfully created, when the application is restarted, then the category must still exist.

### AC-002: 
Given that a category is successfully modified, when the application is restarted, then its updated information must still be 
available.

### AC-003: 
Given that a category is successfully deleted, when the application is restarted, then the deleted category must remain absent.
