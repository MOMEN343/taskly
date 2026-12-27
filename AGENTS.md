# AGENTS.md

## 1. Project Objective

Build the Flutter application using clean, maintainable, scalable, and professional code.

The project must follow strict separation of concerns.

**Core rule: UI contains UI only, nothing else.**

Do not sacrifice the project's architecture or coding standards for faster implementation.

---

## 2. Architecture and Folder Structure

Each feature should contain:

- `presentation/`
- `data/`

A `domain/` folder is optional and should only be introduced when there is a real architectural need.

### Presentation structure

Organize presentation responsibilities as follows:

- `pages/`: Connect providers and controllers to screens. Handle state subscriptions and pass data and callbacks to the UI.
- `screens/`: Compose the screen's UI. Must not contain business logic, state management, or data access.
- `widgets/`: Reusable UI components. Must remain presentation-only.
- `controllers/`: Handle application behavior and state changes.
- `providers/`: Expose controllers and required dependencies.
- `managers/`: Centralize fixed values and configuration.

Do not create unnecessary layers, folders, classes, or abstractions.

Do not create empty files or placeholder architecture without a real purpose.

---

## 3. Strict UI Rules

Screens and widgets are responsible for presentation only.

Never put the following inside screens or widgets:

- Business logic.
- Application state management.
- Provider subscriptions or access (`ref.watch`, `ref.read`, etc.).
- Firebase or API calls.
- Repository access.
- Data fetching or persistence.
- Navigation decisions or application flow logic.
- Conditional logic that belongs to controllers or pages.
- Layout calculations or measurements.
- Dynamic calculations used to determine UI dimensions.
- Hardcoded user data.
- Hardcoded design values.

Screens should receive the required data and callbacks through their constructors.

Widgets should display the supplied data and invoke the supplied callbacks.

Do not make screens responsible for deciding what happens next.

### Layout restrictions

Avoid putting layout calculations inside widgets, including:

- `LayoutBuilder` calculations.
- Calculating available screen height or width.
- Multiplying available dimensions by factors.
- Calculating widget sizes dynamically inside the UI.
- Arithmetic expressions used to derive design dimensions.

Fixed design dimensions must come from managers.

Do not move UI calculations into a manager merely to hide unnecessary responsive logic. Use straightforward, predefined dimensions whenever appropriate.

---

## 4. Pages and State Management

Pages are the integration layer between application logic and UI.

A Page may:

- Read providers.
- Watch application state.
- Connect controller methods to UI callbacks.
- Transform application state into presentation data when appropriate.
- Pass data and callbacks to a Screen.

A Screen must not access providers directly.

Do not create a controller or provider when the feature does not need state or behavior.

Use Riverpod consistently with the existing project architecture.

---

## 5. Managers and Centralized Configuration

Every fixed UI value must be centralized in an appropriate manager.

Never scatter fixed values throughout screens and widgets.

Centralize at least:

### Dimensions
- Widths and heights.
- Padding and margins.
- Spacing.
- Border radii.
- Icon sizes.
- Image sizes.
- Card dimensions.
- Elevations and shadows.
- Border widths.
- Other fixed layout values.

### Colors
- Primary and secondary colors.
- Background colors.
- Text colors.
- Border colors.
- Overlay colors.
- Opacity values.

### Text and strings
- All fixed UI text.
- Labels and button titles.
- Section titles.
- Hints and messages.
- Text templates and formatting where appropriate.

### Text styles
- Font families.
- Font sizes.
- Font weights.
- Text colors.
- Decorations.
- Line heights and letter spacing.

### Other configuration
- Durations and animation timings.
- Button styles.
- Icon definitions and asset paths.
- Fixed UI configuration.
- Other reusable design properties.

Use the existing shared `core/managers` and feature-specific managers appropriately.

Do not duplicate shared values across features.

If two applications use the same value or configuration, place it in `core` rather than maintaining duplicate copies.

Keep feature-specific values inside their respective feature.

---

## 6. Hardcoded Values and Magic Numbers

No magic numbers or unexplained literal values inside UI code.

Examples of prohibited patterns:

