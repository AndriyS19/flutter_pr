import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../theme/colors.dart';
import '../auth_base_widget.dart';

class PasswordResetPage extends StatefulWidget {
  const PasswordResetPage({super.key});

  @override
  State<PasswordResetPage> createState() => _PasswordResetPageState();
}

class _PasswordResetPageState extends State<PasswordResetPage> {
  final _emailController = TextEditingController();

  bool _loading = false;
  String? _errorText;

  bool get _isValidEmail {
    final email = _emailController.text.trim();
    final regex = RegExp(r'^[a-z0-9.\-_]+@[a-z0-9.\-]+\.[a-z]{2,}$');
    return regex.hasMatch(email);
  }

  @override
  void initState() {
    super.initState();
    _emailController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendReset() async {
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    if (!_isValidEmail) {
      setState(() => _errorText = tr('Registration.Email.Valid'));
      return;
    }

    setState(() {
      _loading = true;
      _errorText = null;
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

      if (mounted) {
        context.go('/check-email', extra: email);
      }
    } on FirebaseAuthException catch (e) {
      String msg;
      switch (e.code) {
        case 'invalid-email':
          msg = tr('Login.Errors.EmailInvalid');
          break;
        case 'user-not-found':
          msg = tr('Password.Recovery.EmailSent');
          break;
        default:
          msg = e.message ?? tr('Password.Recovery.GenericError');
      }
      setState(() => _errorText = msg);
    } catch (_) {
      setState(() => _errorText = tr('Password.Recovery.GenericError'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width > 800
        ? AuthBaseWidget(childWidget: passwordRecoveryPanel())
        : passwordRecoveryMobilePanel();
  }

  Widget passwordRecoveryPanel() {
    final canSubmit = _isValidEmail && !_loading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
            'Password.Recovery.Label'.tr(),
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 24.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'Password.Recovery.Sub.Label'.tr(),
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 14.0,
              fontWeight: FontWeight.w400,
              height: 1.4,
              color: neutralColor700,
            ),
          ),
        ),

        const SizedBox(height: 24),

        Text(
          'Email.Label'.tr(),
          style: GoogleFonts.manrope(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),

        SizedBox(
          width: 357,
          height: 40,
          child: TextField(
            controller: _emailController,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => canSubmit ? _sendReset() : null,
            decoration: InputDecoration(hintText: 'Email.Input.Hint'.tr()),
          ),
        ),

        const SizedBox(height: 6),
        _buildRule(
          _isValidEmail,
          _emailController.text.isEmpty,
          'Registration.Email.Valid'.tr(),
        ),

        const SizedBox(height: 12),

        if (_errorText != null) ...[
          _banner(_errorText!, Colors.red),
          const SizedBox(height: 12),
        ],

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 44,
                width: 170.5,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: grayBackGround,
                    foregroundColor: neutralColor700,
                  ),
                  onPressed: _loading ? null : () => context.go('/'),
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
                width: 170.5,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: primary900,
                    foregroundColor: primaryForeground,
                  ),
                  onPressed: canSubmit ? _sendReset : null,
                  child: _loading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          'Continue'.tr(),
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

        const Spacer(),
        const Spacer(),
      ],
    );
  }

  Widget passwordRecoveryMobilePanel() {
    final canSubmit = _isValidEmail && !_loading;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  context.go('/');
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
              Text(
                'Password.Recovery.Label'.tr(),
                style: GoogleFonts.manrope(
                  fontSize: 24.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Password.Recovery.Sub.Label'.tr(),
                style: GoogleFonts.manrope(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                  color: neutralColor700,
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'Email.Label'.tr(),
                style: GoogleFonts.manrope(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _emailController,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => canSubmit ? _sendReset() : null,
                decoration: InputDecoration(hintText: 'Email.Input.Hint'.tr()),
              ),
              const SizedBox(height: 6),
              _buildRule(
                _isValidEmail,
                _emailController.text.isEmpty,
                'Registration.Email.Valid'.tr(),
              ),

              const SizedBox(height: 12),

              if (_errorText != null) ...[
                _banner(_errorText!, Colors.red),
                const SizedBox(height: 12),
              ],

              const SizedBox(height: 40),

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
                        onPressed: _loading ? null : () => context.go('/'),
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
                          backgroundColor: primary900,
                          foregroundColor: primaryForeground,
                        ),
                        onPressed: canSubmit ? _sendReset : null,
                        child: _loading
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                'Continue'.tr(),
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
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _banner(String text, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text, style: TextStyle(color: color)),
    );
  }

  Widget _buildRule(bool condition, bool isEmpty, String text) {
    IconData icon;
    Color color;
    if (isEmpty) {
      icon = Icons.check;
      color = neutralColor700;
    } else if (condition) {
      icon = Icons.check;
      color = Colors.green;
    } else {
      icon = Icons.close;
      color = Colors.red;
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 8),
        Text(text, style: GoogleFonts.manrope(fontSize: 14, color: color)),
      ],
    );
  }
}
