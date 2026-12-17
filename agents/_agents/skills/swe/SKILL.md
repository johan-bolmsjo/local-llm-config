---
name: swe
description: "Software development and testing methodologies: software components responsibilities, API semantics, naming, purity, testing, and dependencies. Follow these rules when writing or editing source code and tests, or when creating design documents influenced by implementation considerations, such as architecture or design documents for software components."
---

# Source code documentation style guide

- Use Go's API comment style: lead with the name of the function or type it applies to.
- Comment on the current design, not its history.
- Don't refer to external documents or task instructions in comments.

# Software development methodologies

- Don't abbreviate function or type names.
- Use consistent naming of functions, types and variables.
- Use the minimum scope possible for function, type and variable definitions.
- Use pure functions and immutable data definitions when appropriate.
- Consider the responsibilities of software components and strive for natural API semantics.
- Avoid duplication of code and data.
- Avoid inline magic constants: name constants to provide context.

# Unit testing methodologies

- Group tests by the functionality being tested.
- Keep tests focused to a single property.
- Use data tables for testing the same logic with multiple inputs.
- Minimize the number of tests needed to achieve test coverage.
- Comment each test function, explaining its purpose.
- When adding a test specifically for a bug fix, make sure it fails without the fix in place.

# Integration testing methodologies

- Only create integration tests when the functionality is not testable with unit tests.
- All unit testing methodology also applies to integration tests.

# External package dependencies

- Never install or upgrade packages without explicit permission.
