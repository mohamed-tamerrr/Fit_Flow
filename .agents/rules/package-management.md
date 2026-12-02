---
trigger: model_decision
description: Apply these rules whenever discussing, adding, updating, or selecting Flutter/Dart dependencies and packages.
globs: "pubspec.yaml"
---

# Dependencies & Package Management

- **Dynamic Version Retrieval (No Hallucinations):** Never assume or guess package versions.

- Before instructing the user to add a new package to `pubspec.yaml`, you must perform a live web search (e.g., checking pub.dev) to retrieve and provide the absolute latest stable version number.

- **Modern Syntax:** Always assume a modern Flutter/Dart environment. Use the latest syntax and avoid deprecated methods from older package versions.