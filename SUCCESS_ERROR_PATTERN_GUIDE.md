# Success & Error Handling Pattern Guide

## Overview
This document explains how success and error states are managed across the auth and tasks modules while keeping comprehensive error tracking.

---

## 1. **Data Layer - Models with Freezed**

### auth_response_model.freezed.dart
```dart
@freezed
class AuthResponseModel with _$AuthResponseModel {
  const factory AuthResponseModel({
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'refresh_token') String? refreshToken,
    @JsonKey(name: 'expires_in') required int expiresIn,
    required UserModel user,
  }) = _AuthResponseModel;
}
```
**Pattern:** Freezed generates immutable union type with `copyWith()` for modifying data.

### user_model.freezed.dart
```dart
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String phone,
    required String name,
    required String email,
    @JsonKey(name: 'profile_image') String? profileImage,
    // ... other fields
  }) = _UserModel;
}
```
**Pattern:** `@freezed` + `with _$UserModel` generates pattern matching and equality.

---

## 2. **State Management - Union Types with Freezed**

### auth_state.freezed.dart
```dart
@freezed
class AuthState with _$AuthState {
  // Initial state
  const factory AuthState.idle() = _Idle;
  
  // Loading state (no data yet)
  const factory AuthState.loading() = _Loading;
  
  // SUCCESS states (carry data)
  const factory AuthState.success(AuthResponse authResponse) = _Success;
  const factory AuthState.authenticated(AuthResponse authResponse) = _Authenticated;
  const factory AuthState.otpSent(String phone) = _OtpSent;
  const factory AuthState.otpVerified() = _OtpVerified;
  
  // ERROR state (carries failure info)
  const factory AuthState.error(Failure failure) = _Error;
  
  // Other states
  const factory AuthState.unauthenticated() = _Unauthenticated;
}
```

**Key Pattern:** 
- Each state is a named constructor (factory)
- Success states include the SUCCESS data: `authenticated(AuthResponse)`, `otpSent(String)`
- Error state includes `Failure` object with detailed error info
- Freezed generates `when()`, `maybeWhen()`, `map()`, `maybeMap()` for pattern matching

---

## 3. **Domain Layer - Result Type with Error Handling**

### Result.dart (Either pattern)
```dart
typedef Result<T> = Either<Failure, T>;
```

**Pattern:** 
- `Either` is a functional programming type that's either:
  - `Left<Failure>` = error case
  - `Right<T>` = success case with data of type T
- No exception throwing - errors are values

---

## 4. **Use Case Layer - Returning Results**

### Example: login_usecase.dart
```dart
class LoginUseCase {
  Future<Result<AuthResponse>> call({
    required String phone,
    required String password,
  }) async {
    if (phone.isEmpty) {
      return Left(Failure.validation(message: 'Phone is required'));
    }
    
    try {
      final response = await repository.login(phone, password);
      return Right(response); // SUCCESS
    } on ServerException catch (e) {
      return Left(Failure.network(message: e.message)); // ERROR
    }
  }
}
```

**Pattern:**
- Returns `Result<T>` = `Either<Failure, T>`
- On error: `Left(Failure)` with error type and message
- On success: `Right(data)` with success data
- Errors are caught and converted to `Failure` objects

---

## 5. **State Notifier - Fold Pattern for Success/Error**

### auth_notifier.dart
```dart
class AuthNotifier extends StateNotifier<AuthState> {
  Future<void> login({required String phone, required String password}) async {
    state = const AuthState.loading(); // Set loading
    
    final result = await loginUseCase.call(phone: phone, password: password);
    
    // FOLD pattern: handle both Left (error) and Right (success)
    result.fold(
      (failure) {
        // ERROR path
        state = AuthState.error(failure); // Keep failure info
      },
      (authResponse) {
        // SUCCESS path
        state = AuthState.authenticated(authResponse); // Store success data
      },
    );
  }

  Future<void> getOtp({required String phone}) async {
    state = const AuthState.loading();
    
    final result = await getOtpUseCase.call(phone: phone);
    
    result.fold(
      (failure) => state = AuthState.error(failure), // Error with details
      (_) => state = AuthState.otpSent(phone),       // Success state
    );
  }

  Future<void> updateProfile({
    required String name,
    required String email,
  }) async {
    state = const AuthState.loading();
    
    final result = await updateProfileUseCase.call(
      name: name,
      email: email,
    );
    
    result.fold(
      (failure) => state = AuthState.error(failure),
      (_) => state = const AuthState.success(null),
    );
  }
}
```

**Pattern:**
1. Set `loading` state first
2. Execute use case (returns `Result`)
3. Use `.fold()` to handle both cases:
   - **Left (Failure):** Update state with `error()` carrying failure details
   - **Right (Success):** Update state with specific success state (e.g., `authenticated()`, `otpSent()`)

---

## 6. **UI Layer - Pattern Matching with When/MaybeWhen**

