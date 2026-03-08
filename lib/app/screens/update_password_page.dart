import 'package:TradeZentrum/app/components/custom_appbar.dart';
import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:TradeZentrum/app/utils/const_funtion.dart';
import 'package:TradeZentrum/src/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UpdatePasswordPage extends ConsumerStatefulWidget {
  final String title;
  const UpdatePasswordPage({super.key, required this.title});

  @override
  ConsumerState<UpdatePasswordPage> createState() => _UpdatePasswordPageState();
}

class _UpdatePasswordPageState extends ConsumerState<UpdatePasswordPage> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Validation Flags (using String to mimic legacy logic slightly)
  // "true": valid, "null": empty, "false" / "miss": invalid
  String _oldPasswordValidate = "";
  String _newPasswordValidate = "";
  String _confirmPasswordValidate = "";

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    final oldPass = _oldPasswordController.text;
    final newPass = _newPasswordController.text;
    final confirmPass = _confirmPasswordController.text;

    // Validate Old
    if (oldPass.isEmpty) {
      setState(() => _oldPasswordValidate = "null");
    } else if (oldPass.length < 2) {
      setState(() => _oldPasswordValidate = "false");
    } else {
      setState(() => _oldPasswordValidate = "true");
    }

    // Validate New
    RegExp passwordRegex = RegExp(passwordPattern);
    if (newPass.isEmpty) {
      setState(() => _newPasswordValidate = "null");
    } else if (!passwordRegex.hasMatch(newPass)) {
      setState(() => _newPasswordValidate = "false");
    } else {
      setState(() => _newPasswordValidate = "true");
    }

    // Validate Confirm
    if (confirmPass.isEmpty) {
      setState(() => _confirmPasswordValidate = "null");
    } else if (newPass != confirmPass) {
      setState(() => _confirmPasswordValidate = "miss");
    } else {
      setState(() => _confirmPasswordValidate = "same");
    }

    // Check all valid
    if (_oldPasswordValidate == "true" &&
        _newPasswordValidate == "true" &&
        _confirmPasswordValidate == "same") {
      ref.read(authProvider.notifier).updatePassword(
            oldPassword: oldPass,
            newPassword: newPass,
            endPoint: ApiUrl().updatePasswordUrl,
          );
    } else {
      // Clear only if completely invalid? Legacy cleared on error which is harsh.
      // The legacy code cleared fields in the `else` block of validation.
      // I'll assume we want to clear fields if validation fails ON SUBMIT (legacy behavior)
      // although that is bad UX. I will keep fields but show errors.
      // Wait, legacy code:
      // } else {
      //   authController.oldPasswordValidate.value = "null"; ...
      //   authController.oldPasswordTextEditingController.value.clear(); ...
      // }
      // This forces user to re-type everything if they missed one thing!
      // I will IMPROVE this by NOT clearing, just showing errors.
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    // Listen for navigation target after password update
    ref.listen<AuthState>(authProvider, (previous, next) {
      final target = next.navigationTarget;
      if (target != null) {
        ref.read(authProvider.notifier).clearNavigationTarget();
        goRouter.go(target);
      }
    });

    // If server returned wrong password error for old password
    String? serverOldPassError = authState.wrongPasswordMessage;

    // Determine error text for Old Password
    String oldPassErrorText = "";
    if (_oldPasswordValidate == "false") {
      oldPassErrorText = "Old password must be at least 2 characters";
    } else if (_oldPasswordValidate == "null") {
      oldPassErrorText = "Please enter your password";
    } else if (serverOldPassError != null) {
      oldPassErrorText = serverOldPassError;
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        Navigator.pop(context);
      },
      child: InternetConnectivity(
        child: Scaffold(
            appBar: PreferredSize(
                preferredSize: const Size.fromHeight(50.0),
                child: CustomAppBar(
                  toPage: "UpdatePasswordPage",
                  // Override back tap to avoid calls to AuthController
                  onBackTap: () => Navigator.pop(context),
                )),
            body: Padding(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    // OLD PASSWORD
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Old Password"),
                        TextFormField(
                          controller: _oldPasswordController,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.normal),
                          cursorColor: Colors.black,
                          obscureText: false,
                          onChanged: (value) {
                            // Re-validate on change
                            setState(() {
                              if (value.length >= 2) {
                                _oldPasswordValidate = "true";
                              } else if (value.isEmpty) {
                                _oldPasswordValidate = "null";
                              } else {
                                _oldPasswordValidate = "false";
                              }
                            });
                          },
                          decoration: _buildInputDecoration(),
                        ),
                        // Error Text
                        if (oldPassErrorText.isNotEmpty &&
                            (_oldPasswordValidate != "true" ||
                                serverOldPassError != null))
                          _buildErrorText(oldPassErrorText),
                      ],
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height / 100),

                    // NEW PASSWORD
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("New Password"),
                        TextFormField(
                          controller: _newPasswordController,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.normal),
                          cursorColor: Colors.black,
                          onChanged: (value) {
                            setState(() {
                              RegExp passwordRegex = RegExp(passwordPattern);
                              if (passwordRegex.hasMatch(value)) {
                                _newPasswordValidate = "true";
                              } else if (value.isEmpty) {
                                _newPasswordValidate = "null";
                              } else {
                                _newPasswordValidate = "false";
                              }
                            });
                          },
                          decoration: _buildInputDecoration(),
                        ),
                        if (_newPasswordValidate == "false" ||
                            _newPasswordValidate == "null")
                          _buildErrorText(_newPasswordValidate == "false"
                              ? "must contain atleaset a number, an uppercase letter and any symbol(!#\$%&'()*+,-./:;<=>?@[]^_`{|}~)"
                              : "Please enter your new password")
                      ],
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height / 100),

                    // CONFIRM PASSWORD
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Confirm Password"),
                        TextFormField(
                          controller: _confirmPasswordController,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.normal),
                          cursorColor: Colors.black,
                          onChanged: (value) {
                            setState(() {
                              if (value.isEmpty) {
                                _confirmPasswordValidate = "null";
                              } else if (value != _newPasswordController.text) {
                                _confirmPasswordValidate = "miss";
                              } else {
                                _confirmPasswordValidate = "same";
                              }
                            });
                          },
                          decoration: _buildInputDecoration(),
                        ),
                        if (_confirmPasswordValidate == "miss" ||
                            _confirmPasswordValidate == "null")
                          _buildErrorText(_confirmPasswordValidate == "miss"
                              ? "Password must match"
                              : "Confirm password is a required field"),
                      ],
                    ),

                    SizedBox(height: MediaQuery.of(context).size.height / 16),

                    // Generic Error (SnackBar or Text)
                    if (authState.errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          authState.errorMessage!,
                          style: const TextStyle(
                              color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ),

                    // BUTTON
                    InkWell(
                      onTap: authState.isLoading ? null : _validateAndSubmit,
                      child: Container(
                          decoration: BoxDecoration(
                              color: ColorConstant().baseColor,
                              borderRadius: BorderRadius.circular(15)),
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 20,
                          child: Center(
                              child: authState.isLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white)
                                  : const Text(
                                      "Update Password",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontSize: 16.0,
                                      ),
                                    ))),
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 8, 8),
      child: RichText(
        text: TextSpan(
          text: text,
          style: const TextStyle(
            fontWeight: FontWeight.normal,
            color: Colors.black,
            fontSize: 18.0,
          ),
          children: const <TextSpan>[
            TextSpan(
              text: '*',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.red,
                fontSize: 18.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration() {
    return InputDecoration(
      fillColor: const Color(0xFFE8F0FE),
      filled: true,
      contentPadding:
          const EdgeInsets.symmetric(vertical: 0.0, horizontal: 10.0),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(
          color: Colors.grey.withValues(alpha: 0.2), // Updated from withOpacity
          width: 2.0,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(
          color: Colors.grey.withValues(alpha: 0.2),
          width: 2.0,
        ),
      ),
    );
  }

  Widget _buildErrorText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.red,
          fontSize: 16.0,
        ),
      ),
    );
  }
}
