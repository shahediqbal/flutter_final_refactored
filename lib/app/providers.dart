import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:TradeZentrum/app/repository/auth_repository.dart';
import 'package:TradeZentrum/app/repository/home_repository.dart';
import 'package:TradeZentrum/app/repository/task_details_repository.dart';
import 'package:TradeZentrum/app/services/api_services.dart';

/// Tracks soSystemNo values for which OTP has been verified.
/// When one task in a group (same soSystemNo) has OTP verified,
/// other tasks in the same group don't require OTP verification.
class VerifiedOtpNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  /// Add a soSystemNo to the verified set
  void markVerified(String? soSystemNo) {
    if (soSystemNo != null && soSystemNo.isNotEmpty) {
      state = {...state, soSystemNo};
    }
  }

  /// Check if a soSystemNo is already verified
  bool isVerified(String? soSystemNo) {
    if (soSystemNo == null || soSystemNo.isEmpty) return false;
    return state.contains(soSystemNo);
  }

  /// Clear all verified (e.g., on logout)
  void clear() {
    state = {};
  }
}

final verifiedOtpProvider =
    NotifierProvider<VerifiedOtpNotifier, Set<String>>(VerifiedOtpNotifier.new);

// ApiService Provider — single instance shared by all repositories
final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

// Repository Providers
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.read(apiServiceProvider));
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(ref.read(apiServiceProvider));
});

final taskDetailsRepositoryProvider = Provider<TaskDetailsRepository>((ref) {
  return TaskDetailsRepository(ref.read(apiServiceProvider));
});
