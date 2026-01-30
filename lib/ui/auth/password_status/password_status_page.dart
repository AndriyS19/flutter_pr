import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/colors.dart';
import '../auth_base_widget.dart';
import 'cubit/password_status_cubit.dart';

class PasswordStatusPage extends StatelessWidget {
  final bool isSuccess;

  const PasswordStatusPage({super.key, required this.isSuccess});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PasswordStatusCubit()..checkStatus(isSuccess),
      child: const _PasswordStatusView(),
    );
  }
}

class _PasswordStatusView extends StatelessWidget {
  const _PasswordStatusView();

  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width > 800
        ? AuthBaseWidget(childWidget: _buildContent(context, isMobile: false))
        : Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _buildContent(context, isMobile: true),
              ),
            ),
          );
  }

  Widget _buildContent(BuildContext context, {required bool isMobile}) {
    return BlocBuilder<PasswordStatusCubit, PasswordStatusState>(
      builder: (context, state) {
        if (state is PasswordStatusInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        String title;
        String subTitle;
        String buttonText;
        VoidCallback onButtonPressed;

        if (state is PasswordStatusSuccess) {
          title = tr('Password.Status.Success.Header');
          subTitle = tr('Password.Status.Success.Label');
          buttonText = tr('Password.Status.Success.Button');
          onButtonPressed = () => context.go('/');
        } else {
          title = tr('Password.Status.Error.Header');
          subTitle = tr('Password.Status.Error.Label');
          buttonText = tr('Password.Status.Error.Button');
          onButtonPressed = () => context.go('/password-reset');
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
              onTap: () => context.go('/'),
              child: SizedBox(
                height: 32,
                child: Image.asset(
                  'assets/images/login_app.png',
                  width: 127,
                  height: 24,
                ),
              ),
            ),

            if (!isMobile) const Spacer(),
            if (isMobile) const SizedBox(height: 32),

            if (isMobile) ...[
              Center(
                child: MediaQuery.of(context).size.width > 450
                    ? Image.asset(
                        'assets/images/login_welcome_mobile.png',
                        fit: BoxFit.fitWidth,
                        width: double.infinity,
                      )
                    : Image.asset(
                        'assets/images/reset_password_mobile.png',
                        fit: BoxFit.fitWidth,
                        width: double.infinity,
                      ),
              ),
              const SizedBox(height: 32),
            ],

            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 24.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),

            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(
                fontSize: 14.0,
                color: neutralColor700,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              height: 44,
              width: 357,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: primary900,
                  foregroundColor: primaryForeground,
                ),
                onPressed: onButtonPressed,
                child: Text(
                  buttonText,
                  style: GoogleFonts.manrope(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            if (!isMobile) const Spacer(),
            if (isMobile) const SizedBox(height: 24),
          ],
        );
      },
    );
  }
}
