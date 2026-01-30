import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/firebase/auth_service.dart';
import '../../theme/colors.dart';
import '../../theme/theme.dart';

Future<void> showLogoutDialog(BuildContext context) async {
  final theme = Theme.of(context);
  final navigator = Navigator.of(context);
  final title = 'App.Logout.Title'.tr();
  final message = 'App.Logout.Message'.tr();
  final cancelLabel = 'App.Logout.Cancel'.tr();

  await showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'LogOut',
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => navigator.pop(context),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: Container(color: Colors.black.withValues(alpha: 0.35)),
              ),
            ),
          ),
          Center(
            child: Material(
              elevation: 8,
              shadowColor: Colors.black.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(24),
              color: theme.colorScheme.surface,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 501, maxWidth: 501),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        title,
                        style: AppTheme.textDisplaySmSemibold.copyWith(color: neutralColor800),
                      ),
                      const SizedBox(height: 12),
                      Text(message, style: AppTheme.textSmRegular.copyWith(color: neutralColor700)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 44,
                              child: TextButton(
                                onPressed: () => navigator.pop(context),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  backgroundColor: theme.colorScheme.outline.withValues(
                                    alpha: 0.07,
                                  ),
                                  foregroundColor: neutralColor700,
                                ),
                                child: Text(
                                  cancelLabel,
                                  style: AppTheme.textMdSemibold.copyWith(color: neutralColor700),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: SizedBox(
                              height: 44,
                              child: FilledButton(
                                onPressed: () async {
                                  navigator.pop(context);
                                  await AuthService.instance.signOut();
                                },
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  backgroundColor: red50,
                                  foregroundColor: red700,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.logout, size: 20, color: red700),
                                    const SizedBox(width: 8),
                                    Text(
                                      title,
                                      style: AppTheme.textMdSemibold.copyWith(color: red700),
                                    ),
                                  ],
                                ),
                              ),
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
        ],
      );
    },
  );
}
