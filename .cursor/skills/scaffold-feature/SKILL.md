---
name: scaffold-feature
description: Scaffolds a new Flutter feature using Clean Architecture, feature-first structure, Riverpod providers, and GetIt DI registration. Use when the user says "create feature [name]" or "add feature [name]".
---

# Scaffold Feature

## Trigger

Apply this skill when the user asks to create or add a feature, especially with phrases like:
- `create feature <name>`
- `add feature <name>`

## Think First (Mandatory Questions)

Before generating any files, ask all of these questions and wait for answers:

1. Does this feature need remote data, local data, or both?
2. Does it have params (Family provider) or is it parameterless?
3. Does it need pagination?
4. Does it touch any existing shared entity?

If answers are incomplete, ask follow-up questions before scaffolding.

## Guardrails

- Follow Clean Architecture layers: presentation -> domain -> data (dependency direction points inward).
- Use feature-first structure under `lib/features/<name>/`.
- Never generate UI before the domain layer is complete.
- Generate boilerplate only. Put `TODO:` markers in every method body and do not implement business logic.
- Keep naming consistent with snake_case file names and feature-based class names.
- **Localization**: Any user-visible `Text` / labels / hints on generated pages must use `AppLocalizations.of(context)!` and new keys must be added to `lib/l10n/app_en.arb` (then run `flutter gen-l10n`). Do not leave hardcoded English strings in `presentation/pages/` or `presentation/widgets/`.

## Scaffold Steps

1. Normalize feature name:
   - Input: user-provided feature name
   - Derive:
     - `feature_snake`: snake_case (for paths/files)
     - `FeaturePascal`: PascalCase (for class/type names)

2. Create directory tree:

```text
lib/features/{name}/
├── data/datasources/{name}_remote_datasource.dart
├── data/datasources/{name}_local_datasource.dart  (skip if local not needed)
├── data/models/{name}_model.dart
├── data/repositories/{name}_repository_impl.dart
├── domain/entities/{name}.dart
├── domain/repositories/{name}_repository.dart
├── domain/usecases/get_{name}.dart
├── presentation/providers/{name}_provider.dart
├── presentation/pages/{name}_page.dart
└── presentation/widgets/  (empty, add as needed)
```

3. Register dependencies in `injection_container.dart`.

4. Ensure repository implementation starts with this checklist comment:

```dart
// [ ] Remote datasource wired
// [ ] Local cache wired
// [ ] Network check handled
// [ ] Error mapping complete
```

## File Boilerplate Requirements

Generate all required files with compilable placeholders where possible. Every method body must contain `TODO:` and either:
- `throw UnimplementedError();`, or
- a temporary placeholder return with a `TODO:` comment.

Prefer this minimal contract per layer:

- **Domain entity**: immutable class with basic fields relevant to feature identity.
- **Domain repository interface**: abstract class with `Future<Either<Failure, ...>>` signatures.
- **Use case**: class that depends on repository and delegates call.
- **Data model**: extends/bridges entity mapping with `fromJson`, `toJson`, and `toEntity` placeholders.
- **Data sources**: abstract + implementation, with TODO methods.
- **Repository implementation**: implements domain repository, includes checklist comment, TODO methods, and dependency constructor.
- **Provider**: Riverpod providers for use case + notifier/async notifier, using family if params required.
- **Page**: minimal `ConsumerWidget`/`ConsumerStatefulWidget` placeholder that watches provider and shows loading/error/data shells with TODO text.

## Execution Order (Strict)

1. Create domain files first:
   - entity
   - repository interface
   - use case
2. Then create data files:
   - model
   - datasource(s)
   - repository implementation
3. Then create presentation files:
   - provider
   - page
   - widgets directory
4. Finally update `injection_container.dart`.

Do not start step 3 until step 1 is complete.

## Pagination and Params Rules

- If params are required, use Riverpod family providers and define a params type (or primitive param) with TODO docs.
- If pagination is required, include TODO placeholders for:
  - next page key
  - load more method
  - merge strategy
- If pagination is not required, avoid pagination-specific APIs.

## Shared Entity Rule

If the feature touches an existing shared entity:
- Reuse the shared entity instead of creating a duplicate.
- Add TODO comments where mapping/adaptation is needed.
- Explicitly list reused entity in the generated summary.

## Output Requirements

When done, provide:
- List of created files
- List of modified files (including `injection_container.dart`)
- Any intentionally skipped file (for example local datasource if not needed)
- Outstanding TODO hotspots (short list)

