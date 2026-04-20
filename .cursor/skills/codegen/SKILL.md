---
name: codegen
description: Runs Dart/Flutter code generation with build_runner for Freezed, JsonSerializable, and Riverpod annotations, validates generated outputs, and reminds to run flutter gen-l10n after ARB edits. Use when generated files are missing, stale, or after adding new @freezed, @JsonSerializable, or codegen-style @riverpod annotations.
---

# Codegen

## Trigger

Apply this skill any time:
- A `.freezed.dart` or `.g.dart` file is missing
- Generated files look stale
- A new Freezed/JsonSerializable class is added

For **localization** (`lib/l10n/app_en.arb` changes), run `flutter gen-l10n` (separate from `build_runner`) and commit updated `lib/l10n/app_localizations*.dart` outputs.

## Command

Run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Rules

- Always run codegen after:
  - Adding `@freezed`
  - Adding `@JsonSerializable`
  - Adding new `@riverpod` annotation (when using codegen style)
- Never manually edit `.freezed.dart` or `.g.dart` files
- Never commit with missing generated files
- If `build_runner` errors, check:
  1. Circular imports
  2. Missing part directive: `part '{filename}.freezed.dart';`
  3. Conflicting generated files from old runs

## Validate After Running

Run:

```bash
grep -r "part of" lib/ --include="*.freezed.dart" | wc -l
```

Expected:
- Count matches number of `@freezed` classes

## Completion Checklist

- Build runner command succeeds without errors
- Required generated files exist for all annotated classes
- No manual edits in generated files
- Repository is not left with missing codegen outputs
