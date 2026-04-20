---
name: write-tests
description: Writes Flutter tests for use cases, repositories, and Riverpod notifiers using mocktail with strict Given/When/Then structure and coverage enforcement. Use when the user says "write tests for [file/feature]" or after implementing use case, repository, or notifier logic.
---

# Write Tests

## Trigger

Apply this skill when the user says:
- `write tests for [file/feature]`
- Or immediately after any use case, repository, or notifier is written

## Workflow

Always follow this order.

### Step 1: Analyze the target

Read the file being tested and list:
- All public methods
- All possible return paths (`Left` vs `Right`, loading vs error vs data)
- All injected dependencies (these become mocks)

### Step 2: Create mock file first

Location:
- `test/features/{feature}/mocks/mock_{name}.dart`

Use `mocktail` (not `mockito`, no code generation).

```dart
class Mock{RepositoryName} extends Mock implements {RepositoryName} {}
class Mock{UseCaseName} extends Mock implements {UseCaseName} {}
```

### Step 3: Write test file

Mirror the `lib/` structure under `test/`:

```text
lib/features/auth/domain/usecases/login.dart
-> test/features/auth/domain/usecases/login_test.dart
```

### Step 4: Test structure (strict Given/When/Then)

Use this structure:

```dart
group('{ClassName}', () {
  late MockRepo mockRepo;
  late UseCase sut; // sut = system under test

  setUp(() {
    mockRepo = MockRepo();
    sut = UseCase(mockRepo);
  });

  group('call()', () {
    test(
      'GIVEN valid params WHEN repo returns Right THEN returns user entity',
      () async {
        // Arrange
        when(() => mockRepo.getUser(any())).thenAnswer((_) async => Right(tUser));
        // Act
        final result = await sut(tParams);
        // Assert
        expect(result, Right(tUser));
        verify(() => mockRepo.getUser(tParams.id)).called(1);
        verifyNoMoreInteractions(mockRepo);
      },
    );

    test(
      'GIVEN valid params WHEN repo returns Left(ServerFailure) THEN returns failure',
      () async {
        when(() => mockRepo.getUser(any()))
            .thenAnswer((_) async => Left(ServerFailure()));
        final result = await sut(tParams);
        expect(result, Left(ServerFailure()));
      },
    );
  });
});
```

### Step 5: Run tests

```bash
flutter test test/features/{feature}/... --coverage
```

### Step 6: Check coverage output

- If line coverage is below 80%, identify uncovered paths and add tests
- If a test file was only created for validation (throwaway), delete it
- Never keep or commit a test file that has zero assertions

### Step 7: Clean up

- Delete temporary `*_temp_test.dart` files
- Remove leftover `print()` statements
- Ensure every test file matches the correct mirror path

## Coverage thresholds

Enforce minimum coverage by layer:

| Layer        | Min Coverage |
|--------------|--------------|
| Domain       | 95%          |
| Data         | 85%          |
| Presentation | 70%          |

## Rules

- Use `mocktail` only
- Keep Given/When/Then naming in every test case
- Assert behavior and interaction (result + verify calls)
- Test all meaningful success, failure, and state-transition paths
