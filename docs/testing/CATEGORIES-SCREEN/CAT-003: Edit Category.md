# CAT-003: Edit Category

## User Story

As a **user**, 

I want to edit an existing category so that I can update its name or icon when necessary.

## Business Rules

* Each category must have an edit action.
* The editing interface must load the current category information.
* Both name and icon must remain mandatory.
* Leading and trailing whitespace must be automatically removed before validation and storage.
* Category names must not consist only of whitespace.
* All characters are allowed in category names.
* No maximum category name length is defined.
* Category names must remain unique, regardless of letter casing.
* Uniqueness must be checked against the trimmed category name.
* A category must be allowed to retain its own name without being considered a duplicate.
* Successful modifications must be reflected in the category list.
* The list must maintain alphabetical ordering after modifications.
* The application must provide feedback after successful modification.

## Acceptance Criteria

### AC-001: 
Given an existing category, when the user selects its edit action, then the editing interface must display its current name and icon.

### AC-002: 
Given that the user modifies the category name, when the changes are saved, then the updated name must be displayed in the category list.

### AC-003: 
Given that the user modifies the category icon, when the changes are saved, then the updated icon must be displayed in the category list.

### AC-004: 
Given that the user successfully renames a category, then it must appear at its correct alphabetical position.

### AC-005: 
Given that the user enters an empty or whitespace-only name, when attempting to save, then the modification must be prevented.

### AC-006: 
Given that the user attempts to remove the category icon, then the modification must be prevented.

### AC-007: 
Given that the user attempts to rename a category using the name of another existing category, regardless of letter casing or leading/
trailing whitespace, then the modification must be prevented.

### AC-008: 
Given that the user saves a category without changing its name, then the application must not treat its existing name as a duplicate.

### AC-009: 
Given that the user enters leading or trailing whitespace in the category name, when changes are saved, then the stored and displayed 
name must not contain that whitespace.

### AC-010: 
Given that the user cancels editing, then the original category information must remain unchanged.

### AC-011: 
Given that a category is successfully updated, then a success notification must be displayed.

### AC-012: 
Given that the user enters special characters, numbers, or internal spaces in a valid category name, then the name must be accepted.