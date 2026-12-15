# CAT-006: Preserve Expenses When Deleting a Category

## User Story

As a **user**, 

I want my expenses to remain available when I delete their associated category so that deleting a category does not result in financial data loss.

## Business Rules

* Deleting a category must not delete expenses associated with it.
* Expenses previously associated with a deleted category must remain accessible.
* Expenses referencing a deleted category must display their category as "unknown".
* The original expense information must remain unchanged except for its category representation.
* The unknown category representation must remain consistent after application restart.

## Acceptance Criteria

### AC-001: 
Given that a category is associated with one or more expenses, when the user confirms its deletion, then the associated expenses must remain stored.

### AC-002: 
Given that a category has been deleted, then expenses previously associated with it must display their category as "unknown".

### AC-003: 
Given that a category has been deleted, then the amounts, dates, descriptions, and other expense information must remain unchanged.

### AC-004: 
Given that a category has been deleted, when the application is restarted, then the affected expenses must remain accessible with their category displayed as "unknown".
