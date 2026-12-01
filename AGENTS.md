# AGENTS.md

## Project Overview

Taskly is a Flutter task-management app. The project is also a learning project for practicing Flutter, Riverpod, and Firebase through a real application.

Current focus:
- Completing the authentication flow using Firebase Authentication.
- Building the Taskly task-management interface.
- Implementing task creation and persistence using Cloud Firestore.
- Keeping the existing Repository Pattern with Riverpod.
- Later stages will cover Firebase Storage, Messaging, Analytics, and Crashlytics.

## How to Work

- Work incrementally. Make the smallest useful change that completes the current request.
- Follow the existing project structure and naming conventions. Inspect the relevant files before changing them.
- Do not create extra layers, folders, classes, or abstractions unless they solve a real need in the current task.
- Do not rewrite working code or change unrelated files.
- Preserve existing behavior unless the task explicitly asks to change it.
- When a requirement is unclear and affects the implementation, ask one focused question instead of guessing.
- Do not ask for permission before running `flutter analyze` or relevant tests.


## Architecture and Responsibilities

Use the existing Repository Pattern with Riverpod.

- **Screens / Widgets:** Handle presentation, user input, form validation, navigation, and UI feedback such as SnackBars.
- **Controllers:** Coordinate application actions and manage asynchronous state with Riverpod. They should not contain presentation styling.
- **Repositories:** Encapsulate Firebase or API access and data operations. Screens should not call Firebase services directly.
- Keep data models and serialization logic in the model/data layer, not inside UI widgets.
- Keep Firebase document mapping, such as converting Firestore documents into models, outside the presentation layer.
- **Providers:** Expose repositories and application state to the parts of the app that need them.
- **Core theme:** Keep shared colors and app-wide theme configuration in `core/theme`.
- **Shared widgets:** Reuse existing widgets when they genuinely represent repeated UI, such as the authentication header and text field.

Do not add a new abstraction merely to hide a normal Riverpod interaction. Keep responsibilities clear without overengineering.

## State Management

- Use the existing Riverpod setup and providers.
- Keep asynchronous loading, success, and error state in the appropriate controller/provider.
- Avoid duplicating the same state or fetching the same data independently in multiple screens when a shared provider can serve them.
- Do not move UI-only concerns, such as colors or widget decoration, into controllers.

## Firebase and Authentication

- Keep Firebase Authentication operations inside the authentication repository.
- Let the existing authentication state stream and `AuthGate` control whether the user sees the login screen or the authenticated area.
- Do not introduce a second authentication guard or a routing package unless a specific requirement justifies it.
- Firebase SDK handles ID-token refresh automatically. Do not add manual token storage or refresh logic unless the task explicitly requires a separate demonstration or backend integration.
- Never log, commit, or expose passwords, Firebase tokens, API keys, or other credentials.
- Map Firebase errors to the project's `AuthException` or the appropriate project-level exception; do not expose raw technical errors directly to users.

## UI and Design

- Keep the interface consistent with the existing `AppTheme` and `AppColors`.
- Prefer the existing shared authentication widgets over duplicating their implementation.
- Keep screens responsive and usable with the on-screen keyboard; use scrolling where forms may overflow.
- Avoid hard-coded styling when the shared theme already provides the same styling.
- Do not present mock data as persisted application data. Make the distinction clear until the real data source is implemented.
- When a task requests UI design, look for relevant human-designed Figma references before implementing.
- Follow the selected reference while adapting it to the project's existing theme and functionality.
- Do not invent a completely new visual direction without approval.
- Do not claim to have inspected a Figma design unless an actual reference was accessed.

## Code Quality

- Use clear, descriptive names and follow Dart/Flutter conventions.
- Dispose `TextEditingController` and other owned resources appropriately.
- Keep methods focused and avoid unnecessary comments or speculative TODOs.
- Do not add dependencies unless the task needs them.
- After a change, run `flutter analyze` when practical and address issues introduced by that change.
- Do not claim that code was tested unless the relevant check was actually run.


## Collaboration and Learning

- Explain changes briefly and clearly when working with the project owner.
- Prefer step-by-step implementation over replacing large parts of the project at once.
- Do not provide or apply a full solution beyond the requested scope.
- Preserve the owner's opportunity to implement and understand the work; explain unfamiliar Firebase or Riverpod code when it is introduced.

## UI/UX Implementation Rules

- Inspect existing screens and widgets before creating new components.
- Reuse existing design patterns and components whenever appropriate.
- Keep Bottom Sheets compact and proportional to their content.
- Use selectable chips or segmented options for small sets of mutually exclusive choices when appropriate.
- Avoid asking users to enter values that the application can generate automatically.
- Handle keyboard visibility and scrolling in forms.
- Provide appropriate loading, disabled, success, and error states for asynchronous actions.
- Do not put business logic, data models, serialization, or Firebase operations inside UI widgets.

## Firestore Rules

- Keep Firestore operations inside the appropriate repository.
- Use the existing repository and provider structure instead of creating duplicate access paths.
- Associate user-owned documents with the authenticated user's UID.
- Do not assume that client-side filtering provides security; access must also be protected by Firestore Security Rules.
- Keep Firestore document serialization inside the model or data layer.
- Do not change the existing Firestore collection/document structure without explaining why the change is necessary.

## Testing Rules

- Add tests for important business logic and data conversion when applicable.
- Test successful operations and failure cases.
- Use mocks or fakes for Firebase-dependent tests where appropriate.
- Do not introduce testing dependencies unless needed.
- Run relevant tests and flutter analyze after implementation.
- Report which tests and checks were actually executed and their results.
