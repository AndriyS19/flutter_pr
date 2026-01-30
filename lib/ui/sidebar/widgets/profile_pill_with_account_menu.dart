import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/colors.dart';
import 'account_popup_item.dart';
import 'logout_dialog.dart';
import '../sidebar_enum.dart';

class ProfilePillWithAccountMenu extends StatefulWidget {
  const ProfilePillWithAccountMenu({
    super.key,
    required this.folder,
    required this.title,
    required this.email,
  });

  final SidebarEnum folder;
  final String title;
  final String email;

  @override
  State<ProfilePillWithAccountMenu> createState() => _ProfilePillWithAccountMenuState();
}

class _ProfilePillWithAccountMenuState extends State<ProfilePillWithAccountMenu> {
  bool _showAccountPopup = false;
  final _popupKey = GlobalKey();
  OverlayEntry? _barrierEntry;

  void _closeAccountPopup() {
    _barrierEntry?.remove();
    _barrierEntry = null;
    if (mounted) setState(() => _showAccountPopup = false);
  }

  void _toggleAccountPopup() {
    setState(() {
      _showAccountPopup = !_showAccountPopup;
      if (_showAccountPopup) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_showAccountPopup) return;
          _insertBarrier();
        });
      } else {
        _barrierEntry?.remove();
        _barrierEntry = null;
      }
    });
  }

  void _insertBarrier() {
    if (_barrierEntry != null) return;
    final overlay = Overlay.of(context);
    _barrierEntry = OverlayEntry(
      builder: (_) => Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (event) {
          final pos = event.position;
          final box = _popupKey.currentContext?.findRenderObject() as RenderBox?;
          if (box != null) {
            final rect = box.localToGlobal(Offset.zero) & box.size;
            if (rect.contains(pos)) return;
          }
          _closeAccountPopup();
        },
        child: const SizedBox.expand(),
      ),
    );
    overlay.insert(_barrierEntry!);
  }

  @override
  void dispose() {
    _barrierEntry?.remove();
    _barrierEntry = null;
    super.dispose();
  }

  Widget _buildAccountPopupCard(BuildContext context) {
    final theme = Theme.of(context);
    const radius = BorderRadius.all(Radius.circular(12));
    return Container(
      width: 202,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: radius,
        border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AccountPopupItem(
                iconAsset: 'assets/icons/sidebar/Personal_Data.png',
                label: 'Profile.Account.Details'.tr(),
                onTap: () {
                  _closeAccountPopup();
                  context.go('/dashboard/profile');
                },
              ),
              AccountPopupItem(
                icon: Icons.logout,
                label: 'Sidebar.Logout'.tr(),
                foregroundColor: red700,
                onTap: () {
                  _closeAccountPopup();
                  showLogoutDialog(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: grayBackGround, borderRadius: BorderRadius.circular(32)),
      child: Row(
        children: [
          const CircleAvatar(radius: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.manrope(fontSize: 13, fontWeight: FontWeight.w600),
                ),
                if (widget.email.isNotEmpty)
                  Text(
                    widget.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.manrope(fontSize: 12, color: notActiveIcon),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_showAccountPopup) KeyedSubtree(key: _popupKey, child: _buildAccountPopupCard(context)),
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 8),
          child: GestureDetector(
            onTap: () {
              if (_showAccountPopup) {
                _closeAccountPopup();
              } else {
                _toggleAccountPopup();
              }
            },
            behavior: HitTestBehavior.opaque,
            child: pill,
          ),
        ),
      ],
    );
  }
}
