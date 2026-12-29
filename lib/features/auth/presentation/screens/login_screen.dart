import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/widgets/widgets.dart';
import '../layout/login_metrics.dart';
import '../widgets/login_brand_panel.dart';
import '../widgets/login_form_panel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  /// Keeps typed text when rotation moves the form to another layout.
  final _formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final metrics = LoginMetrics.of(
      MediaQuery.viewPaddingOf(context).deflateSize(MediaQuery.sizeOf(context)),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      // The photo stays outside the Scaffold so the keyboard never resizes it.
      child: Stack(
        fit: StackFit.expand,
        children: [
          _Background(stacked: metrics.isStacked),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(metrics.margin),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: metrics.cardWidth,
                      minHeight: metrics.cardMinHeight,
                    ),
                    child: AppGlassCard(
                      child: _Panels(metrics: metrics, formKey: _formKey),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Panels extends StatelessWidget {
  const _Panels({required this.metrics, required this.formKey});

  final LoginMetrics metrics;
  final Key formKey;

  @override
  Widget build(BuildContext context) {
    final brand = LoginBrandPanel(metrics: metrics);
    final form = LoginFormPanel(key: formKey, metrics: metrics);

    if (metrics.isStacked) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          brand,
          AppDivider(color: context.palette.glassBorder),
          form,
        ],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: brand),
          AppDivider.vertical(color: context.palette.glassBorder),
          Expanded(child: form),
        ],
      ),
    );
  }
}

class _Background extends StatelessWidget {
  const _Background({required this.stacked});

  final bool stacked;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.night,
        image: DecorationImage(
          image: const AssetImage(AppAssets.loginBackground),
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          // Narrow screens show the robot arm at the left of the photo.
          alignment: stacked ? Alignment.centerLeft : Alignment.center,
          colorFilter: ColorFilter.mode(
            context.palette.photoScrim,
            BlendMode.srcATop,
          ),
        ),
      ),
    ),
  );
}
