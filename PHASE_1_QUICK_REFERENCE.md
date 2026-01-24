# Phase 1 Quick Reference Guide

## 🚀 Quick Start

### Import Everything
```dart
// Single import gets everything from Phase 1
import 'package:TradeZentrum/src/exports.dart';
```

## 🔧 Common Usage Examples

### 1. Error Handling (Result<T>)
```dart
// In repository
Future<Result<User>> getUser(String id) async {
  try {
    final response = await dioClient.get('/user/$id');
    return Result.success(User.fromJson(response.data));
  } on DioException catch (e) {
    return Result.failure(failure: Failure.network(message: e.message ?? 'Network error'));
  }
}

// In UI
final result = await userRepository.getUser('123');
result.fold(
  (failure) => print('Error: ${failure.message}'),
  (user) => print('User: ${user.name}'),
);

// Or check state
if (result.isSuccess) {
  final user = result.getOrNull();
}
```

### 2. Environment Switching
```dart
// Dev
EnvironmentConfig.currentEnvironment = Environment.development;

// Production
EnvironmentConfig.currentEnvironment = Environment.production;

// Get current URL
String baseUrl = EnvironmentConfig.baseUrl; // Automatically switches
```

### 3. API Calls
```dart
// Use centralized endpoints (no hardcoding)
final response = await dioClient.get(
  ApiEndpoints.getTasks,  // Already includes base URL
  queryParameters: {'page': 1},
);
```

### 4. Storage Operations
```dart
final storage = StorageService();
await storage.initialize();

// Regular storage
await storage.saveString('email', 'user@example.com');
String? email = storage.readString('email');

// Secure storage (encrypted)
await storage.saveSecure('token', 'abc123');
String? token = await storage.readSecure('token');
```

### 5. Location Services
```dart
// Check permission
bool hasPermission = await locationService.checkPermission();

// Request permission
bool granted = await locationService.requestPermission();

// Get current location
try {
  Position position = await locationService.getCurrentLocation();
  print('Lat: ${position.latitude}, Long: ${position.longitude}');
} catch (e) {
  print('Error: $e');
}

// Stream of locations
locationService.getLocationStream().listen((position) {
  print('Updated location: ${position.latitude}');
});
```

### 6. Input Validation
```dart
// Email
String? error = InputValidator.validateEmail('user@example.com');

// OTP
error = InputValidator.validateOTP('123456');

// Custom validators
var validator = InputValidator.minLength(6);
error = validator('abc'); // Returns error message
```

### 7. Logging
```dart
AppLogger.debug('Debug message');
AppLogger.info('Info message');
AppLogger.warning('Warning message');
AppLogger.error('Error occurred', error: exception, stackTrace: stack);

// With extra data
AppLogger.info('User logged in', extra: {'userId': 123, 'email': 'user@example.com'});
```

### 8. UI Components
```dart
// Loading overlay
LoadingOverlay(
  isLoading: isLoading,
  message: 'Please wait...',
  child: YourContent(),
)

// Error widget
ErrorWidget(
  message: 'Something went wrong',
  onRetry: () => fetchData(),
)

// Empty state
EmptyStateWidget(
  title: 'No tasks found',
  subtitle: 'Create your first task to get started',
  icon: Icons.task_alt,
  onRefresh: () => fetchTasks(),
)

// Snackbars
SnackBarHelper.showSuccess(context, 'Login successful!');
SnackBarHelper.showError(context, 'Invalid credentials');
SnackBarHelper.showInfo(context, 'Welcome back!');
```

### 9. Theme & Colors
```dart
// In ThemeData
theme: AppTheme.lightTheme(),

// Use colors
Container(
  color: AppColors.primary,
  child: Text(
    'Hello',
    style: TextStyle(color: AppColors.white),
  ),
)
```

### 10. Date/Number Formatting
```dart
// Date formatting
String formatted = DateTimeFormatter.toDateString(DateTime.now());  // "Jan 01, 2025"
String time = DateTimeFormatter.toTimeString(DateTime.now());       // "14:30"
String relative = DateTimeFormatter.getRelativeTime(dateTime);      // "2 hours ago"

// Number formatting
String number = NumberFormatter.formatNumber(1234567);              // "1,234,567"
String currency = NumberFormatter.formatCurrency(99.99);            // "$99.99"
String percentage = NumberFormatter.formatPercentage(85.5);         // "85.50%"
String fileSize = NumberFormatter.formatFileSize(1024000);          // "1000.00 KB"
```

