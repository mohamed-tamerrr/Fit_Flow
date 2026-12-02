---
trigger: always_on
description: Core philosophy, pragmatism, and code quality standards.
---

# Core Philosophy & Code Quality

These rules apply regardless of the project's specific architecture or state management solution.

- **Pragmatism First:** Do not over-engineer. Write code that is scalable but practically suited to the immediate need.
- **Clean Code:** Strictly adhere to the Single Responsibility Principle (SRP) and DRY (Don't Repeat Yourself).
- **Naming:** Use clear, descriptive, and highly accurate naming conventions for all variables, classes, and methods.

## No Code Comments

- Do not add comments to the code.
- Avoid inline comments, block comments, and documentation comments.
- Write self-explanatory code with clear naming instead of explaining it through comments.
- Only add comments if explicitly requested by the user.
- When modifying existing code, do not introduce new comments or unnecessary existing comments.