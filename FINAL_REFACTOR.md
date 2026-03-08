# Trade Zentrum — Final Refactor Plan

> **Date**: February 22, 2026  
> **Current Version**: 1.0.1+6  
> **Target SDK**: Android 15 (API 35)  
> **Play Store Deadline**: May 31, 2026 — 16 KB memory page size support required

---

## Table of Contents

1. [Play Store: 16 KB Page Size Compliance](#1-play-store-16-kb-page-size-compliance)
2. [Critical Bugs — Fix Immediately](#2-critical-bugs--fix-immediately)
3. [Security Hardening](#3-security-hardening)
4. [Dead Code Removal](#4-dead-code-removal)
5. [Architecture Consolidation](#5-architecture-consolidation)
6. [State Management Cleanup](#6-state-management-cleanup)
7. [Code Deduplication](#7-code-deduplication)
8. [Performance Improvements](#8-performance-improvements)
9. [Testing Strategy](#9-testing-strategy)
10. [Dependency Updates](#10-dependency-updates)
11. [Execution Timeline](#11-execution-timeline)

---

## 1. Play Store: 16 KB Page Size Compliance

### Problem

Google Play requires all apps targeting Android 15+ to support **16 KB memory page sizes** by **May 31, 2026**. The current production release does not comply.

### What Was Done (✅ Applied)

| Change | File | Before | After |
|--------|------|--------|-------|
| AGP upgrade | `android/settings.gradle` | `8.1.0` | `8.5.2` |
| Kotlin upgrade | `android/settings.gradle` | `1.9.10` | `1.9.22` |
| Java target upgrade | `android/app/build.gradle` | `VERSION_1_8` | `VERSION_17` |
| JNI packaging | `android/app/build.gradle` | Already present | Confirmed `useLegacyPackaging false` |
| Gradle properties | `android/gradle.properties` | Updated comment | Documented for 16 KB compliance |

### What Was Also Verified / Applied

| # | Task | Details |
|---|------|---------|
| 1 | **Flutter SDK ≥ 3.22** | ✅ Already at **3.29.3** (stable) — produces 16 KB-aligned `.so` files by default. |
| 2 | **NDK r28+** | ✅ Set `ndkVersion "28.0.13004108"` in `build.gradle`. NDK r28 installed via SDK Manager. |
| 3 | **Gradle wrapper 8.7+** | ✅ Already at **8.9** — no change needed. |
| 4 | **Rebuild & verify** | ✅ Built AAB (`flutter build appbundle --release`) and Play Console shows "16 KB" column as ✅. |
| 5 | **Test on 16 KB emulator** | ⬜ Create an Android 15 emulator with 16 KB page size. Run the app and verify no native crashes. |

### Verification Checklist

- [x] `flutter build appbundle --release` succeeds
- [x] Play Console shows "16 KB supported" on uploaded bundle
- [ ] App launches and operates normally on a 16 KB page size emulator
- [ ] No native library alignment warnings in `bundletool` output

---

## 2. Critical Bugs — Fix Immediately

### Bug 2.1: `"Accpet"` Header Typo

**File**: `lib/app/services/api_services.dart` line 30  
**Impact**: Servers that validate header names may ignore the Accept header, causing incorrect content negotiation.

```dart
// BEFORE (broken)
"Accpet": 'application/json',

// AFTER (fix)
"Accept": 'application/json',
```

### Bug 2.2: `deleteData` Returns Success on Error

**File**: `lib/app/services/api_services.dart` lines 104–107  
**Impact**: Delete operations always appear successful, even when the API returns an error. Data may appear deleted in-app while still existing server-side.

```dart
// BEFORE (broken)
} on DioException catch (error) {
    return ApiResponse(success: true, data: error.response);
}

// AFTER (fix)
} on DioException catch (error) {
    return ApiResponse(success: false, data: error.response);
}
```

### Bug 2.3: `/home` Bypasses Auth Redirect

**File**: `lib/src/router/app_router.dart` line 107  
**Impact**: Unauthenticated users can deep-link to `/home` and bypass login.

```dart
// BEFORE (broken)
final publicPaths = ['/login', '/splash', '/home'];

// AFTER (fix)
final publicPaths = ['/login', '/splash'];
```

### Bug 2.4: Empty Location Stream Listener

**File**: `lib/app/controller/home_provider.dart` lines 99–109  
**Impact**: GPS hardware runs continuously with an empty callback body, draining battery for zero benefit.

```dart
// FIX: Either implement position tracking or remove the stream entirely
// Option A: Remove the method call from build()
// Option B: Store position in state if needed for features
```

### Bug 2.5: `GlobalKey()` Created in `build()`

**File**: `lib/app/screens/down_activity_task_page.dart` line 234  
**Impact**: A new `GlobalKey` is created on every rebuild, breaking `SlideAction` widget state and potentially causing assertion errors.

```dart
// FIX: Move GlobalKey to a class-level field
final _slideActionKey = GlobalKey();
```

### Bug 2.6: "Try Again" Button Does Nothing

**File**: `lib/app/screens/connectivity/no_internet_view.dart` line 29  
**Impact**: Users on the no-internet screen cannot retry connectivity.

```dart
// FIX: Implement retry callback
onPressed: () => onRetry(),
```

### Bug 2.7: Missing Return Types on API Methods

**File**: `lib/app/services/api_services.dart`  
**Impact**: `getData`, `postData`, `updateData`, `deleteData` return implicit `dynamic` instead of `Future<ApiResponse>`, bypassing type safety.

```dart
// BEFORE
getData({String? endpoint}) async { ... }

// AFTER
Future<ApiResponse> getData({required String endpoint}) async { ... }
```

---

## 3. Security Hardening

### 3.1 Remove Plaintext Password Storage (HIGH)

**File**: `lib/app/controller/auth_provider.dart` lines 193–194  
**Problem**: "Remember Me" stores the actual password in secure storage.  
**Fix**: Store a refresh token or session token instead. Remove the password storage entirely.

```dart
// REMOVE
await _secureStorage.write(key: 'password', value: password);

// REPLACE WITH refresh token approach
await _secureStorage.write(key: 'refreshToken', value: response.refreshToken);
```

### 3.2 Move OTP from GET to POST (MEDIUM)

**File**: `lib/app/repository/task_details_repository.dart` line 162  
**Problem**: OTP values appear in URL query strings, visible in server logs and proxy logs.  
**Fix**: Send OTP via POST request body.

### 3.3 Consolidate Secure Storage Instances (LOW) ✅ FIXED

Three separate `FlutterSecureStorage` instances existed with slightly different `AndroidOptions`. If options ever diverged, token reads would silently fail.  
**Fix Applied**: Created `lib/app/services/secure_storage_instance.dart` with a single shared `secureStorage` instance. Updated `StorageService`, `ApiService`, `AuthNotifier`, and `app_router.dart` to import and use it.

### 3.4 Add Certificate Pinning (LOW)

No certificate pinning exists for `https://api.tradezentrum.com`.  
**Fix**: Add SHA-256 pin to the Dio client using `dio_http2_adapter` or a custom `SecurityContext`.

---

## 4. Dead Code Removal

The `lib/src/` layer contains ~20+ files scaffolded for a refactor that was never completed. **None of this code executes at runtime.**

### Files to Delete

| Path | What It Contains |
|------|-----------------|
| `lib/src/core/network/dio_client.dart` | Unused DioClient |
| `lib/src/core/network/interceptors/auth_interceptor.dart` | Unused interceptor |
| `lib/src/core/network/interceptors/error_interceptor.dart` | Unused interceptor |
| `lib/src/core/network/interceptors/logging_interceptor.dart` | Unused interceptor |
| `lib/src/core/network/offline_aware_api_service.dart` | Unused offline API |
| `lib/src/core/storage/storage_service.dart` | Duplicate of `app/services/` |
| `lib/src/core/storage/storage_keys.dart` | Duplicate of `app/utils/storage_key.dart` |
| `lib/src/core/security/play_integrity_service.dart` | Implemented but never called |
| `lib/src/core/location/location_service.dart` | Unused location service |
| `lib/src/core/logger/app_logger.dart` | Unused logger |
| `lib/src/core/constants/api_endpoints.dart` | Duplicate of `api_env.dart` |
| `lib/src/core/constants/app_strings.dart` | Unused strings |
| `lib/src/core/constants/storage_keys.dart` | Duplicate constants |
| `lib/src/core/extensions/extensions.dart` | Shadows built-in Dart methods |
| `lib/src/core/utils/input_validator.dart` | Unused validator |
| `lib/src/core/utils/formatters.dart` | Unused formatters |
| `lib/src/core/widgets/sync_status_indicator.dart` | Widget is wired but sync service has no data |
| `lib/src/core/theme/app_theme.dart` | Duplicate of `app/utils/theme.dart` |
| `lib/src/core/theme/app_colors.dart` | Duplicate of `app/utils/color_const.dart` |
| `lib/src/config/app_config.dart` | Unused config |
| `lib/src/config/environment.dart` | Duplicate of `api_env.dart` |
| `lib/src/features/` | Empty directory |
| `lib/src/exports.dart` | Exports dead code |
| `lib/app/utils/text_const.dart` | Empty file |

### Files to Keep (from `lib/src/`)

| Path | Reason |
|------|--------|
| `lib/src/router/app_router.dart` | Actively used for routing |
| `lib/src/core/offline/sync_service.dart` | Initialized in `main.dart` |
| `lib/src/core/errors/` | `Failure` and `Result` types used with freezed |

### Estimated Impact

Removes **~2,500+ lines** of dead code and eliminates all duplicate constant sets.

---

## 5. Architecture Consolidation

### Current State (Problem)

```
lib/
├── app/           ← ALL runtime code lives here
│   ├── controller/    (Riverpod notifiers)
│   ├── repository/    (API calls)
│   ├── services/      (Dio, storage)
│   ├── model/         (hand-written models)
│   ├── screens/       (UI)
│   ├── components/    (shared widgets)
│   ├── dialogs/       (modal dialogs)
│   └── utils/         (theme, colors, constants)
│
└── src/           ← ~95% DEAD CODE
    ├── core/          (duplicate services, unused utils)
    ├── config/        (duplicate config)
    ├── features/      (empty)
    ├── router/        (only file actually used)
    └── exports.dart   (exports dead code)
```

### Target State (After Refactor)

```
lib/
├── main.dart
├── app/
│   ├── router/            ← move app_router.dart here
│   ├── theme/             ← consolidate colors + theme
│   └── di/                ← central DI / provider definitions
│
├── core/
│   ├── network/           ← ApiService (single source)
│   ├── storage/           ← single StorageService + SecureStorage
│   ├── errors/            ← keep Failure/Result (freezed)
│   └── constants/         ← single set of keys, URLs
│
├── features/
│   ├── auth/
│   │   ├── model/
│   │   ├── repository/
│   │   ├── provider/
│   │   └── screens/       (login, splash, update_password, otp)
│   │
│   ├── tasks/
│   │   ├── model/
│   │   ├── repository/
│   │   ├── provider/
│   │   └── screens/       (home, up_activity, down_activity, checklist)
│   │
│   └── connectivity/
│       └── screens/
│
└── shared/
    ├── widgets/           ← common components
    └── utils/             ← const_function, helpers
```

### Migration Approach

1. Move files in **small PRs**, one feature at a time
2. Update all import paths after each move
3. Run `flutter analyze` + manual test after each PR
4. Delete empty directories as they become vacant

---

## 6. State Management Cleanup

### 6.1 Remove Navigation from Notifiers

**Files**: `lib/app/controller/auth_provider.dart`  
**Problem**: `goRouter.go('/home')` and `goRouter.go('/login')` are called directly from `AuthNotifier`.  
**Fix**: Return state only; let the UI layer observe state and navigate via `ref.listen`.

```dart
// BEFORE (in AuthNotifier)
goRouter.go('/home');

// AFTER (in LoginPage)
ref.listen(authProvider, (prev, next) {
  if (next.isLoggedIn) context.go('/home');
});
```

### 6.2 Move Mutable Fields into State

**File**: `lib/app/controller/auth_provider.dart` lines 68–70  
**Problem**: `progressValue`, `latitude`, `longitude` are public mutable fields outside the Riverpod state system.  
**Fix**: Add them to `AuthState`.

### 6.3 Replace `Future.microtask` in `build()`

**Files**: `home_provider.dart`, `task_provider.dart`  
**Fix**: Convert to `AsyncNotifier` pattern or use `ref.onDispose` / `ref.listen` for side effects.

### 6.4 Inject `ApiService` via Provider

**Problem**: Each repository creates `ApiService apiService = ApiService()` internally.  
**Fix**: Create `apiServiceProvider` and inject into repositories.

```dart
final apiServiceProvider = Provider((ref) => ApiService());

final authRepositoryProvider = Provider((ref) => AuthRepository(ref.read(apiServiceProvider)));
```

### 6.5 Fix Silent Error Swallowing

**File**: `lib/app/controller/task_provider.dart` lines 225, 234, 263, 291  
**Problem**: Failure callbacks are empty `(f) {}`.  
**Fix**: Log errors and set error state so users see feedback.

---

## 7. Code Deduplication

### 7.1 Merge UpActivityTaskPage & DownActivityTaskPage

**Files**: `lib/app/screens/upActivityTask/up_activity_task_page.dart` + `lib/app/screens/down_activity_task_page.dart`  
**Problem**: ~600 lines each, ~90% identical (bottom sheet form, transport CRUD, option selectors, validation, search).  
**Fix**: Extract a shared `ActivityTaskPage` with a `TaskDirection` enum parameter.

```dart
enum TaskDirection { up, down }

class ActivityTaskPage extends ConsumerStatefulWidget {
  final TaskDirection direction;
  // ... shared implementation
}
```

**Estimated savings**: ~500 lines removed.

### 7.2 Extract Error Parsing Helper

**Problem**: Every repository method repeats `errorData['errMsg'] ?? errorData['ErrMsg']`.  
**Fix**: Single helper:

```dart
String extractErrorMessage(dynamic responseData) {
  if (responseData is Map) {
    return responseData['errMsg'] ?? responseData['ErrMsg'] ?? 'Unknown error';
  }
  return 'Unknown error';
}
```

### 7.3 Consolidate Storage Access

**Problem**: Three separate `FlutterSecureStorage` instances with different `AndroidOptions`.  
**Fix**: Single `SecureStorageService` class provided via Riverpod.

---

## 8. Performance Improvements

### 8.1 Use `select()` for Granular Watches

**File**: `lib/app/screens/home/home_page.dart`  
**Problem**: `ref.watch(homeProvider)` rebuilds the entire page on any state change.

```dart
// BEFORE
final state = ref.watch(homeProvider);

// AFTER
final isLoading = ref.watch(homeProvider.select((s) => s.isLoading));
final tasks = ref.watch(homeProvider.select((s) => s.taskList));
```

### 8.2 Cache Static Reference Data

**Problem**: Locations and vehicles are fetched per-task via `_loadData()`.  
**Fix**: Create global `locationsProvider` and `vehiclesProvider` that cache data and refresh only when needed.

### 8.3 Remove Token Verification Polling Loop

**File**: `lib/app/controller/auth_provider.dart` lines 170–180  
**Problem**: 10 iterations × 100ms = up to 1 second artificial delay after login.  
**Fix**: Use `await` on the storage write and verify once, or use a `Completer`.

### 8.4 Remove or Implement Location Stream

**File**: `lib/app/controller/home_provider.dart`  
**Fix**: Either remove `_listenToLocationUpdates()` entirely or implement the callback to store position in state.

---

## 9. Testing Strategy

### Current State: Zero Meaningful Tests

The only test file (`test/widget_test.dart`) contains an incomplete boilerplate test.

### Test Plan

| Layer | What to Test | Priority | Target Coverage |
|-------|-------------|----------|----------------|
| **Models** | `fromJson` / `toJson` round-trips for all 8 models | HIGH | 100% |
| **Repositories** | Mock `ApiService`, verify request URLs, error parsing | HIGH | 90% |
| **Providers** | `AuthNotifier` login/logout, `HomeNotifier` task loading, `TaskNotifier` CRUD | HIGH | 80% |
| **ApiService** | Mock Dio, verify headers, error mapping | MEDIUM | 90% |
| **Widgets** | Login form validation, task list rendering, bottom sheet form | MEDIUM | 60% |
| **Router** | Auth redirect logic, public/private path enforcement | MEDIUM | 100% |
| **Integration** | Full login → task list → task detail → transport add flow | LOW | Key flows |

### Test File Structure

```
test/
├── models/
│   ├── auth_model_test.dart
│   ├── get_tasks_model_test.dart
│   └── task_details_model_test.dart
├── repositories/
│   ├── auth_repository_test.dart
│   ├── home_repository_test.dart
│   └── task_details_repository_test.dart
├── providers/
│   ├── auth_provider_test.dart
│   ├── home_provider_test.dart
│   └── task_provider_test.dart
├── services/
│   └── api_service_test.dart
├── screens/
│   ├── login_page_test.dart
│   └── home_page_test.dart
└── router/
    └── app_router_test.dart
```

---

## 10. Dependency Updates

| Dependency | Current | Action | Reason |
|-----------|---------|--------|--------|
| `go_router` | ^13.0.0 | Update to ^14.0.0+ | Deprecated API used in `main.dart` (`routeInformationParser` → `routerConfig`) |
| `riverpod_generator` | dev dep | **Remove** or start using | Listed but never used — all providers are hand-written |
| `riverpod_annotation` | dep | **Remove** or start using | Same as above |
| `freezed` / `json_serializable` | dev dep | **Use for all models** or remove | Only used for 2 files in `src/core/errors/` |
| `build_runner` | dev dep | Keep if using codegen | Required for freezed |
| `double_tap_to_exit` | ^1.0.1 | Consider removing | Replaceable with 10 lines; low-maintenance package |
| `otp_text_field` | ^1.1.3 | Evaluate alternatives | Low-popularity; consider `pin_code_fields` |
| AGP | 8.1.0 → **8.5.2** | ✅ Done | Required for 16 KB page size support |
| Kotlin | 1.9.10 → **1.9.22** | ✅ Done | Compatibility with AGP 8.5 |
| Java target | 1.8 → **17** | ✅ Done | AGP 8.5 requirement |
| Flutter SDK | Current | Upgrade to ≥ 3.22 | 16 KB-aligned native libraries |
| Gradle | Current | Upgrade to 8.7+ | AGP 8.5 requirement |
| NDK | Current | Upgrade to r28+ | 16 KB page alignment |

### `main.dart` Router Fix

```dart
// BEFORE (deprecated)
return MaterialApp.router(
  routeInformationParser: goRouter.routeInformationParser,
  routerDelegate: goRouter.routerDelegate,
  routeInformationProvider: goRouter.routeInformationProvider,
  ...
);

// AFTER
return MaterialApp.router(
  routerConfig: goRouter,
  ...
);
```

---

## 11. Execution Timeline

### Phase A: Play Store Compliance (Week 1) ⚠️ DEADLINE-CRITICAL

- [x] Upgrade AGP to 8.5.2
- [x] Upgrade Kotlin to 1.9.22
- [x] Upgrade Java target to 17
- [x] Confirm `jniLibs.useLegacyPackaging = false`
- [x] Flutter SDK ≥ 3.22 — already at 3.29.3 ✅
- [x] Gradle wrapper 8.7+ — already at 8.9 ✅
- [x] NDK r28+ — set to 28.0.13004108, installed ✅
- [x] Build release AAB and verify 16 KB support in Play Console
- [ ] Test on 16 KB emulator

### Phase B: Critical Bug Fixes (Week 1–2) ✅ COMPLETED

- [x] Fix `"Accpet"` → `"Accept"` header typo
- [x] Fix `deleteData` returning `success: true` on error
- [x] Remove `/home` from public auth paths
- [x] Fix empty location stream listener (now logs position)
- [x] Move `GlobalKey` out of `build()` (stable keys for SlideAction)
- [x] Implement "Try Again" connectivity button (calls `initConnectivity`)
- [x] Add explicit return types (`Future<ApiResponse>`) to all API methods
- [x] Change all `String?` endpoint params to `required String` across API + repositories
- [x] Remove unused `go_router` import from `auth_provider.dart`

### Phase C: Security Fixes (Week 2–3)

- [ ] Replace password storage with refresh token ⚠️ **Requires server-side refresh token API**
- [ ] ~~Move OTP verification from GET to POST~~ — **Won't Fix** (acceptable risk: HTTPS + short-lived OTP + mobile-only)
- [x] Consolidate `FlutterSecureStorage` into single provider ✅

### Phase D: Dead Code Removal (Week 3) ✅ COMPLETED

- [x] Delete all unused `lib/src/` files (22 files deleted across 10 directories)
- [x] Remove empty `text_const.dart`
- [x] Remove unused `exports.dart` barrel file
- [x] Remove unused `riverpod_annotation` and `riverpod_generator` dependencies
- [x] Kept: `errors/` (5 files), `offline/` (5 files), `router/` (1 file) — all actively used

### Phase E: Architecture & Deduplication (Week 4–5)

- [ ] Merge `UpActivityTaskPage` / `DownActivityTaskPage` into shared widget
- [ ] Extract error parsing helper
- [ ] Consolidate storage access into single service
- [ ] Reorganize into feature-based folder structure
- [ ] Fix `routerConfig` in `main.dart`

### Phase F: State Management & Performance (Week 5–6) ✅

- [x] Remove navigation from notifiers → UI-driven (`ref.listen` in splash, login, update_password, home)
- [x] Move mutable fields into state objects (`latitude`, `longitude` → `AuthState`)
- [x] Replace `Future.microtask` with `Future()` (home_provider, task_provider)
- [x] Inject `ApiService` via provider (`apiServiceProvider` → all repositories)
- [x] Add `select()` for granular widget rebuilds (home_page: `taskList`, `isLoading`)
- [ ] Cache locations/vehicles globally *(deferred to Phase E — architecture)*
- [x] Remove token verification polling loop (single verify instead of 10×100ms)
- [x] Fix silent error swallowing (`_getLocations`, `_getVehicles`, `deleteTransport`)
- [x] Replace deprecated `routeInformationParser`/`routerDelegate` with `routerConfig`

### Phase G: Testing (Week 6–8)

- [ ] Model serialization tests
- [ ] Repository tests with mocked API
- [ ] Provider / Notifier tests
- [ ] Router auth redirect tests
- [ ] Key widget tests (login, task list)

---

## Summary

| Category | Items | Severity |
|----------|-------|----------|
| Play Store compliance | 16 KB page size | 🔴 **Blocking** (May 31, 2026 deadline) |
| Critical bugs | 7 bugs | 🔴 **High** — data integrity & correctness |
| Security | 3 issues | 🟠 **Medium-High** — password storage, OTP exposure |
| Dead code | ~20+ files, ~2,500 lines | 🟡 **Medium** — maintenance burden |
| Architecture | Dual-layer consolidation | 🟡 **Medium** — developer confusion |
| Performance | 4 issues | 🟡 **Medium** — battery drain, unnecessary rebuilds |
| Testing | Zero coverage | 🟠 **Medium-High** — refactoring is high-risk without tests |
| Dependencies | 6 updates needed | 🟡 **Medium** — deprecated APIs, unused packages |

**Total estimated effort**: 6–8 weeks for one developer, or 3–4 weeks for a two-person team.
