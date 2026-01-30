import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/gestures.dart';
import '../../../core/firebase/auth_service.dart';
import '../../custom_widgets/small_check_box.dart';
import '../../theme/colors.dart';
import '../auth_base_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegistrationPage extends StatefulWidget {
  final String contactId;
  final String email;
  const RegistrationPage({
    super.key,
    required this.contactId,
    required this.email,
  });

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  bool rememberMe = false;
  bool acceptPrivacyPolicy = false;

  bool obscurePassword = true;
  late final _emailController = TextEditingController(text: widget.email);
  final _passwordController = TextEditingController();
  // Validation password rules
  bool get _hasMinLength => _passwordController.text.length >= 8;
  bool get _hasUpperLower =>
      _passwordController.text.contains(RegExp(r'[A-Z]')) &&
      _passwordController.text.contains(RegExp(r'[a-z]'));
  bool get _hasNumber => _passwordController.text.contains(RegExp(r'[0-9]'));
  bool get _hasSpecial =>
      _passwordController.text.contains(RegExp(r'[!@#$%^&*?]'));

  // Validation email rule
  bool get _isValidEmail {
    final email = _emailController.text.trim();
    final regex = RegExp(r'^[\w.\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$');
    return regex.hasMatch(email);
  }

  bool loading = false;
  String? errorText;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(() => setState(() {}));
    _emailController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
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

  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width > 800
        ? AuthBaseWidget(childWidget: registrationPanel())
        : registrationMobilePanel();
  }

  Widget registrationPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: InkWell(
            onTap: () {
              context.go('/');
            },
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
        const SizedBox(height: 32),
        Center(
          child: Text(
            'Registration.Header.Label'.tr(),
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
            'Registration.Sub.Label'.tr(),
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
        TextField(
          readOnly: true,
          controller: _emailController,
          decoration: InputDecoration(hintText: 'Email.Input.Hint'.tr()),
        ),
        const SizedBox(height: 6),
        // _buildRule(_isValidEmail, _emailController.text.isEmpty, 'Registration.Email.Valid'.tr()),
        const SizedBox(height: 16),
        Text(
          'Password.Label'.tr(),
          style: GoogleFonts.manrope(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _passwordController,
          obscureText: obscurePassword,
          decoration: InputDecoration(
            hintText: 'Password.Input.Hint'.tr(),
            suffixIcon: obscurePassword
                ? InkWell(
                    onTap: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                    child: Icon(Icons.visibility_off_outlined, size: 18.0),
                  )
                : InkWell(
                    onTap: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                    child: Icon(Icons.visibility_outlined, size: 18.0),
                  ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
          ),
        ),
        const SizedBox(height: 6.0),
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
        const SizedBox(height: 12.0),

        Row(
          children: [
            SmallCheckBox(
              value: rememberMe,
              onChanged: (val) {
                setState(() {
                  rememberMe = val ?? false;
                });
              },
            ),
            const SizedBox(width: 4),
            Text(
              'Remember.Me.Label'.tr(),
              style: GoogleFonts.manrope(fontSize: 14.0),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SmallCheckBox(
              value: acceptPrivacyPolicy,
              onChanged: (val) {
                setState(() {
                  acceptPrivacyPolicy = val ?? false;
                });
              },
            ),
            Flexible(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.manrope(fontSize: 14.0),
                  children: [
                    const WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(text: 'Registration.Terms.Span.One'.tr()),
                    const WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(
                      text: 'Registration.Terms.Span.Two'.tr(),
                      style: GoogleFonts.manrope(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                        color: tertiary700,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // handle click
                        },
                    ),
                    const WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(text: 'Registration.Terms.Span.Three'.tr()),
                    const WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(
                      text: 'Registration.Terms.Span.Four'.tr(),
                      style: GoogleFonts.manrope(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                        color: tertiary700,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // handle click
                        },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // login button full width
        SizedBox(
          width: double.infinity,
          height: 44,
          child: FilledButton(
            onPressed: loading
                ? null
                : (_isValidEmail &&
                      _hasMinLength &&
                      _hasUpperLower &&
                      _hasNumber &&
                      _hasSpecial &&
                      acceptPrivacyPolicy)
                ? _register
                : null,
            child: loading
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    'Registration.Button.Label'.tr(),
                    style: GoogleFonts.manrope(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 12),
          Text(errorText!, style: const TextStyle(color: Colors.red)),
        ],
      ],
    );
  }

  Widget registrationMobilePanel() {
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
                child: Image.asset(
                  'assets/images/login_welcome_mobile.png',
                  fit: BoxFit.fitWidth,
                  width: double.infinity,
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'Registration.Header.Label'.tr(),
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
                  'Registration.Sub.Label'.tr(),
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
              TextField(
                controller: _emailController,
                decoration: InputDecoration(hintText: 'Email.Input.Hint'.tr()),
              ),
              const SizedBox(height: 6),
              _buildRule(
                _isValidEmail,
                _emailController.text.isEmpty,
                'Registration.Email.Valid'.tr(),
              ),
              const SizedBox(height: 16),
              Text(
                'Password.Label'.tr(),
                style: GoogleFonts.manrope(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _passwordController,
                obscureText: obscurePassword,
                decoration: InputDecoration(
                  hintText: 'Password.Input.Hint'.tr(),
                  suffixIcon: obscurePassword
                      ? InkWell(
                          onTap: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                          child: Icon(
                            Icons.visibility_off_outlined,
                            size: 18.0,
                          ),
                        )
                      : InkWell(
                          onTap: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                          child: Icon(Icons.visibility_outlined, size: 18.0),
                        ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                ),
              ),
              const SizedBox(height: 6.0),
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
              const SizedBox(height: 12.0),

              Row(
                children: [
                  SmallCheckBox(
                    value: rememberMe,
                    onChanged: (val) {
                      setState(() {
                        rememberMe = val ?? false;
                      });
                    },
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Remember.Me.Label'.tr(),
                    style: GoogleFonts.manrope(fontSize: 14.0),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SmallCheckBox(
                    value: acceptPrivacyPolicy,
                    onChanged: (val) {
                      setState(() {
                        acceptPrivacyPolicy = val ?? false;
                      });
                    },
                  ),
                  Flexible(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: GoogleFonts.manrope(fontSize: 14.0),
                        children: [
                          const WidgetSpan(child: SizedBox(width: 4)),
                          TextSpan(text: 'Registration.Terms.Span.One'.tr()),
                          const WidgetSpan(child: SizedBox(width: 4)),
                          TextSpan(
                            text: 'Registration.Terms.Span.Two'.tr(),
                            style: GoogleFonts.manrope(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: tertiary700,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                // handle click
                              },
                          ),
                          const WidgetSpan(child: SizedBox(width: 4)),
                          TextSpan(text: 'Registration.Terms.Span.Three'.tr()),
                          const WidgetSpan(child: SizedBox(width: 4)),
                          TextSpan(
                            text: 'Registration.Terms.Span.Four'.tr(),
                            style: GoogleFonts.manrope(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: tertiary700,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                // handle click
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // login button full width
              SizedBox(height: 36),
              if (errorText != null) ...[
                Text(errorText!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 12),
              ],
              SizedBox(
                width: double.infinity,
                height: 44,
                child: FilledButton(
                  onPressed: loading
                      ? null
                      : (_isValidEmail &&
                            _hasMinLength &&
                            _hasUpperLower &&
                            _hasNumber &&
                            _hasSpecial &&
                            acceptPrivacyPolicy)
                      ? _register
                      : null,
                  child: loading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          'Registration.Button.Label'.tr(),
                          style: GoogleFonts.manrope(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();

    // Basic client-side checks
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (!_isValidEmail) {
      setState(() => errorText = tr('Registration.Errors.EmailInvalid'));
      return;
    }
    if (!acceptPrivacyPolicy) {
      setState(() => errorText = tr('Registration.Errors.AcceptPrivacy'));
      return;
    }
    // Your password rules
    if (!(_hasMinLength && _hasUpperLower && _hasNumber && _hasSpecial)) {
      setState(() => errorText = tr('Registration.Errors.PasswordRules'));
      return;
    }

    setState(() {
      loading = true;
      errorText = null;
    });
    AuthService.instance.authFlowBusy.value = true;
    try {
      // 1) Sign up
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2) Write Firestore doc (this triggers your Cloud Function)
      await AuthService.instance.ensureUserDoc(contactId: widget.contactId);
      await reLoginUntilClaims(email: email, password: password);

      // 5) Navigate (even if not ok yet — you can show “preparing account”)
      if (!mounted) return;
      context.go('/dashboard');
    } on FirebaseAuthException catch (e) {
      String msg;
      switch (e.code) {
        case 'email-already-in-use':
          msg = tr('Registration.Errors.EmailInUse');
          break;
        case 'invalid-email':
          msg = tr('Registration.Errors.EmailInvalid');
          break;
        case 'operation-not-allowed':
          msg = tr('Registration.Errors.OperationNotAllowed');
          break;
        case 'weak-password':
          msg = tr('Registration.Errors.WeakPassword');
          break;
        default:
          msg = e.message ?? tr('Registration.Errors.Generic');
      }
      setState(() => errorText = msg);
    } catch (e) {
      setState(() => errorText = tr('Registration.Errors.Generic'));
    } finally {
      AuthService.instance.authFlowBusy.value = false;
      if (mounted) setState(() => loading = false);
    }
  }

  Future<bool> hasClaims(User user) async {
    final r = await user.getIdTokenResult(false);
    final c = r.claims ?? {};
    return c['approvalStatus'] == 'approved' &&
        (c['contact_id']?.toString().trim().isNotEmpty ?? false);
  }

  Future<void> reLoginUntilClaims({
    required String email,
    required String password,
    int maxAttempts = 4,
  }) async {
    // waits: 5s, 10s, 20s, 40s (max ~75s)
    var wait = const Duration(seconds: 5);

    for (var i = 0; i < maxAttempts; i++) {
      await Future.delayed(wait);

      await FirebaseAuth.instance.signOut();
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (await hasClaims(cred.user!)) return;

      wait *= 2;
    }

    throw Exception(
      'Account is still preparing. Please try again in a minute.',
    );
  }
}
