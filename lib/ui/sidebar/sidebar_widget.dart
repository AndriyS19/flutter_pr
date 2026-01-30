import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/contact_bloc.dart';
import '../custom_widgets/language_switcher_widget.dart';
import 'sidebar_enum.dart';
import 'widgets/profile_pill_with_account_menu.dart';
import 'widgets/sidebar_item.dart';

export 'sidebar_enum.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key, required this.folder});

  final SidebarEnum folder;

  /// Same as Dashboard/Profile: mobile layout (drawer) when width < 1024.
  static const double _mobileBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < _mobileBreakpoint;

    return Container(
      width: 240,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(right: BorderSide(color: Colors.black.withValues(alpha: 0.05))),
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 32.0, 16.0, 0.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 19, child: Image.asset('assets/images/login_app.png')),
                  const SizedBox(height: 32),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SidebarItem(
                        icon: 'assets/icons/sidebar/Dashboard.png',
                        label: 'Dashboard'.tr(),
                        isActive: folder == SidebarEnum.dashboard,
                        onTap: () => context.go('/dashboard'),
                      ),
                      const SizedBox(height: 8),
                      SidebarItem(
                        icon: 'assets/icons/sidebar/Projects.png',
                        label: 'Projects'.tr(),
                        isActive: folder == SidebarEnum.projects,
                        onTap: () {},
                      ),
                      const SizedBox(height: 8),
                      SidebarItem(
                        icon: 'assets/icons/sidebar/Quotes_Documents.png',
                        label: 'Quotes.Documents'.tr(),
                        isActive: folder == SidebarEnum.quotes,
                        onTap: () {},
                      ),
                      const SizedBox(height: 8),
                      SidebarItem(
                        icon: 'assets/icons/sidebar/Personal_Data.png',
                        label: 'Personal.Data'.tr(),
                        isActive: folder == SidebarEnum.personalData,
                        onTap: () => context.go('/dashboard/profile'),
                      ),
                      const SizedBox(height: 8),
                      SidebarItem(
                        icon: 'assets/icons/sidebar/Contact.png',
                        label: 'Contact'.tr(),
                        isActive: folder == SidebarEnum.contact,
                        onTap: () {},
                      ),
                      const SizedBox(height: 8),
                      SidebarItem(
                        icon: 'assets/icons/sidebar/Referral.png',
                        label: 'Referral'.tr(),
                        isActive: folder == SidebarEnum.referral,
                        onTap: () {},
                      ),
                    ],
                  ),
                  if (isMobile) ...[
                    const SizedBox(height: 24),
                    const LanguageSwitcher(useFullLabel: true),
                  ],
                ],
              ),
            ),
          ),
          BlocBuilder<ContactBloc, ContactState>(
            builder: (context, state) {
              String title = '';
              String email = '';

              if (state is ContactLoading || state is ContactInitial) {
                title = '…';
                email = '';
              } else if (state is ContactLoaded) {
                final props = state.contact.properties;
                final firstName = props['firstname'] ?? '';
                final lastName = props['lastname'] ?? '';
                email = props['email'] ?? '';
                title = '$firstName $lastName'.trim();
              } else if (state is ContactError) {
                title = 'Error';
                email = state.message;
              }

              return ProfilePillWithAccountMenu(folder: folder, title: title, email: email);
            },
          ),
        ],
      ),
    );
  }
}
