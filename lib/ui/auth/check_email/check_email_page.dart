import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:heimwatt_flutter/ui/custom_widgets/small_check_box.dart';

import '../../theme/colors.dart';
import '../auth_base_widget.dart';

class CheckEmailPage extends StatefulWidget {
  final String email;
  const CheckEmailPage({super.key, required this.email});

  @override
  State<CheckEmailPage> createState() => _CheckEmailPageState();
}

class _CheckEmailPageState extends State<CheckEmailPage> {
  int _secondsLeft = 30;
  Timer? _timer;
  bool _isResending = false;
  bool _isSucces = true;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();
        if (mounted) setState(() {});
      } else {
        if (mounted) {
          setState(() {
            _secondsLeft--;
          });
        }
      }
    });
  }

  Future<void> _resendEmail() async {
    setState(() => _isResending = true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: widget.email);
      setState(() {
        _secondsLeft = 30;
        _isResending = false;
      });
      _startTimer();
    } catch (e) {
      setState(() => _isResending = false);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _maskEmail(String email) {
    if (email.isEmpty) return '';
    try {
      final parts = email.split('@');
      if (parts.length != 2) return email;

      final name = parts[0];
      final domain = parts[1];

      final visibleLength = name.length > 4 ? 4 : (name.length > 1 ? 1 : 0);
      final maskedName =
          name.substring(0, visibleLength) +
          '*' * (name.length - visibleLength);

      return '$maskedName@$domain';
    } catch (e) {
      return email;
    }
  }

  // void _openEmailApp() {
  //   print("Open email");
  // }

  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width > 800
        ? AuthBaseWidget(childWidget: checkEmailPanel())
        : checkEmailMobilePanel();
  }

  Widget checkEmailPanel() {
    final timerText = '00:${_secondsLeft.toString().padLeft(2, '0')}';

    return Column(
      children: [
        Center(
          child: InkWell(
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
        ),

        const Spacer(),

        Center(
          child: Text(
            tr('Password.Recovery.Success.Label'),
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 24.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),

        Center(
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.manrope(
                fontSize: 14.0,
                color: neutralColor700,
                height: 1.5,
              ),
              children: [
                TextSpan(text: tr('Password.Recovery.Success.Sub.One.Label')),
                TextSpan(
                  text: ' ${_maskEmail(widget.email)}',
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                TextSpan(
                  text: '\n${tr('Password.Recovery.Success.Sub.Two.Label')}',
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 32),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              tr('Password.Recovery.No.Email.Received'),
              style: GoogleFonts.manrope(
                fontSize: 14.0,
                color: neutralColor700,
              ),
            ),

            if (_secondsLeft > 0)
              Text(
                timerText,
                style: GoogleFonts.manrope(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                ),
              )
            else
              InkWell(
                onTap: _isResending ? null : _resendEmail,
                child: _isResending
                    ? const SizedBox(
                        height: 14,
                        width: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        tr('Resend'),
                        style: GoogleFonts.manrope(
                          fontSize: 13.0,
                          fontWeight: FontWeight.w500,
                          color: tertiary700,
                        ),
                      ),
              ),
          ],
        ),

        const SizedBox(height: 24),

        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 44,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: grayBackGround,
                    foregroundColor: neutralColor700,
                  ),
                  onPressed: () => context.go('/password-reset'),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.arrow_back),
                      const SizedBox(width: 4.0),
                      Text(
                        'Go.Back'.tr(),
                        style: GoogleFonts.manrope(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 44,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF002432),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () =>
                      context.go('/password-status', extra: _isSucces),
                  child: Text(
                    tr('Password.Recovery.Button.CheckEmail'),
                    style: GoogleFonts.manrope(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 14),

        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SmallCheckBox(
              value: _isSucces,
              onChanged: (val) => setState(() => _isSucces = val ?? false),
            ),
            const SizedBox(width: 4),
            Text(
              'Move to success page',
              style: GoogleFonts.manrope(fontSize: 14.0),
            ),
          ],
        ),

        const Spacer(),
      ],
    );
  }

  Widget checkEmailMobilePanel() {
    final timerText = '00:${_secondsLeft.toString().padLeft(2, '0')}';

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  context.go('/password-reset');
                },
                child: SizedBox(
                  height: 20,
                  child: Image.asset('assets/images/login_app.png'),
                ),
              ),
              const SizedBox(height: 16),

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
              const SizedBox(height: 16),

              Center(
                child: Text(
                  tr('Password.Recovery.Success.Label'),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.manrope(
                    fontSize: 24.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.manrope(
                      fontSize: 14.0,
                      color: neutralColor700,
                      height: 1.5,
                    ),
                    children: [
                      TextSpan(
                        text: tr('Password.Recovery.Success.Sub.One.Label'),
                      ),
                      TextSpan(
                        text: ' ${_maskEmail(widget.email)}',
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text:
                            '\n${tr('Password.Recovery.Success.Sub.Two.Label')}',
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    tr('Password.Recovery.No.Email.Received'),
                    style: GoogleFonts.manrope(
                      fontSize: 14.0,
                      color: neutralColor700,
                    ),
                  ),

                  if (_secondsLeft > 0)
                    Text(
                      timerText,
                      style: GoogleFonts.manrope(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  else
                    InkWell(
                      onTap: _isResending ? null : _resendEmail,
                      child: _isResending
                          ? const SizedBox(
                              height: 14,
                              width: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              tr('Resend'),
                              style: GoogleFonts.manrope(
                                fontSize: 13.0,
                                fontWeight: FontWeight.w500,
                                color: tertiary700,
                              ),
                            ),
                    ),
                ],
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: grayBackGround,
                          foregroundColor: neutralColor700,
                        ),
                        onPressed: () => context.go('/password-reset'),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.arrow_back),
                            const SizedBox(width: 4.0),
                            Text(
                              'Go.Back'.tr(),
                              style: GoogleFonts.manrope(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF002432),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () =>
                            context.go('/password-status', extra: _isSucces),
                        child: Text(
                          tr('Password.Recovery.Button.CheckEmail'),
                          style: GoogleFonts.manrope(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SmallCheckBox(
                    value: _isSucces,
                    onChanged: (val) =>
                        setState(() => _isSucces = val ?? false),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Move to success page',
                    style: GoogleFonts.manrope(fontSize: 14.0),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
