# CAT-002: Create Category

## User Story

As a **user**, 

I want to create a category by selecting an icon and entering a name so that I can organize my expenses according to my needs.

## Business Rules

* The user must select an icon from the available icon collection.
* The user must provide a category name.
* Both name and icon are mandatory.
* Leading and trailing whitespace must be automatically removed from category names before validation and storage.
* Category names must not consist only of whitespace.
* All characters are allowed in category names.
* No maximum category name length is defined.
* Category names must be unique, regardless of letter casing.
* Uniqueness must be checked against the trimmed category name.
* A successfully created category must be placed at its correct alphabetical position.
* The application must provide feedback after successful creation.

## Acceptance Criteria

### AC-001: 

Given that the Categories screen is displayed, when the user selects an icon, then the selected icon must be visually identifiable.

### AC-002: 

Given that the user enters a valid category name and selects an icon, when the user submits the creation form, then a new category must be 
created.
### AC-003: 

Given that a category is successfully created, then it must appear at its correct alphabetical position in the list.

### AC-004: 

Given that a category is successfully created, then a success notification (Snackbar) must be displayed.

### AC-005: 

Given that the category name is empty or contains only whitespace, when the user attempts to create the category, then creation must be 
prevented and appropriate feedback displayed.

### AC-006: 

Given that no icon has been selected, when the user attempts to create the category, then creation must be prevented and appropriate 
feedback displayed.

### AC-007: 

Given that a category with the same name already exists, regardless of letter casing or leading/trailing whitespace, when the user 
attempts to create another category with that name, then creation must be prevented.

### AC-008: 

Given that the user enters a category name containing special characters, numbers, or internal spaces, when the user submits valid 
information, then the category must be accepted.

### AC-009: 

Given that the user enters leading or trailing whitespace in a category name, when the category is successfully created, then the 
stored and displayed name must not contain that whitespace.