```dart
const SizedBox(height: 16);

BorderRadius.circular(12);

fontSize: 14;

Icon(Icons.search, size: 20);

height: availableHeight * 0.8;

radius: avatarSize / 2;
```

Use named constants from managers instead.

Do not replace one magic number with another indirectly calculated value.

Avoid unnecessary arithmetic inside widgets, even when the operands come from managers.

---

## 7. Data and Dynamic Content

Never hardcode dynamic data inside UI widgets.

Examples include:

- User names.
- Profile images.
- Points and balances.
- Order details.
- Product information.
- Ratings.
- Dynamic lists.
- API or Firebase data.

Pass dynamic values from the appropriate Page or application layer.

Do not put user-specific or dynamic data inside static string managers.

Keep the distinction clear:

- Fixed UI labels belong in string managers.
- Dynamic values come from the application data layer.
- Presentation formatting should be handled outside pure UI widgets.

---

## 8. Reusability and Separation

Before creating a new widget, manager, provider, or utility:

1. Inspect the existing project.
2. Check whether an equivalent implementation already exists.
3. Reuse existing shared components when appropriate.
4. Extend existing managers instead of creating duplicate ones.
5. Extract a widget only when it provides meaningful separation or reuse.

Do not combine independent screen sections into one large widget or file.

Do not split every minor visual element into a separate file without a good reason.

Maintain a reasonable balance between modularity and simplicity.

---

## 9. Error Handling and Code Quality

- Handle expected failures appropriately.
- Avoid silently swallowing errors.
- Keep error handling in the correct architectural layer.
- Avoid unnecessary try/catch blocks in presentation code.
- Use clear, descriptive names.
- Follow Dart and Flutter conventions.
- Keep constructors explicit and dependencies clear.
- Avoid unnecessary comments that merely repeat the code.
- Remove unused imports, variables, and code.
- Do not introduce unnecessary dependencies.

---

## 10. Existing Project Compatibility

Before changing code:

1. Inspect the relevant files.
2. Understand the existing architecture.
3. Identify existing managers, widgets, providers, and assets.
4. Follow the established naming conventions.
5. Preserve existing functionality unless the task explicitly requires changing it.

Do not invent asset paths, filenames, APIs, providers, or classes.

Do not assume an asset exists without checking the project.

Do not duplicate existing functionality.

Do not rewrite unrelated files.

---

## 11. Implementation Workflow

For every task:

1. Understand the requested feature and its design reference.
2. Inspect the existing project structure and relevant source files.
3. Identify which files need to be created or modified.
4. Separate fixed configuration, dynamic data, UI, and behavior.
5. Implement the feature using the established architecture.
6. Verify that all fixed UI values are centralized.
7. Verify that screens and widgets contain presentation only.
8. Run `flutter analyze`.
9. Run relevant tests when available.
10. Fix issues introduced by the changes.

Do not claim implementation is complete without checking the result.

Do not provide speculative code as if it were verified.

---

## 12. AI Agent Behavior

The agent must:

- Follow these rules strictly.
- Inspect existing code before proposing replacements.
- Make focused changes related to the requested task.
- Preserve existing project architecture and conventions.
- Explain which files were created or modified.
- Provide complete, consistent code when implementation is requested.
- Run analysis and relevant tests without asking for permission.
- Report actual errors and verification results honestly.

The agent must not:

- Ignore project rules for convenience.
- introduce business logic into UI widgets.
- Put providers inside screens.
- Scatter fixed values across UI code.
- Invent missing requirements or assets.
- Perform unrelated refactoring.
- Rewrite entire files unnecessarily.
- Create unnecessary abstractions or architecture.
- Ask the user to repeat information already provided.
- Claim that code works without verification.

When a requirement is unclear, ask only the essential clarification before making assumptions.

---

## 13. Priority Rule

When a proposed implementation conflicts with these instructions, these instructions take priority unless the user explicitly changes them.

**Remember:**

- UI contains UI only.
- Pages connect state and UI.
- Controllers handle behavior.
- Data layers handle data access.
- Managers centralize fixed configuration.
- Dynamic data must be passed into the UI.
- Shared code belongs in `core`.
- Feature-specific code belongs in its feature.

**Do not compromise these principles.**