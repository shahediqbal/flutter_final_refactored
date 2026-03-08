import 'dart:developer' as dev;

import 'package:TradeZentrum/app/controller/auth_provider.dart'; // Import Riverpod Auth Provider
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';
import 'package:TradeZentrum/app/services/api_env.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:TradeZentrum/src/router/app_router.dart';
import 'package:double_tap_to_exit/double_tap_to_exit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  String? _usernameError;
  String? _passwordError;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();

    // Load credentials if remembered
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final credentials =
          await ref.read(authProvider.notifier).loadRememberedCredentials();
      if (credentials.containsKey('email')) {
        _emailController.text = credentials['email']!;
        if (credentials.containsKey('password')) {
          _passwordController.text = credentials['password']!;
        }
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    dev.log("=== LOGIN BUTTON TAPPED ===", name: 'LOGIN');
    setState(() {
      _usernameError =
          _emailController.text.isEmpty ? "Please enter your username" : null;
      _passwordError = _passwordController.text.isEmpty
          ? "Please enter your password"
          : null;
    });

    if (_usernameError == null && _passwordError == null) {
      dev.log("=== CALLING AUTH PROVIDER SIGNIN ===", name: 'LOGIN');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Signing in...'), duration: Duration(seconds: 1)),
      );
      ref.read(authProvider.notifier).signIn(
            username: _emailController.text,
            password: _passwordController.text,
            endPoint: ApiUrl().signInUrl,
            context: context,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    // Listen for error messages and show SnackBar
    ref.listen<AuthState>(authProvider, (previous, next) {
      // Navigate when notifier sets a navigation target
      final target = next.navigationTarget;
      if (target != null) {
        ref.read(authProvider.notifier).clearNavigationTarget();
        goRouter.go(target);
        return;
      }

      // Show error SnackBar if there's a new error
      final errorMsg = next.wrongUsernameMessage ??
          next.wrongPasswordMessage ??
          next.errorMessage;
      if (errorMsg != null && errorMsg.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    });

    // Merge local validation with server errors
    final usernameDisplayError =
        _usernameError ?? authState.wrongUsernameMessage;
    final passwordDisplayError =
        _passwordError ?? authState.wrongPasswordMessage;

    return DoubleTapToExit(
      snackBar: const SnackBar(
        content: Text('Tap again to exit !'),
      ),
      child: InternetConnectivity(
        child: SafeArea(
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(
                        Radius.circular(12.0),
                      ),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          "assets/logo.png",
                          height: 50,
                          width: 80,
                          alignment: Alignment.topLeft,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Sign in to your account",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 24.0,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Generic Error Message
                        if (authState.errorMessage != null)
                          Container(
                            padding: const EdgeInsets.all(8),
                            margin: const EdgeInsets.only(bottom: 10),
                            color: Colors.red.withValues(alpha: 0.1),
                            child: Text(
                              authState.errorMessage!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),

                        // Username Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0.0, 8, 8, 8),
                              child: RichText(
                                text: const TextSpan(
                                  text: 'Username',
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black,
                                    fontSize: 18.0,
                                  ),
                                  children: <TextSpan>[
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
                            ),
                            TextFormField(
                              controller: _emailController,
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal),
                              cursorColor: Colors.black,
                              onChanged: (value) {
                                if (_usernameError != null) {
                                  setState(() => _usernameError = null);
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "username",
                                fillColor: const Color(0xFFE8F0FE),
                                filled: true,
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 10.0),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.0),
                                  borderSide: BorderSide(
                                    color: Colors.grey.withValues(alpha: 0.2),
                                    width: 2.0,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.0),
                                  borderSide: BorderSide(
                                    color: usernameDisplayError != null
                                        ? Colors.red.withValues(alpha: 0.2)
                                        : Colors.grey.withValues(alpha: 0.2),
                                    width: 2.0,
                                  ),
                                ),
                              ),
                            ),
                            if (usernameDisplayError != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  usernameDisplayError,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                          ],
                        ),

                        SizedBox(
                          height: MediaQuery.of(context).size.height / 100,
                        ),

                        // Password Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0.0, 8, 8, 8),
                              child: RichText(
                                text: const TextSpan(
                                  text: 'Password',
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black,
                                    fontSize: 18.0,
                                  ),
                                  children: <TextSpan>[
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
                            ),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: !authState.eyeVisibility,
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal),
                              cursorColor: Colors.black,
                              onChanged: (value) {
                                if (_passwordError != null) {
                                  setState(() => _passwordError = null);
                                }
                              },
                              decoration: InputDecoration(
                                suffixIcon: InkWell(
                                  onTap: () =>
                                      authNotifier.toggleEyeVisibility(),
                                  child: Icon(authState.eyeVisibility
                                      ? Icons.visibility
                                      : Icons.visibility_off),
                                ),
                                hintText: "password",
                                fillColor: const Color(0xFFE8F0FE),
                                filled: true,
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 10.0),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.0),
                                  borderSide: BorderSide(
                                    color: Colors.grey.withValues(alpha: 0.2),
                                    width: 2.0,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.0),
                                  borderSide: BorderSide(
                                    color: passwordDisplayError != null
                                        ? Colors.red.withValues(alpha: 0.2)
                                        : Colors.grey.withValues(alpha: 0.2),
                                    width: 2.0,
                                  ),
                                ),
                              ),
                            ),
                            if (passwordDisplayError != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  passwordDisplayError,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Remember Me & Forgot Password
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Checkbox(
                                      value: authState.rememberMe,
                                      onChanged: (value) => authNotifier
                                          .toggleRememberMe(value ?? false),
                                      activeColor: ColorConstant().baseColor,
                                      checkColor: Colors.white,
                                    ),
                                    const Text("Remember Me",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12)),
                                  ],
                                ),
                                // Forgot Password Link
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          shape: const RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(0.0))),
                                          content: const SizedBox(
                                            height: 150,
                                            child: Column(
                                              children: [
                                                Icon(
                                                  Icons.error_outline,
                                                  size: 80,
                                                  color: Color(0xFFed6c02),
                                                ),
                                                SizedBox(
                                                  height: 16,
                                                ),
                                                Text(
                                                  "PASSWORD ISSUE!!!",
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                                Text(
                                                  "Contact to the Administrator!",
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ],
                                            ),
                                          ),
                                          actions: <Widget>[
                                            ElevatedButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              style: ButtonStyle(
                                                  shape: WidgetStateProperty.all<
                                                      RoundedRectangleBorder>(
                                                    const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.zero,
                                                    ),
                                                  ),
                                                  backgroundColor:
                                                      const WidgetStatePropertyAll(
                                                          Color(0xFFed6c02))),
                                              child: const Text(
                                                "Ok",
                                                style: TextStyle(
                                                    color: Colors.white),
                                              ),
                                            )
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: const Text(
                                    "Forget Password?",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red,
                                      fontSize: 12.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const Text(
                              "By signing in, you agree with our policy and usages terms",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 12.0,
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Login Button
                            InkWell(
                              onTap: authState.isLoading
                                  ? null
                                  : _validateAndSubmit,
                              child: Container(
                                decoration: BoxDecoration(
                                    color: ColorConstant().baseColor,
                                    borderRadius: BorderRadius.circular(15)),
                                width: MediaQuery.of(context).size.width,
                                height: 50,
                                child: Center(
                                    child: authState.isLoading
                                        ? const CircularProgressIndicator(
                                            color: Colors.white)
                                        : const Text(
                                            "Sign In",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                              fontSize: 16.0,
                                            ),
                                          )),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
