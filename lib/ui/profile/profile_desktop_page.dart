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

import '../custom_widgets/language_switcher_widget.dart';
import '../dashboard/dashboard_base_widget.dart';
import '../theme/colors.dart';

class ProfileDesktopPage extends StatefulWidget {
  const ProfileDesktopPage({super.key});

  @override
  State<ProfileDesktopPage> createState() => _ProfileDesktopPageState();
}

class _ProfileDesktopPageState extends State<ProfileDesktopPage> {
  @override
  Widget build(BuildContext context) {
    const desktopBp = 1300.0;

    return LayoutBuilder(
      builder: (context, c) {
        return BaseWindowWidget(
          fullScreen: true,
          childWidget: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Sidebar(folder: SidebarEnum.personalData),

              Expanded(
                child: SafeArea(
                  child: Container(
                    color: grayBackGround,
                    child: _RightPane(
                      isTwoColumns: c.maxWidth >= desktopBp,
                      isSingleColumn: c.maxWidth < desktopBp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// ==== Right Pane (search + responsive cards) ====
class _RightPane extends StatelessWidget {
  const _RightPane({required this.isTwoColumns, required this.isSingleColumn});

  final bool isTwoColumns;
  final bool isSingleColumn;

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
              _CardShell(child: ProfileAccountDetailsForm(contactProperties: contactProperties)),
              _CardShell(child: PasswordForm()),
              _CardShell(child: ProfileBillingAddressForm(contactProperties: contactProperties)),
              _CardShell(
                child: ProfileRegistrationAddressForm(contactProperties: contactProperties),
              ),
            ];

            return Stack(
              children: [
                Positioned.fill(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(top: 24.0, left: 32.0, right: 32.0, bottom: 32.0),
                    child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Profile.Account.Personal.Data'.tr(),
                                  style: GoogleFonts.manrope(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Profile.Account.Personal.Data.Hint'.tr(),
                                  style: GoogleFonts.manrope(fontSize: 14, color: gray500),
                                ),
                              ],
                            ),
                          ),
                          const LanguageSwitcher(),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // grid or stacked
                      if (isTwoColumns)
                        GridView(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            mainAxisExtent: 390,
                          ),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: cards,
                        )
                      else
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
                          colors: [
                            grayBackGround,
                            grayBackGround.withValues(alpha: 0),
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