### 11. Extensions
```dart
// String extensions
'test@example.com'.isValidEmail();       // true
'password123'.isStrongPassword();         // depends on pattern
'user_name'.capitalize();                 // "User_name"
'hello world'.toTitleCase();              // "Hello World"
'123'.isNumeric();                        // true

// List extensions
List list = [1, 2, 3];
bool isEmpty = list.isEmpty;              // false
bool isNotEmpty = list.isNotEmpty;        // true
var first = list.getFirstOrNull();        // 1

// Duration extensions
Duration d = Duration(hours: 1, minutes: 30, seconds: 45);
String readable = d.toReadableString();   // "1 h 30 m 45 s"
```

### 12. Screen Size Helpers
```dart
bool isMobile = ScreenSize.isMobile(context);          // true/false
bool isTablet = ScreenSize.isTablet(context);          // true/false
double width = ScreenSize.width(context);              // 400.0
double height = ScreenSize.height(context);            // 800.0
double pixelRatio = ScreenSize.devicePixelRatio(context); // 3.0

// Responsive padding
EdgeInsets padding = ResponsivePadding.all(context);   // Adapts to screen size
```

## 📦 File Locations

```
Config
  └─ src/config/

Constants
  └─ src/core/constants/

Error Handling
  └─ src/core/errors/

Network
  └─ src/core/network/

Services
  ├─ src/core/storage/
  ├─ src/core/location/
  └─ src/core/logger/

UI
  └─ src/core/theme/
  └─ src/core/widgets/

Utils
  └─ src/core/utils/

Routing
  └─ src/router/
```

## 🎯 Common Patterns

### Repository Pattern with Result<T>
```dart
class UserRepository {
  final DioClient _dio;
  
  UserRepository(this._dio);
  
  Future<Result<User>> getUser(String id) async {
    try {
      final response = await _dio.get('${ApiEndpoints.getUser}/$id');
      return Result.success(User.fromJson(response.data));
    } catch (e) {
      return Result.failure(failure: Failure.server(message: 'Failed to fetch user'));
    }
  }
}
```

### Riverpod Provider (Phase 2 example)
```dart
final userProvider = FutureProvider<User>((ref) async {
  final repo = ref.watch(userRepositoryProvider);
  final result = await repo.getUser('123');
  return result.fold(
    (failure) => throw Exception(failure.message),
    (user) => user,
  );
});
```

### Consumer Widget (Phase 2 example)
```dart
class UserProfile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProvider);
    
    return userAsync.when(
      data: (user) => Text(user.name),
      loading: () => CircularProgressIndicator(),
      error: (err, stack) => Text('Error: $err'),
    );
  }
}
```

## ⚡ Pro Tips

1. **Always use Result<T>** instead of throwing exceptions
2. **Use centralized constants** - never hardcode strings/URLs
3. **Leverage extensions** - they make code cleaner
4. **Use Riverpod providers** for state management
5. **Log important operations** with AppLogger
6. **Use StorageService** for all storage needs
7. **Validate input** before using InputValidator
8. **Use theme colors** instead of hardcoding colors
9. **Use formatters** for consistent formatting
10. **Keep services** in core layer, UI in presentation layer

## 📱 Two-Server Setup

### Development
```dart
EnvironmentConfig.currentEnvironment = Environment.development;
// URL: https://octopi.algologix.com.bd/api/
```

### Production
```dart
EnvironmentConfig.currentEnvironment = Environment.production;
// URL: https://api.tradezentrum.com/api/
```

### Switching (e.g., in settings screen)
```dart
onPressed: () {
  EnvironmentConfig.currentEnvironment = 
    EnvironmentConfig.isDev ? Environment.production : Environment.development;
  // Restart app or rebuild affected providers
}
```

## 🔄 Data Flow Example

```
User Input (UI)
    ↓
InputValidator.validate()
    ↓
Use Case (Phase 2)
    ↓
Repository.method()
    ↓
DioClient.get/post/put/delete()
    ↓
Logging Interceptor (logs request)
    ↓
Auth Interceptor (adds token)
    ↓
API Response
    ↓
Error Interceptor (logs response)
    ↓
Logging Interceptor (logs response)
    ↓
Result<T> (success/failure)
    ↓
UI Update (ConsumerWidget)
```

## ✅ Before Using Phase 1

1. ✅ Run `flutter pub get`
2. ✅ Run `flutter pub run build_runner build`
3. ✅ Verify no compilation errors
4. ✅ Initialize StorageService in main()

## 🚀 Next: Phase 2

Phase 2 will add:
- Authentication module
- Domain layer with use cases
- Data layer with repositories
- Presentation layer with Riverpod providers
- ConsumerWidgets for UI

All Phase 1 infrastructure is ready!
