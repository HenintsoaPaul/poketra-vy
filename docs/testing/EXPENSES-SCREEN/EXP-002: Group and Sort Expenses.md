# EXP-002: Group and Sort Expenses

## User Story

As a **user**, 

I want my expenses grouped by day and sorted chronologically so that I can easily review my spending history.

## Business Rules

* Expenses must be grouped according to their expense date.
* Date groups must be ordered newest first.
* Expenses within each group must be ordered newest first.

## Acceptance Criteria

### AC-001: 

Given expenses recorded on different dates, When the list is displayed, Then date groups are ordered from newest to oldest.

### AC-002: 

Given multiple expenses belonging to the same date, When the list is displayed, Then expenses in the same date are ordered from newest to oldest.

### AC-003: 

Given multiple expenses belonging to the same date, Then they must appear under the same date group.
