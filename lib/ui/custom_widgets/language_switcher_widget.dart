import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Supported locales: Deutsch first, English second (design order).
/// Labels: "Deutsch" and "English".
const _supportedLocales = [
  (locale: Locale('de'), code: 'DE', label: 'Deutsch'),
  (locale: Locale('en'), code: 'EN', label: 'English'),
];

/// Design spec: pill-shaped button 72×44, white fill, light grey border, shadow/md.
/// Dropdown list: radius 12, white, border, shadow; Deutsch first, English second.
/// Custom menu with no top/bottom white space; trigger has hover/press.
/// [useFullLabel]: when true (sidebar/mobile drawer), shows "Language (English)" in a white rounded container with border and shadow (same as desktop).
/// Closes the language menu when the window is resized (scaling).
class LanguageSwitcher extends StatefulWidget {
  const LanguageSwitcher({super.key, this.useFullLabel = false});

  final bool useFullLabel;

  @override
  State<LanguageSwitcher> createState() => _LanguageSwitcherState();
}

class _LanguageSwitcherState extends State<LanguageSwitcher> {
  bool _menuOpen = false;
  Size? _lastMediaSize;

  static const double _designWidth = 72;
  static const double _designHeight = 44;
  static const Color _designFill = Color(0xFFFFFFFF);
  static const Color _designBorder = Color(0xFFE8E8E8);
  static const double _menuRadius = 12;
  static const double _menuItemPaddingH = 12;
  static const double _menuItemHeight = 40;

  /// Full-label (mobile/drawer): height 44, pill shape, padding 14h/10v, gap 8, shadow/xs.
  static const double _fullLabelHeight = 44;
  static const double _fullLabelPaddingH = 14;
  static const double _fullLabelPaddingV = 10;
  static const double _fullLabelGap = 8;
  static const List<BoxShadow> _shadowXs = [
    BoxShadow(color: Color(0x0D000000), blurRadius: 2, offset: Offset(0, 1)),
  ];

  String _codeFor(Locale locale) {
    final match = _supportedLocales
        .where((e) => e.locale.languageCode == locale.languageCode)
        .firstOrNull;
    return match?.code ?? locale.languageCode.toUpperCase();
  }

  String _labelFor(Locale locale) {
    final match = _supportedLocales
        .where((e) => e.locale.languageCode == locale.languageCode)
        .firstOrNull;
    return match?.label ?? locale.languageCode;
  }

  void _openMenu(BuildContext context) {
    final currentLocale = context.locale;
    final theme = Theme.of(context);
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final offset = box.localToGlobal(Offset.zero);
    final size = box.size;

    setState(() {
      _menuOpen = true;
      _lastMediaSize = MediaQuery.sizeOf(context);
    });

    showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height + 4,
        offset.dx + size.width,
        offset.dy + size.height + 4 + 1,
      ),

      elevation: 8,
      color: _designFill,
      menuPadding: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_menuRadius),
        side: const BorderSide(color: _designBorder),
      ),
      items: _supportedLocales.map((e) {
        return PopupMenuItem<String>(
          value: e.locale.languageCode,
          padding: EdgeInsets.zero,
          height: _menuItemHeight,
          child: Container(
            width: 121,
            padding: const EdgeInsets.symmetric(horizontal: _menuItemPaddingH),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                if (e.locale.languageCode == currentLocale.languageCode)
                  Icon(Icons.check, size: 18, color: theme.colorScheme.primary),
                if (e.locale.languageCode == currentLocale.languageCode) const SizedBox(width: 8),
                Text(
                  e.label,
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: e.locale.languageCode == currentLocale.languageCode
                        ? FontWeight.w600
                        : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    ).then((String? languageCode) {
      if (mounted) setState(() => _menuOpen = false);
      if (languageCode != null && context.mounted) {
        context.setLocale(languageCode == 'en' ? const Locale('en') : const Locale('de'));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaSize = MediaQuery.sizeOf(context);
    if (_menuOpen && _lastMediaSize != null && _lastMediaSize != mediaSize) {
      _lastMediaSize = mediaSize;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() => _menuOpen = false);
        Navigator.of(context).pop();
      });
    }

    final theme = Theme.of(context);
    final locale = context.locale;
    final code = _codeFor(locale);
    final fullLabelText = 'Language.Label'.tr() + ' (${_labelFor(locale)})';

    if (widget.useFullLabel) {
      final pillRadius = BorderRadius.circular(_fullLabelHeight / 2);
      return ClipRRect(
        borderRadius: pillRadius,
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: pillRadius),
          child: InkWell(
            onTap: () => _openMenu(context),
            borderRadius: pillRadius,
            child: Container(
              height: _fullLabelHeight,
              padding: const EdgeInsets.symmetric(
                horizontal: _fullLabelPaddingH,
                vertical: _fullLabelPaddingV,
              ),
              decoration: BoxDecoration(
                color: _designFill,
                borderRadius: pillRadius,
                border: Border.all(color: _designBorder, width: 1),
                boxShadow: _shadowXs,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    fullLabelText,
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(width: _fullLabelGap),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final pillRadius = BorderRadius.circular(_designHeight / 2);

    return ClipRRect(
      borderRadius: pillRadius,
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: pillRadius),
        child: InkWell(
          onTap: () => _openMenu(context),
          borderRadius: pillRadius,
          child: Container(
            width: _designWidth,
            height: _designHeight,
            alignment: Alignment.center,
            padding: EdgeInsets.zero,
            decoration: BoxDecoration(
              color: _designFill,
              borderRadius: pillRadius,
              border: Border.all(color: _designBorder),
              boxShadow: const [
                BoxShadow(color: Color(0x06000000), blurRadius: 4, offset: Offset(0, 1)),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    code,
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
