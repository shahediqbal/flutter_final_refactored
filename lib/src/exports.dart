// Core layer exports

// === Config ===
export 'config/environment.dart';
export 'config/app_config.dart';

// === Constants ===
export 'core/constants/api_endpoints.dart';
export 'core/constants/storage_keys.dart';
export 'core/constants/app_strings.dart';

// === Errors ===
export 'core/errors/exceptions.dart';
export 'core/errors/failures.dart';
export 'core/errors/result.dart';

// === Network ===
export 'core/network/dio_client.dart';
export 'core/network/interceptors/logging_interceptor.dart';
export 'core/network/interceptors/auth_interceptor.dart';
export 'core/network/interceptors/error_interceptor.dart';

// === Storage ===
export 'core/storage/storage_service.dart';

// === Location ===
export 'core/location/location_service.dart';

// === Theme ===
export 'core/theme/app_colors.dart';
export 'core/theme/app_theme.dart';

// === Utils ===
export 'core/utils/input_validator.dart';
export 'core/utils/constants.dart';
export 'core/utils/formatters.dart';

// === Logger ===
export 'core/logger/app_logger.dart';

// === Extensions ===
export 'core/extensions/extensions.dart';

// === Widgets ===
export 'core/widgets/app_widgets.dart';

// === Router ===
export 'router/app_router.dart';
