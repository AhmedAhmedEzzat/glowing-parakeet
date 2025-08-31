import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/login_view');
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Center(
      child: Image.asset(
        AppAssets.appLogoIcon,height: 185,
      ),
    ),
    );
  }
}
