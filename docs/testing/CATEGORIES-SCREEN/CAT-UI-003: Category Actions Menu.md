# CAT-UI-003: Category Actions Menu

## User Story

As a **user**, 

I want to browse the available category icons in a scrollable selection area so that I can select the icon I want.

## Business Rules

* Available icons must be displayed in a grid.
* The icon selection area must initially display approximately 2.5 rows.
* The icon selection area must support vertical scrolling.
* The selected icon must be visually distinguishable.

## Acceptance Criteria

### AC-001: 
Given that a category is displayed, when the user selects its three-dot icon, then the edit and delete actions must become visible.

### AC-002: 
Given that the actions menu is visible, then the user must be able to select Edit.

### AC-003: 
Given that the actions menu is visible, then the user must be able to select Delete.

### AC-004: 
Given that the actions menu is visible, when the user dismisses it, then the edit and delete actions must no longer be visible.