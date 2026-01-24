import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:TradeZentrum/src/core/utils/input_validator.dart';
import 'package:TradeZentrum/src/core/theme/app_colors.dart';
import '../providers/auth_state.dart';
import '../providers/auth_notifier.dart';

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref);
});

/// OTP verification page
class OtpVerificationPage extends ConsumerStatefulWidget {
  final String phone;

  const OtpVerificationPage({
    Key? key,
    required this.phone,
  }) : super(key: key);

  @override
  ConsumerState<OtpVerificationPage> createState() =>
      _OtpVerificationPageState();
}

class _OtpVerificationPageState extends ConsumerState<OtpVerificationPage> {
  late TextEditingController _otpController;
  late FocusNode _otpFocus;
  int _secondsRemaining = 120;

  @override
  void initState() {
    super.initState();
    _otpController = TextEditingController();
    _otpFocus = FocusNode();
  }

  @override
  void dispose() {
    _otpController.dispose();
    _otpFocus.dispose();
    super.dispose();
  }

  void _handleVerify() {
    final otp = _otpController.text.trim();

    if (otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter OTP')),
      );
      return;
    }

    final otpError = InputValidator.validateOTP(otp);
    if (otpError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(otpError)),
      );
      return;
    }

    ref.read(authStateProvider.notifier).verifyOtp(
          phone: widget.phone,
          otp: otp,
        );
  }

  void _handleResendOtp() {
    ref.read(authStateProvider.notifier).getOtp(phone: widget.phone);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final isLoading = authState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );

    // Listen for auth state changes
    ref.listen(authStateProvider, (previous, next) {
      next.whenOrNull(
        success: (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('OTP verified!')),
          );
          // TODO: Navigate to home page
        },
        authenticated: (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Logged in successfully!')),
          );
          // TODO: Navigate to home page
        },
        otpSent: (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('OTP resent to your phone')),
          );
        },
        error: (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(failure.toString())),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify OTP'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title
                Text(
                  'Enter Verification Code',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),

                // Subtitle
                Text(
                  'We sent a 6-digit code to ${widget.phone}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                ),
                const SizedBox(height: 40),

                // OTP field
                TextFormField(
                  controller: _otpController,
                  focusNode: _otpFocus,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: InputDecoration(
                    labelText: 'OTP Code',
                    hintText: '000000',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    counterText: '',
                  ),
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) {
                    _otpFocus.unfocus();
                    if (!isLoading) _handleVerify();
                  },
                  enabled: !isLoading,
                ),
                const SizedBox(height: 40),

                // Verify button
                ElevatedButton(
                  onPressed: isLoading ? null : _handleVerify,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.primary,
                    disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isLoading ? 'Verifying...' : 'Verify',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Resend OTP section
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Didn\'t receive code?',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: isLoading || _secondsRemaining > 0
                            ? null
                            : _handleResendOtp,
                        child: Text(
                          _secondsRemaining > 0
                              ? 'Resend in ${_secondsRemaining}s'
                              : 'Resend OTP',
                          style: TextStyle(
                            color: _secondsRemaining > 0
                                ? Colors.grey
                                : AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
