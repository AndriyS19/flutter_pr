import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import '../theme/colors.dart';

class PasswordForm extends StatefulWidget {
  const PasswordForm({super.key});

  @override
  State<PasswordForm> createState() => _PasswordFormState();
}

class _PasswordFormState extends State<PasswordForm> {
  bool obscurePassword = false;
  bool obscureCurrentPassword = false;

  final _passwordController = TextEditingController();
  final _passwordCurrentController = TextEditingController();

  bool _loading = false;
  String? _errorText;
  String? _successText;

  // --- Validations ---
  bool get _hasMinLength =>
      _passwordController.text.length >= 8 &&
      _passwordController.text.length <= 12;

  bool get _hasUpperLower =>
      _passwordController.text.contains(RegExp(r'[A-Z]')) &&
      _passwordController.text.contains(RegExp(r'[a-z]'));

  bool get _hasNumber => _passwordController.text.contains(RegExp(r'[0-9]'));

  bool get _hasSpecial =>
      _passwordController.text.contains(RegExp(r'[!@#$%^&*?]'));

  bool get validNewPass =>
      _hasMinLength && _hasUpperLower && _hasNumber && _hasSpecial;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(() => setState(() {}));
    _passwordCurrentController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _passwordCurrentController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    FocusScope.of(context).unfocus();

    final current = _passwordCurrentController.text;
    final newPass = _passwordController.text;

    if (current.isEmpty) {
      setState(() => _errorText = tr('Profile.Password.Error.CurrentRequired'));
      return;
    }
    if (!validNewPass) {
      setState(() => _errorText = tr('Registration.Errors.PasswordRules'));
      return;
    }

    setState(() {
      _loading = true;
      _errorText = null;
      _successText = null;
    });

    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    if (user == null || user.email == null) {
      setState(() {
        _loading = false;
        _errorText = tr('Profile.Password.Error.NotSignedIn');
      });
      return;
    }

    try {
      final cred = EmailAuthProvider.credential(
        email: user.email!,
        password: current,
      );

      // 1. Re-authenticate
      await user.reauthenticateWithCredential(cred);
      // 2. Update password
      await user.updatePassword(newPass);

      setState(() {
        _successText = tr('Profile.Password.Success');
        _passwordCurrentController.clear();
        _passwordController.clear();
      });
    } on FirebaseAuthException catch (e) {
      // Автоматичний логаут при критичних помилках аутентифікації
      if (e.code == 'user-token-expired' || e.code == 'user-disabled' || e.code == 'invalid-credential') {
         await auth.signOut();
         if (mounted) context.go('/');
         return;
      }

      String msg;
      switch (e.code) {
        case 'wrong-password':
          msg = tr('Profile.Password.Error.WrongCurrent');
          break;
        case 'requires-recent-login':
          msg = tr('Profile.Password.Error.RecentLogin');
          break;
        case 'weak-password':
          msg = tr('Registration.Errors.WeakPassword');
          break;
        case 'too-many-requests':
          msg = tr('Common.Errors.TooManyRequests');
          break;
        default:
          msg = e.message ?? tr('Profile.Password.Error.Generic');
      }
      setState(() => _errorText = msg);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool canSubmit =
        !_loading && _passwordCurrentController.text.isNotEmpty && validNewPass;

    final disabledBgColor = const Color(0xFFF3F4F6); // Gray-100
    final disabledTextColor = const Color(0xFF9CA3AF); // Gray-400

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- Header ---
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Text(
            tr('Password.Label'),
            style: GoogleFonts.manrope(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // --- Current Password ---
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Profile.Account.Current.Password'.tr(),
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: () => context.push('/password-reset'),
                child: Text(
                  'Password.Forgot.Label'.tr(),
                  style: GoogleFonts.manrope(
                    fontSize: 13.0,
                    fontWeight: FontWeight.w500,
                    color: tertiary700,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _passwordCurrentController,
          obscureText: obscureCurrentPassword,
          decoration: InputDecoration(
            hintText: 'Password.Input.Hint'.tr(),
            suffixIcon: InkWell(
              onTap: () => setState(
                () => obscureCurrentPassword = !obscureCurrentPassword,
              ),
              child: Icon(
                obscureCurrentPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 18.0,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // --- New Password ---
        Text(
          'Profile.Account.New.Password'.tr(),
          style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _passwordController,
          obscureText: obscurePassword,
          decoration: InputDecoration(
            hintText: 'Password.Input.Hint'.tr(),
            suffixIcon: InkWell(
              onTap: () => setState(() => obscurePassword = !obscurePassword),
              child: Icon(
                obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 18.0,
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // --- Banners (Error/Success) ---
        if (_errorText != null) _banner(_errorText!, Colors.red),
        if (_successText != null) _banner(_successText!, Colors.green),

        // --- Bottom Section: Rules (Left) + Button (Right Bottom) ---
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Left Side: Rules
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRule(
                    _hasMinLength,
                    _passwordController.text.isEmpty,
                    'Registration.Password.First.Rule'.tr(),
                  ),
                  _buildRule(
                    _hasUpperLower,
                    _passwordController.text.isEmpty,
                    'Registration.Password.Second.Rule'.tr(),
                  ),
                  _buildRule(
                    _hasNumber,
                    _passwordController.text.isEmpty,
                    'Registration.Password.Third.Rule'.tr(),
                  ),
                  _buildRule(
                    _hasSpecial,
                    _passwordController.text.isEmpty,
                    'Registration.Password.Fourth.Rule'.tr(),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 16),

            // Right Side: Save Button
            SizedBox(
              height: 44,
              child: FilledButton.icon(
                onPressed: canSubmit ? _changePassword : null,
                style: FilledButton.styleFrom(
                  backgroundColor: canSubmit ? primary900 : grayBackGround,
                  disabledBackgroundColor: disabledBgColor,
                  foregroundColor: canSubmit ? primaryForeground : neutralColor600,
                  disabledForegroundColor: disabledTextColor,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                icon: _loading
                    ? const SizedBox.shrink()
                    : Image.asset(
                        'assets/icons/Save.png',
                        width: 20,
                        height: 20,
                        color: canSubmit ? Colors.white : disabledTextColor,
                      ),
                label: _loading
                    ? SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: canSubmit ? Colors.white : disabledTextColor,
                        ),
                      )
                    : Text(
                        'Common.Save'.tr(),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _banner(String text, Color color) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              color == Colors.red
                  ? Icons.error_outline
                  : Icons.check_circle_outline,
              color: color,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.manrope(
                  color: color,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      );

  Widget _buildRule(bool condition, bool isEmpty, String text) {
    final icon = condition || isEmpty ? Icons.check : Icons.close;
    final color = isEmpty
        ? neutralColor700
        : (condition ? Colors.green : Colors.red);

    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              style: GoogleFonts.manrope(fontSize: 12, color: color),
            ),
          ),
        ],
      ),
    );
  }
}