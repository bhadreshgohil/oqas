import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_effects.dart';
import '../widgets/splash_background.dart';
import '../widgets/splash_brand.dart';

/// Plays the OQAS intro while the login imagery is decoded, then calls
/// [onFinished].
class SplashScreen extends StatefulWidget {
  const SplashScreen({required this.onFinished, super.key});

  final VoidCallback onFinished;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  /// A slow device should never be held on the splash by image decoding.
  static const Duration _preloadLimit = Duration(seconds: 4);

  late final _intro = AnimationController(
    vsync: this,
    duration: AppMotion.splashIntro,
  );
  late final _ambient = AnimationController(
    vsync: this,
    duration: AppMotion.splashAmbient,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    unawaited(_run(reduceMotion: MediaQuery.disableAnimationsOf(context)));
  }

  Future<void> _run({required bool reduceMotion}) async {
    final preload = Future.wait([
      precacheImage(const AssetImage(AppAssets.loginBackground), context),
      precacheImage(const AssetImage(AppAssets.lgLogo), context),
    ]).timeout(_preloadLimit, onTimeout: () => const []);

    if (reduceMotion) {
      _intro.value = 1;
      await Future<void>.delayed(AppMotion.splashReduced);
    } else {
      unawaited(_ambient.repeat());
      await _intro.forward();
    }
    await preload;
    if (mounted) widget.onFinished();
  }

  @override
  void dispose() {
    _intro.dispose();
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          SplashBackground(ambient: _ambient, intro: _intro),
          SafeArea(child: SplashBrand(intro: _intro)),
        ],
      ),
    ),
  );
}
