// ignore_for_file: library_private_types_in_public_api

import 'package:TradeZentrum/app/components/custom_appbar.dart';
import 'package:TradeZentrum/app/controller/task_provider.dart';
import 'package:TradeZentrum/app/screens/connectivity/internet_connectivity.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class MobileNumberVerifyPage extends ConsumerStatefulWidget {
  final String taskId;
  const MobileNumberVerifyPage({super.key, required this.taskId});

  @override
  _MobileNumberVerifyPageState createState() => _MobileNumberVerifyPageState();
}

class _MobileNumberVerifyPageState
    extends ConsumerState<MobileNumberVerifyPage> {
  final TextEditingController _mobileController = TextEditingController();
  final OtpFieldController _otpController = OtpFieldController();
  String _otpValue = "";
  String _phoneError = "";

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  void _clearAndPop() {
    Navigator.pop(context);
  }

  String _formatTime(int totalSeconds) {
    String minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    String seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    // Assuming ActivityType.up (0) as this was previously UpActivityTaskController
    final provider = taskProvider(
        (taskId: widget.taskId, activityType: ActivityType.up.index));
    final taskState = ref.watch(provider);
    final notifier = ref.read(provider.notifier);

    ref.listen(provider, (prev, next) {
      if (!prev!.isOtpVerified && next.isOtpVerified) {
        if (mounted) {
          Navigator.pop(context);
        }
      }
    });

    final theme = Theme.of(context);
    final showPhoneInput =
        taskState.otpTimeDuration == 1800 || taskState.otpTimeDuration == 0;

    return InternetConnectivity(
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, dynamic result) {
          if (didPop) return;
          _clearAndPop();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(50.0),
            child: CustomAppBar(
              toPage: "MobileNumberVerifyPage",
              pageTitle: "Verify Mobile Number",
              appBarBgColor: Colors.white,
              onBackTap: _clearAndPop,
            ),
          ),
          body: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- Phone Number Input Section ---
                  Visibility(
                    visible: showPhoneInput && !taskState.isOtpSent,
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/otp_verification_image.jpg",
                          width: 250,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "OTP Verification",
                            style: theme.textTheme.displaySmall,
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Enter your mobile number to send one time password",
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          keyboardType: TextInputType.number,
                          controller: _mobileController,
                          onChanged: (value) {
                            setState(() {
                              if (value.isEmpty) {
                                _phoneError = 'Phone number is required';
                              } else if (value.length != 11) {
                                _phoneError = "Use valid phone number";
                              } else {
                                _phoneError = "";
                              }
                            });
                          },
                          decoration: InputDecoration(
                            isDense: true,
                            prefix: const Text(
                              "+88 ",
                              style:
                                  TextStyle(color: Colors.black, fontSize: 16),
                            ),
                            hintText: "Enter mobile number",
                            labelText: 'Number',
                            alignLabelWithHint: true,
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              borderSide:
                                  BorderSide(color: ColorConstant().baseColor),
                            ),
                            border: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12.0)),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12.0)),
                              borderSide:
                                  BorderSide(color: Colors.purple, width: 0.5),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Visibility(
                            visible: _phoneError.isNotEmpty ||
                                taskState.otpErrorMessage.isNotEmpty,
                            child: Text(
                              _phoneError.isNotEmpty
                                  ? _phoneError
                                  : taskState.otpErrorMessage,
                              style: const TextStyle(
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 42,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_mobileController.text.isEmpty) {
                                setState(() {
                                  _phoneError = "Mobile number is required";
                                });
                                return;
                              }
                              // Add Prefix? Original: "88"+text
                              notifier.getOtp(
                                  number: "88${_mobileController.text}");
                            },
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                  ColorConstant().baseColor),
                            ),
                            child: const Text("Send"),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // --- OTP Verification Section ---
                  Visibility(
                    visible: taskState.isOtpSent || (!showPhoneInput),
                    child: Column(
                      children: [
                        Text(
                          "Verification Code",
                          style: theme.textTheme.displaySmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "We have send an one time password\non your mobile number",
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 40),
                        OTPTextField(
                          controller: _otpController,
                          length: 4,
                          width: MediaQuery.of(context).size.width,
                          fieldWidth: 50,
                          style: const TextStyle(fontSize: 17),
                          textFieldAlignment: MainAxisAlignment.spaceAround,
                          fieldStyle: FieldStyle.box,
                          onCompleted: (pin) {
                            setState(() {
                              _otpValue = pin;
                            });
                          },
                        ),
                        const SizedBox(height: 40),
                        const Text("Didn't you receive code?"),
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            "You may request a new code in ${_formatTime(taskState.otpTimeDuration)}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Visibility(
                              visible: taskState.otpErrorMessage.isNotEmpty,
                              child: Text(
                                taskState.otpErrorMessage,
                                style: const TextStyle(color: Colors.red),
                              )),
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          height: 42,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_otpValue.length == 4) {
                                notifier.verifyOtp(otp: _otpValue);
                              }
                            },
                            child: const Text("Verify"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
