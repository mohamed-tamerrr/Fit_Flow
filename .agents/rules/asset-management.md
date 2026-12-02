---
trigger: glob
description: Flutter asset management, code generation, and type-safe asset references.
globs: "**/*.dart, pubspec.yaml"
---

# Asset Management

- **Type-Safe Assets:** We use code generation for assets. Before adding or referencing an asset, inspect the project structure (e.g., `pubspec.yaml`) to identify the existing asset generation package (like `flutter_gen`).

- **Follow the Pattern:** Strictly use the generated classes (e.g., `Assets.images.logo.path`) instead of raw string paths.

- **Missing Generator Protocol:** If no asset generator is found in the project, stop and ask the user which generator they prefer. Once the user answers, automatically append the chosen package to this markdown file under this section.