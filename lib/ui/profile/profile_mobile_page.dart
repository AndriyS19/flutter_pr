import 'package:easy_localization/easy_localization.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heimwatt_flutter/ui/bloc/contact_bloc.dart';
import 'package:heimwatt_flutter/ui/profile/profile_password_form.dart';
import 'package:heimwatt_flutter/ui/profile/widgets/profile_form_sections.dart';
import 'package:heimwatt_flutter/ui/sidebar/sidebar_widget.dart';

import '../theme/colors.dart';

class ProfileMobilePage extends StatefulWidget {
  const ProfileMobilePage({super.key});

  @override
  State<ProfileMobilePage> createState() => _ProfileMobilePageState();
}

class _ProfileMobilePageState extends State<ProfileMobilePage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Sidebar(folder: SidebarEnum.personalData),
      backgroundColor: grayBackGround,
      body: SafeArea(child: _RightPane(scaffoldKey: _scaffoldKey)),
    );
  }
}

/// ==== Right Pane (search + responsive cards) ====
class _RightPane extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const _RightPane({required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactBloc, ContactState>(
      builder: (context, contactState) {
        final Map<String, dynamic>? contactProperties = contactState is ContactLoaded
            ? contactState.contact.properties
            : null;

        return LayoutBuilder(
          builder: (context, c) {
            final cards = <Widget>[
              _CardShell(
                child: ProfileAccountDetailsForm(
                  contactProperties: contactProperties,
                  isMobile: true,
                ),
              ),
              _CardShell(child: PasswordForm()),
              _CardShell(child: ProfileBillingAddressForm(contactProperties: contactProperties)),
              _CardShell(
                child: ProfileRegistrationAddressForm(contactProperties: contactProperties),
              ),
            ];

            return Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 24.0, left: 32.0, right: 32.0, bottom: 32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(height: 19, child: Image.asset('assets/images/login_app.png')),
                          IconButton(
                            onPressed: () {
                              scaffoldKey.currentState?.openDrawer();
                            },
                            icon: const Icon(Icons.menu),
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all(
                                Theme.of(context).scaffoldBackgroundColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.0),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Profile.Account.Personal.Data'.tr(),
                                style: GoogleFonts.manrope(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                'Profile.Account.Personal.Data.Hint'.tr(),
                                style: GoogleFonts.manrope(fontSize: 14, color: gray500),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      Column(
                        children: [
                          for (final w in cards) ...[w, const SizedBox(height: 16)],
                        ],
                      ),

                      const SizedBox(height: 16),
                      // Full-width delete account section
                      _CardShell(child: _DeleteAccountSection()),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
                // White shadow at top of page – smooth vanish from top
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: 48,
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [grayBackGround, grayBackGround.withValues(alpha: 0)],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _CardShell extends StatelessWidget {
  const _CardShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.05), // subtle border like screenshot
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.6),
            blurRadius: 16,
            spreadRadius: -4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _DeleteAccountSection extends StatelessWidget {
  const _DeleteAccountSection();

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber.replaceAll(RegExp(r'[^\d+]'), ''),
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final phoneText = '+49 89 4567 0342';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  'Profile.Account.Delete'.tr(),
                  style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                'Profile.Account.Delete.Hint'.tr(),
                style: GoogleFonts.manrope(fontSize: 14, color: neutralColor700),
              ),
              const SizedBox(height: 4), 
              Text.rich(
                TextSpan(
                  style: GoogleFonts.manrope(fontSize: 14, color: neutralColor700),
                  children: [
                    TextSpan(
                      text: 'Profile.Account.Delete.Sub.Hint'.tr(),
                    ),
                    const TextSpan(text: ' '), 
                    
                    TextSpan(
                      text: phoneText,
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        color: primary900,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline, 
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _makePhoneCall(phoneText),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: red50),
          onPressed: () {}, 
          icon: Icon(Icons.delete_outline, color: red700),
          label: Text(
            'Profile.Account.Delete'.tr(),
            style: GoogleFonts.manrope(fontSize: 14, color: red700),
          ),
        ),
      ],
    );
  }
}