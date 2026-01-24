# 🔌 PHASE 2: INTEGRATION QUICK START

## Integrate Auth Module into Your App

### Step 1: Update Main App Riverpod Setup

Your main.dart should already have `ProviderScope` from Phase 1. Phase 2 integrates automatically via Riverpod dependency injection.

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
```

### Step 2: Navigate to LoginPage

Replace your old login page with the new Phase 2 version:

```dart
// Old way (GetX)
// Navigator.of(context).pushReplacementNamed('/login');

// New way (with GoRouter in Phase 4)
// context.go('/auth/login');

// Current way (for testing)
import 'package:TradeZentrum/src/features/auth/auth_exports.dart';

Navigator.of(context).pushReplacementNamed(
  MaterialPageRoute(builder: (_) => const LoginPage()),
);
```

### Step 3: Listen to Auth State

Wrap your app with a listener for auth state changes:

```dart
class MyApp extends ConsumerWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    // Listen to auth state changes
    ref.listen(authStateProvider, (previous, next) {
      next.whenOrNull(
        authenticated: (response) {
          // Navigate to home
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Welcome, ${response.user.name}!')),
          );
          // TODO: Navigate to home page
        },
        unauthenticated: () {
          // Navigate to login
          Navigator.of(context).pushReplacementNamed('/login');
        },
        error: (failure) {
          // Show error
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $failure')),
          );
        },
      );
    });

    return MaterialApp(
      home: authState.whenOrNull(
        authenticated: (_) => const HomePage(),
        loading: () => const LoadingPage(),
      ) ?? const LoginPage(),
    );
  }
}
```

### Step 4: Access User Data Anywhere

```dart
// In any ConsumerWidget
class UserProfilePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return authState.whenOrNull(
      authenticated: (response) {
        final user = response.user;
        return Column(
          children: [
            Text(user.name),
            Text(user.email),
            Text(user.phone),
          ],
        );
      },
    ) ?? SizedBox();
  }
}
```

### Step 5: Logout

```dart
ref.read(authStateProvider.notifier).logout();
```

### Step 6: Update Profile

```dart
ref.read(authStateProvider.notifier).updateProfile(
  name: 'New Name',
  email: 'newemail@example.com',
  address: 'New Address',
  city: 'Dhaka',
  nidNumber: '1234567890',
);
```

---

## API Endpoints Reference

| Operation | Endpoint | Method |
|-----------|----------|--------|
| Login | `/api/auth/login` | POST |
| Get OTP | `/api/auth/get-otp` | POST |
| Verify OTP | `/api/auth/verify-otp` | POST |
| Update Profile | `/api/auth/profile` | PUT |
| Refresh Token | `/api/auth/refresh-token` | POST |

---

## LoginPage Customization

### Change Colors
```dart
// In login_page.dart, line ~75
backgroundColor: AppColors.primary,  // Change to your color

// Or update AppColors in lib/src/core/theme/app_colors.dart
```

### Add Company Logo
```dart
// Add after title in login_page.dart
Image.asset(
  'assets/logo.png',
  height: 100,
  width: 100,
),
```

### Change Button Text
```dart
// Find: 'Login' in login_page.dart
// Replace with: 'Sign In' or 'Continue'
```

---

## State Management Patterns

### Pattern 1: Simple Listening
```dart
ref.watch(authStateProvider).whenOrNull(
  authenticated: (response) => HomePage(),
  loading: () => LoadingPage(),
);
```

### Pattern 2: With Actions
```dart
ElevatedButton(
  onPressed: () {
    ref.read(authStateProvider.notifier).logout();
  },
  child: Text('Logout'),
)
```

### Pattern 3: Error Handling
```dart
ref.watch(authStateProvider).whenOrNull(
  error: (failure) {
    failure.when(
      networkFailure: (msg) => Text('Network error: $msg'),
      authFailure: (msg) => Text('Auth error: $msg'),
      storageFailure: (msg) => Text('Storage error: $msg'),
      unknownFailure: (msg) => Text('Unknown error: $msg'),
      // ... other failure types
    );
  },
);
```

---

## Debugging Tips

### Enable Logging
```dart
// Auth state changes are logged via AppLogger
// Check console output for debug messages
```

### Check Stored Tokens
```dart
// In debug mode, call:
final token = await ref.read(storageServiceProvider)
  .read(StorageKeys.accessToken);
print('Token: $token');
```

### Verify API Response
```dart
// DioClient logging interceptor shows requests/responses
// Check console for detailed API communication
```

---

## Common Issues & Fixes

### Issue: "AuthResponse not serialized"
**Fix**: Make sure UserModel and AuthResponseModel have `.g.dart` files

### Issue: "Token not injected in requests"
**Fix**: Verify `auth_interceptor.dart` is in DioClient interceptor chain

### Issue: "Freezed files not generated"
**Fix**: Run `flutter pub run build_runner build --delete-conflicting-outputs`

### Issue: "OtpVerificationPage timer not working"
**Fix**: Timer is a local example; implement full timer logic for production

---

## Next Phase Integration (Phase 3)

Phase 3 will build on top of Phase 2:

```dart
// Phase 3 will have:
import 'package:TradeZentrum/src/features/tasks/tasks_exports.dart';

// Tasks will automatically use auth state:
final authState = ref.watch(authStateProvider);
if (authState case _Authenticated(:final authResponse)) {
  // Use authResponse.user and authResponse.accessToken
  // for tasks API calls
}
```

---

## Production Checklist

- [ ] Test login with real API
- [ ] Test OTP verification
- [ ] Test token persistence
- [ ] Test logout
- [ ] Test profile update
- [ ] Verify tokens stored securely
- [ ] Check error handling
- [ ] Test on real device
- [ ] Performance test (memory leaks)
- [ ] Security audit

---

## Support Commands

```bash
# Rebuild all generated files
flutter pub run build_runner build --delete-conflicting-outputs

# Run on device
flutter run

# Check for errors
flutter analyze

# Format code
dart format lib/

# Run tests (when ready)
flutter test
```

---

**Phase 2 is now integrated and ready for your app! 🚀**

