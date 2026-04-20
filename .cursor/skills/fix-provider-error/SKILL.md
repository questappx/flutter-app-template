---
name: fix-provider-error
description: Diagnoses and fixes Riverpod provider errors including ProviderScope crashes, provider not found, family argument misuse, circular dependencies, and AsyncNotifier build failures. Use when the user pastes a Riverpod error or reports "provider not found" or ProviderScope-related crashes.
---

# Fix Provider Error

## Trigger

Apply this skill when:
- The user pastes a Riverpod error
- The user reports `provider not found`
- The app crashes due to missing or misconfigured `ProviderScope`

## Diagnosis Steps

Run all checks before suggesting a fix.

1. Is `ProviderScope` wrapping the root widget?
2. Is the provider being read inside `build()` or `initState()`?
   - In `initState`, use `ref.read` (not `ref.watch`)
3. Is a `FamilyProvider` being watched without the required argument?
4. Is there a circular dependency between providers?
5. Is state being mutated directly instead of using immutable updates (`copyWith`)?
6. Is `AsyncNotifier.build()` throwing and not being handled?

## Fix Patterns

Document each applied fix with before/after code.

### 1) Missing `ProviderScope`

```dart
// Before
void main() {
  runApp(const MyApp());
}

// After
void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
```

### 2) Wrong provider access in lifecycle

```dart
// Before
@override
void initState() {
  super.initState();
  ref.watch(userProvider); // invalid in initState
}

// After
@override
void initState() {
  super.initState();
  ref.read(userProvider); // allowed in initState
}
```

```dart
// build() guidance
@override
Widget build(BuildContext context) {
  final state = ref.watch(userProvider); // preferred in build
  return Text('$state');
}
```

### 3) Missing family argument

```dart
// Before
final user = ref.watch(userByIdProvider);

// After
final user = ref.watch(userByIdProvider(userId));
```

### 4) Circular provider dependency

```dart
// Before
final aProvider = Provider((ref) => ref.watch(bProvider));
final bProvider = Provider((ref) => ref.watch(aProvider));

// After (extract shared dependency)
final coreProvider = Provider((ref) => CoreService());
final aProvider = Provider((ref) => A(ref.watch(coreProvider)));
final bProvider = Provider((ref) => B(ref.watch(coreProvider)));
```

### 5) Direct state mutation

```dart
// Before
state.items.add(item);
state = state;

// After
state = state.copyWith(items: [...state.items, item]);
```

### 6) `AsyncNotifier.build()` throws uncaught error

```dart
// Before
@override
Future<UserState> build() async {
  return await repository.fetchState(); // may throw
}

// After
@override
Future<UserState> build() async {
  try {
    return await repository.fetchState();
  } catch (e, st) {
    Error.throwWithStackTrace(Exception('Failed to build UserState: $e'), st);
  }
}
```

## After Fix

- Run: `flutter test` to confirm no regressions
- Verify there is no `ref.read` inside `build()` where `ref.watch` is expected

## Rules

- Keep provider usage lifecycle-correct (`read` for imperative calls, `watch` for reactive UI)
- Preserve immutable state updates only
- Prefer explicit dependency boundaries to break provider cycles
- Include a short root-cause note for each applied fix
