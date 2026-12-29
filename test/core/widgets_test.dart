import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oqas/core/theme/app_theme.dart';
import 'package:oqas/core/widgets/widgets.dart';

import '../helpers/test_app.dart';

void main() {
  for (final (name, theme) in [
    ('light', AppTheme.light),
    ('dark', AppTheme.dark),
  ]) {
    testWidgets('component library renders in the $name theme', (tester) async {
      tester.setScreen(const Size(320, 2000));
      await tester.pumpScreen(
        theme: theme,
        textScale: 1.5,
        Scaffold(
          body: ListView(
            children: [
              const AppHeader(title: 'Header', subtitle: 'Subtitle'),
              for (final variant in AppButtonVariant.values)
                AppButton(
                  label: variant.name,
                  variant: variant,
                  icon: Icons.add,
                  onPressed: () {},
                ),
              const AppButton(label: 'Disabled', onPressed: null),
              const AppDivider(label: 'or'),
              const AppCard(child: AppTextField(hint: 'Field')),
              const AppInlineError('Inline error'),
              const AppProgressBar(value: 0.5),
              const SizedBox(
                height: 400,
                child: AppEmptyView(title: 'Empty', message: 'No audits'),
              ),
              SizedBox(
                height: 400,
                child: AppErrorView(title: 'Error', onAction: () {}),
              ),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Error'), findsOneWidget);
    });
  }

  testWidgets('dropdown reports the chosen item', (tester) async {
    String? chosen;
    await tester.pumpScreen(
      Scaffold(
        body: AppDropdown<String>(
          hint: 'Line',
          items: const ['A', 'B'],
          itemLabel: (item) => 'Line $item',
          onChanged: (value) => chosen = value,
        ),
      ),
    );
    await tester.tap(find.byType(AppDropdown<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Line B').last);
    await tester.pumpAndSettle();
    expect(chosen, 'B');
  });
}
