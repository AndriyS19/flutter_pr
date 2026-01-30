import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heimwatt_flutter/core/services/remember_me_storage.dart';
import '../../custom_widgets/shake_widget.dart';
import '../../custom_widgets/small_check_box.dart';
import '../../theme/colors.dart';
import '../auth_base_widget.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailShakeKey = GlobalKey<ShakeWidgetState>();
  final _passwordShakeKey = GlobalKey<ShakeWidgetState>();
  bool rememberMe = true;
  bool obscurePassword = false;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _passwordFocusNode = FocusNode();
  final _rememberMeStorage = RememberMeStorage();

  bool _loading = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _passwordFocusNode.addListener(() {
      setState(() {});
    });
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    final stored = await _rememberMeStorage.loadCredentials();
    if (!mounted) return;
    if (stored.email != null) {
      _emailController.text = stored.email!;
    }
    if (stored.password != null && stored.password!.isNotEmpty) {
      _passwordController.text = stored.password!;
    }
    if (stored.email != null || (stored.password != null && stored.password!.isNotEmpty)) {
      rememberMe = true;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty && password.isEmpty) {
      setState(() => _errorText = tr('Login.Errors.EnterEmailAndPassword'));
      _emailShakeKey.currentState?.shake();
      _passwordShakeKey.currentState?.shake();
      return;
    }
    if (email.isEmpty) {
      setState(() => _errorText = tr('Login.Errors.EnterEmail'));
      _emailShakeKey.currentState?.shake();
      return;
    }
    if (password.isEmpty) {
      setState(() => _errorText = tr('Login.Errors.EnterPassword'));
      _passwordShakeKey.currentState?.shake();
      return;
    }

    setState(() {
      _loading = true;
      _errorText = null;
    });

    try {
      // Optional: handle web persistence according to "Remember me"
      if (kIsWeb) {
        // LOCAL = persists across tabs/restarts; SESSION = current tab only
        await FirebaseAuth.instance.setPersistence(
          rememberMe ? Persistence.LOCAL : Persistence.SESSION,
        );
      }
      // Sign in
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
      if (rememberMe) {
        await _rememberMeStorage.saveCredentials(email: email, password: password);
      } else {
        await _rememberMeStorage.clearCredentials();
      }
      // No manual navigation needed:
      // GoRouter will auto-redirect based on auth state + ?from=
    } on FirebaseAuthException catch (e) {
      String msg;
      switch (e.code) {
        case 'invalid-email':
          msg = tr('Login.Errors.EmailInvalid');
          break;
        case 'user-disabled':
          msg = tr('Login.Errors.UserDisabled');
          break;
        case 'user-not-found':
        case 'wrong-password':
          msg = tr('Login.Errors.InvalidCredentials');
          break;
        case 'too-many-requests':
          msg = tr('Login.Errors.TooManyRequests');
          break;
        default:
          msg = e.message ?? tr('Login.Errors.Generic');
      }
      setState(() => _errorText = msg);
      _emailShakeKey.currentState?.shake();
      _passwordShakeKey.currentState?.shake();
    } catch (_) {
      setState(() => _errorText = tr('Login.Errors.Generic'));
      _emailShakeKey.currentState?.shake();
      _passwordShakeKey.currentState?.shake();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width > 800
        ? AuthBaseWidget(childWidget: loginPanel())
        : Scaffold(body: Center(child: loginMobilePanel()));
  }

  Widget loginPanel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: SizedBox(
            height: 32,
            child: Image.asset('assets/images/login_app.png', width: 127, height: 24),
          ),
        ),
        const SizedBox(height: 32),
        Center(
          child: Text(
            'Login.Header.Label'.tr(),
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(fontSize: 24.0, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'Login.Sub.Label'.tr(),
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
          style: GoogleFonts.manrope(fontSize: 14.0, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 6),
        ShakeWidget(
          key: _emailShakeKey,
          child: TextField(
            controller: _emailController,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(hintText: 'Email.Input.Hint'.tr()),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Password.Label'.tr(),
          style: GoogleFonts.manrope(fontSize: 14.0, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 6),
        ShakeWidget(
          key: _passwordShakeKey,
          child: TextField(
            focusNode: _passwordFocusNode,
            controller: _passwordController,
            obscureText: obscurePassword,
            onSubmitted: (_) => _loading ? null : _login(), // Enter to submit
            decoration: InputDecoration(
              hintText: _passwordFocusNode.hasFocus ? null : 'Password.Input.Hint'.tr(),
              suffixIcon: InkWell(
                onTap: () => setState(() => obscurePassword = !obscurePassword),
                child: Icon(
                  obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  size: 18.0,
                  color: notActiveIcon,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
          ),
        ),

        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            onTap: () => context.go('/password-reset'),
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
        const SizedBox(height: 12),

        if (_errorText != null) ...[
          Text(_errorText!, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 12),
        ],

        // Remember me
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SmallCheckBox(
              value: rememberMe,
              onChanged: (val) => setState(() => rememberMe = val ?? false),
            ),
            const SizedBox(width: 4),
            Text('Remember.Me.Label'.tr(), style: GoogleFonts.manrope(fontSize: 14.0)),
          ],
        ),

        const SizedBox(height: 24),

        // Login button
        SizedBox(
          width: double.infinity,
          height: 44,
          child: FilledButton(
            onPressed: _loading ? null : _login, // ← REPLACED manual context.go
            child: _loading
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    'Login.Label'.tr(),
                    style: GoogleFonts.manrope(fontSize: 14.0, fontWeight: FontWeight.w600),
                  ),
          ),
        ),
        const SizedBox(height: 24.0),
        //Sign up
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Login.Signup.Label'.tr(),
              style: GoogleFonts.manrope(fontSize: 14.0, color: gray500),
            ),
            const SizedBox(width: 6),
            InkWell(
              onTap: () => context.go('/registration'),
              child: Text(
                'Login.Signup.Url.Label'.tr(),
                style: GoogleFonts.manrope(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                  color: tertiary700,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget loginMobilePanel() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 20,
              child: Image.asset('assets/images/login_app.png', width: 127, height: 24),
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
            Text(
              'Login.Header.Label'.tr(),
              style: GoogleFonts.manrope(fontSize: 24.0, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              'Login.Sub.Label'.tr(),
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
              style: GoogleFonts.manrope(fontSize: 14.0, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 6),
            ShakeWidget(
              key: _emailShakeKey,
              child: TextField(
                controller: _emailController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(hintText: 'Email.Input.Hint'.tr()),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Password.Label'.tr(),
              style: GoogleFonts.manrope(fontSize: 14.0, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 6),
            ShakeWidget(
              key: _passwordShakeKey,
              child: TextField(
                focusNode: _passwordFocusNode,
                controller: _passwordController,
                obscureText: obscurePassword,
                onSubmitted: (_) => _loading ? null : _login(), // Enter to submit
                decoration: InputDecoration(
                  hintText: _passwordFocusNode.hasFocus ? null : 'Password.Input.Hint'.tr(),
                  suffixIcon: InkWell(
                    onTap: () => setState(() => obscurePassword = !obscurePassword),
                    child: Icon(
                      obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      size: 18.0,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                onTap: () => context.go('/password-reset'),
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
            const SizedBox(height: 12),

            if (_errorText != null) ...[
              Text(_errorText!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 24.0),
            // Remember me
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SmallCheckBox(
                  value: rememberMe,
                  onChanged: (val) => setState(() => rememberMe = val ?? false),
                ),
                const SizedBox(width: 4),
                Text('Remember.Me.Label'.tr(), style: GoogleFonts.manrope(fontSize: 14.0)),
              ],
            ),

            const SizedBox(height: 24),

            // Login button
            SizedBox(
              width: double.infinity,
              height: 44,
              child: FilledButton(
                onPressed: _loading ? null : _login, // ← REPLACED manual context.go
                child: _loading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        'Login.Label'.tr(),
                        style: GoogleFonts.manrope(fontSize: 14.0, fontWeight: FontWeight.w600),
                      ),
              ),
            ),
            const SizedBox(height: 24.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Login.Signup.Label'.tr(),
                  style: GoogleFonts.manrope(fontSize: 14.0, color: gray500),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: () => context.go('/registration'),
                  child: Text(
                    'Login.Signup.Url.Label'.tr(),
                    style: GoogleFonts.manrope(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w500,
                      color: tertiary700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