### login_page.dart
```dart
class LoginPageState extends ConsumerState<LoginPage> {
  void _handleLogin() {
    // Trigger the action
    ref.read(authStateProvider.notifier).login(
      phone: phone,
      password: password,
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    
    // Check loading state
    final isLoading = authState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );

    // Listen for state changes
    ref.listen(authStateProvider, (previous, next) {
      next.whenOrNull(
        success: (authResponse) {
          AppWidgets.showSuccessSnackBar(context, 'Login successful!');
          // Navigate
        },
        error: (failure) {
          AppWidgets.showErrorSnackBar(context, failure.toString());
          // Error message from failure object
        },
      );
    });
  }
}
```

**Pattern:**
- `watch()` = read state for UI rebuild
- `maybeWhen()` = safely pattern match specific states, ignore others
- `whenOrNull()` = pattern match with null handling
- Success/error both trigger callbacks with their data

### otp_verification_page.dart
```dart
ref.listen(authStateProvider, (previous, next) {
  next.whenOrNull(
    success: (_) {
      AppWidgets.showSuccessSnackBar(context, 'OTP verified!');
    },
    authenticated: (_) {
      AppWidgets.showSuccessSnackBar(context, 'Logged in successfully!');
    },
    otpSent: (_) {
      AppWidgets.showSuccessSnackBar(context, 'OTP resent to your phone');
    },
    error: (failure) {
      AppWidgets.showErrorSnackBar(context, failure.toString());
    },
  );
});
```

**Pattern:** Multiple success states + one error state, each with its own callback.

---

## 7. **Tasks Module - Complex State**

### task_detail_page.dart
```dart
return Scaffold(
  body: state.when(
    idle: () => const Center(child: CircularProgressIndicator()),
    loading: () => const Center(child: CircularProgressIndicator()),
    
    // SUCCESS states with data
    taskLoaded: (task) => _buildTaskDetail(task),
    tasksLoaded: (tasks) => _buildTaskList(tasks),
    taskCreated: (task) => _buildTaskDetail(task),
    taskUpdated: (task) => _buildTaskDetail(task),
    taskStarted: (task) => _buildTaskDetail(task),
    taskCompleted: (task) => _buildTaskDetail(task),
    taskCancelled: (task) => _buildTaskDetail(task),
    taskDeleted: () => _buildDeletedState(),
    
    // ERROR state with message
    error: (message) => _buildErrorState(message),
    validationError: (message) => _buildErrorState(message),
  ),
);
```

**Pattern:** `when()` requires handling all cases (compile-time safe), each success state carries its data.

---

## 8. **Failure Object - Keeping Error Details**

### failures.dart (Domain)
```dart
@freezed
class Failure with _$Failure {
  const factory Failure.validation({required String message}) = ValidationFailure;
  const factory Failure.network({required String message}) = NetworkFailure;
  const factory Failure.auth({required String message}) = AuthFailure;
  const factory Failure.unknown({required String message}) = UnknownFailure;
  
  @override
  String toString() => when(
    validation: (msg) => 'Validation Error: $msg',
    network: (msg) => 'Network Error: $msg',
    auth: (msg) => 'Auth Error: $msg',
    unknown: (msg) => 'Unknown Error: $msg',
  );
}
```

**Pattern:** Freezed union maintains error type + message, can be displayed to user.

---

## 9. **auth_exports.dart - Clean API**

```dart
// Domain exports
export 'domain/entities/auth_response.dart';
export 'domain/usecases/login_usecase.dart';

// Data exports  
export 'data/models/auth_response_model.dart';
export 'data/repositories/auth_repository_impl.dart';

// Presentation exports
export 'presentation/providers/auth_state.dart';
export 'presentation/providers/auth_notifier.dart';
export 'presentation/pages/login_page.dart';
```

**Pattern:** Single entry point for importing auth feature - no circular dependencies.

---

## Summary: Complete Flow

```
UI User Action
    ↓
AuthNotifier.login() triggered
    ↓
State = loading()
    ↓
LoginUseCase.call() executed
    ↓
Either<Failure, AuthResponse> returned
    ↓
.fold() handles both:
  ├─ Left(Failure) → state = error(failure) [keeps error info]
  └─ Right(AuthResponse) → state = authenticated(response) [keeps success data]
    ↓
UI watches state with ref.watch()
    ↓
whenOrNull() pattern matches state
    ├─ loading? Show spinner
    ├─ error? Show failure message from Failure object
    ├─ authenticated? Show success + navigate
    └─ idle? Show initial state
```

---

## Key Principles

✅ **Success with Error Tracking:**
- Each state carries its own data (success states carry data, error state carries Failure)
- No throwing exceptions - errors are values
- Multiple specific success states for different outcomes
- One general error state with detailed Failure info

✅ **Type Safety:**
- Freezed generates pattern matching (`when`, `maybeWhen`)
- Compile-time guarantees with union types
- No runtime type errors

✅ **Clean Separation:**
- Use Case = returns Result
- State Notifier = uses .fold() for success/error handling
- UI = watches state with pattern matching
- No business logic in UI

