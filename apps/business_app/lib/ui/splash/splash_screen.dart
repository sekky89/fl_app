import 'package:design_system/design_system.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Semantics(
      identifier: ScreenAutomationIds.splash.value,
      container: true,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.qr_code_scanner_rounded, size: 72, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: AppSpacing.medium),
            Text('FieldFlow', style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
    ),
  );
}
