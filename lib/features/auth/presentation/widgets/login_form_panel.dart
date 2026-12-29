import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/localization/failure_message.dart';
import '../../../../core/localization/l10n.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/login_controller.dart';
import '../layout/login_metrics.dart';

/// Logo, credentials form and footer.
class LoginFormPanel extends ConsumerStatefulWidget {
  const LoginFormPanel({required this.metrics, super.key});

  final LoginMetrics metrics;

  @override
  ConsumerState<LoginFormPanel> createState() => _LoginFormPanelState();
}

class _LoginFormPanelState extends ConsumerState<LoginFormPanel> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _passwordFocus = FocusNode();
  var _autovalidate = AutovalidateMode.disabled;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      // From here on, errors clear as soon as the user fixes them.
      setState(() => _autovalidate = AutovalidateMode.onUserInteraction);
      return;
    }
    FocusScope.of(context).unfocus();
    ref
        .read(loginControllerProvider.notifier)
        .signIn(username: _username.text, password: _password.text);
  }

  void _onStateChanged(LoginState? _, LoginState next) {
    if (next is LoginSucceeded) TextInput.finishAutofillContext();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(loginControllerProvider, _onStateChanged);
    final state = ref.watch(loginControllerProvider);
    final submitting = state is LoginSubmitting;
    final m = widget.metrics;
    final palette = context.palette;

    return ColoredBox(
      color: palette.glassSoft,
      child: Padding(
        padding: m.panelPadding,
        child: Form(
          key: _formKey,
          autovalidateMode: _autovalidate,
          child: AutofillGroup(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppHeader(
                  title: context.l10n.secureLogin,
                  titleStyle: context.text.headlineSmall!.copyWith(
                    fontSize: m.headerSize,
                  ),
                  gap: m.logoGap,
                  leading: Image.asset(
                    AppAssets.lgLogo,
                    height: m.logoHeight,
                    filterQuality: FilterQuality.medium,
                    semanticLabel: AppStrings.lgLogoLabel,
                  ),
                ),
                SizedBox(height: m.blockGap),
                AppTextField(
                  hint: context.l10n.username,
                  controller: _username,
                  enabled: !submitting,
                  autocorrect: false,
                  height: m.controlHeight,
                  fontSize: m.inputFontSize,
                  autofillHints: const [AutofillHints.username],
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) => _passwordFocus.requestFocus(),
                  validator: Validators.required(context.l10n.usernameRequired),
                ),
                SizedBox(height: m.fieldGap),
                AppPasswordField(
                  hint: context.l10n.password,
                  controller: _password,
                  focusNode: _passwordFocus,
                  enabled: !submitting,
                  height: m.controlHeight,
                  fontSize: m.inputFontSize,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  validator: Validators.required(
                    context.l10n.passwordRequired,
                    trim: false,
                  ),
                ),
                if (state is LoginFailed) ...[
                  SizedBox(height: m.fieldGap),
                  AppInlineError(failureMessage(context.l10n, state.failure)),
                ],
                SizedBox(height: m.sectionGap),
                AppButton(
                  label: context.l10n.signIn,
                  onPressed: _submit,
                  isLoading: submitting,
                  expand: true,
                  height: m.controlHeight,
                  fontSize: m.buttonFontSize,
                ),
                SizedBox(height: m.fieldGap * 0.3),
                Align(
                  alignment: Alignment.centerRight,
                  child: AppButton(
                    label: context.l10n.forgotPassword,
                    variant: AppButtonVariant.text,
                    foreground: palette.onGlassMuted,
                    height: m.isStacked ? AppSizes.minTapTarget : 40,
                    fontSize: m.linkSize,
                    padding: const EdgeInsets.only(left: AppSpacing.sm),
                    onPressed: () => AppDialog.message(
                      context,
                      title: context.l10n.forgotPassword,
                      message: context.l10n.forgotPasswordHelp,
                    ),
                  ),
                ),
                SizedBox(height: m.fieldGap * 0.6),
                _Footer(metrics: m),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.metrics});

  final LoginMetrics metrics;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      AppIcon(
        Icons.lock_rounded,
        size: AppIconSize.small,
        scale: metrics.footerSize / 15,
        color: context.palette.accentWarm,
      ),
      const SizedBox(width: AppSpacing.sm),
      Flexible(
        child: Text(
          AppStrings.copyright,
          style: context.text.bodySmall!.copyWith(
            fontSize: metrics.footerSize,
            color: context.palette.onGlassMuted,
          ),
        ),
      ),
    ],
  );
}
