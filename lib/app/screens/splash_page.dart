import 'dart:async';
import 'package:TradeZentrum/app/controller/auth_provider.dart';
import 'package:TradeZentrum/app/utils/color_const.dart';
import 'package:TradeZentrum/src/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  double _progressValue = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Precache images for faster loading throughout the app
    precacheImage(const AssetImage('assets/logo.png'), context);
    precacheImage(const AssetImage('assets/img_no_internet.jpg'), context);
    precacheImage(const AssetImage('assets/ic_add_transport.png'), context);
  }

  void _startTimer() {
    const duration = Duration(milliseconds: 1000); // Update every second
    _timer = Timer.periodic(duration, (time) {
      if (_progressValue >= 100) {
        _timer?.cancel();
        // Trigger initial check logic after animation completes
        ref.read(authProvider.notifier).checkAppStart();
      } else {
        setState(() {
          _progressValue += 30.0;
          if (_progressValue > 100) _progressValue = 100;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Listen for navigation target set by AuthNotifier
    ref.listen<AuthState>(authProvider, (previous, next) {
      final target = next.navigationTarget;
      if (target != null) {
        ref.read(authProvider.notifier).clearNavigationTarget();
        goRouter.go(target);
      }
    });

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/logo.png",
                height: 150,
                width: 200,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 100.0, vertical: 8.0),
                child: LinearProgressIndicator(
                  minHeight: 5,
                  value: _progressValue / 100,
                  backgroundColor: Colors.grey[300],
                  valueColor:
                      AlwaysStoppedAnimation<Color>(ColorConstant().baseColor),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
