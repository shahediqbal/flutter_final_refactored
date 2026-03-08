# PHASE 6: DEPENDENCY INJECTION & STATE MANAGEMENT MIGRATION PLAN

**Objective:** Migrate the application from the legacy `GetX` Service Locator (`Get.put`/`Get.find`) to `Riverpod` for robust, testable, and compile-safe dependency injection and state management.

## 1. Analysis of Current State
- **Dependency Injection:** Currently relies on `Get.put(Controller())` inside `build()` methods or redundant calls. This causes lifecycle issues (recreated controllers) and makes testing difficult.
- **State Management:** Uses `Rx` variables (`.obs`) and `Obx` widgets. This pattern is easy to use but mixes UI state with Business Logic and often leads to "mutable state" bugs.
- **Scope:**
  - `AuthController`: ~20 references.
  - `HomeController`: ~5 references.
  - `UpActivityTaskController`: ~10 references.
  - `DownActivityTaskController`: ~5 references.

## 2. Migration Strategy (Riverpod)

### Step 1: Foundation Setup
- [ ] Add dependencies: `flutter_riverpod`.
- [ ] safe-guard: Wrap `MaterialApp` in `ProviderScope`.

### Step 2: Controller Refactoring (One by One)
We will convert each `GetxController` into a Riverpod `Notifier` or `ChangeNotifier` (as a bridge).

**Strategy:**
Given the heavy use of `TextEditingController` and mutable `Rx` variables, a full migration to Immutable State (Redux-style) might be too aggressive.
**Recommendation:** Use `ChangeNotifierProvider` as a transitional step, or `Notifier` with a mutable State class if necessary, but ideally we move to `Notifier<AsyncValue<State>>` for network requests.

#### A. AuthController
- **Current:** `GetxController` with `RxString`, `RxBool`, `TextEditingController`.
- **Target:** `NotifierProvider<AuthNotifier, AuthState>`.
- **Action:**
  - Create `AuthState` class (loading, user, error).
  - Move logic to `AuthNotifier`.
  - Replace `Get.find<AuthController>()` with `ref.read(authProvider)`.

#### B. Data Repositories
- **Current:** Instantiated directly inside Controllers (`AuthRepository authRepository = AuthRepository();`).
- **Target:** `Provider<AuthRepository>`.
- **Action:** Create providers for all repositories to allow mocking.

### Step 3: UI Integration
- Convert screens from `GetView<T>` to `ConsumerWidget` or `ConsumerStatefulWidget`.
- Replace `Obx(() => ...)` with `ref.watch(provider)...`.
- Replace `Get.put(...)` with direct provider usage.

## 3. Execution Plan

### Phase 6.1: Repositories & Foundation
1.  Add `flutter_riverpod` to `pubspec.yaml`.
2.  Create `lib/app/providers.dart` to hold Repository Providers.
3.  Wrap root in `ProviderScope`.

### Phase 6.2: Auth Module Migration
1.  Refactor `AuthController` to `AuthNotifier` (Riverpod).
2.  Update `LoginPage`, `SplashPage`, `UpdatePasswordPage` to `ConsumerWidget`.

### Phase 6.3: Home Module Migration
1.  Refactor `HomeController`.
2.  Update `HomePage`.

### Phase 6.4: Task Modules Migration
1.  Refactor `UpActivityTaskController` & `DownActivityTaskController`.
2.  Update `UpActivityTaskPage`, `DownActivityTaskPage`, `CheckListPage`.

## 4. Verification
- Verify Login flow.
- Verify Task list loading.
- Verify Forms (Validation logic).
