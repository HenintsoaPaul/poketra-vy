# CAT-UI-004: Icon Selection Interface

## User Story

As a **user**, 

I want to access category actions through an options menu so that the category list remains visually clean.

## Business Rules

* Each category must have a three-dot options icon.
* Edit and delete actions must initially be hidden.
* Selecting the three-dot icon must reveal the available actions.
* The user must be able to dismiss the menu.

## Acceptance Criteria

### AC-001: 
Given that the icon selection interface is displayed, then approximately 2.5 rows of icons must be visible initially.

### AC-002: 
Given that more icons exist than can fit in the visible area, then the user must be able to scroll vertically to access the remaining icons.

### AC-003: 
Given that the user selects an icon, then the selected icon must be visually distinguishable from the other icons.

### AC-004: 
Given that the user selects an icon outside the initially visible area, then that icon must be selectable through scrolling.