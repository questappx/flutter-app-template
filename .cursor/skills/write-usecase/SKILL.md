---
name: write-usecase
description: Writes Clean Architecture domain use cases with Either<Failure, Type> signatures, Equatable params, and strict domain-layer boundaries. Use when the user asks to "write use case for [action]" or requests a new domain use case.
---

# Write Use Case

## Trigger

Apply this skill when the user says: `write use case for [action]`.

## Instructions

1. Confirm the action and expected return shape before coding:
   - Single entity
   - List of entities
   - Stream
   - `Unit`
2. Run this edge-case checklist before writing code:
   - [ ] What happens if the repository returns `Left(ServerFailure)`?
   - [ ] What happens if params are invalid/null?
   - [ ] Does this use case chain other use cases? (if yes, inject them)
   - [ ] Does this need `NoParams` or typed `Params`?
   - [ ] Is the return type a single entity, list, stream, or `Unit`?
3. Keep the use case in the domain layer with no framework leakage.
4. Use one public method only: `call`.
5. Ensure params are explicit and type-safe:
   - If params are needed, create a dedicated params class extending `Equatable`.
   - If no params are needed, use `NoParams`.
6. Return `Future<Either<Failure, Type>>` for async operations. For streaming behavior, prefer a repository method that returns a stream wrapped consistently with project conventions.
7. Delegate business data access to repository abstractions; do not call data sources directly.

## Required Template

```dart
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

// For use cases with no params:
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
```

## Rules

- One use case = one public method (`call`)
- Never import Flutter in domain layer
- Never use `BuildContext`
- Params class must extend `Equatable`

## Output Pattern

When generating a use case, output:
1. Use case class
2. Params class (or `NoParams` usage)
3. Constructor injection for repository and chained dependencies
4. `call` implementation returning `Either<Failure, Type>`

## Quality Checks

Before finalizing, verify:
- Imports are domain-safe (no Flutter/UI packages)
- Use case depends on repository interface, not implementation
- Params are immutable and equatable
- Failure path is preserved and not swallowed
- Naming is action-oriented (for example: `SignInUseCase`, `GetProfileUseCase`)
