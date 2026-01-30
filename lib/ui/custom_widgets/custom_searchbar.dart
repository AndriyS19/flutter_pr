import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String? initialValue;

  const CustomSearchBar({
    super.key,
    required this.onChanged,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: SizedBox(
        width: 350,
        child: SearchBar(
          hintText: 'Search.Bar.Hint'.tr(),
          textStyle: WidgetStateProperty.all(GoogleFonts.manrope(fontSize: 13)),
          hintStyle: WidgetStateProperty.all(GoogleFonts.manrope(fontSize: 13)),
          leading: Icon(Icons.search, size: 18, color: Colors.black.withValues(alpha: 0.55)),
          backgroundColor: WidgetStateProperty.all(Theme.of(context).scaffoldBackgroundColor),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          elevation: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.focused) ? 3 : 2),
          shadowColor: WidgetStateProperty.all(Colors.black.withValues(alpha: 0.04)),
          padding: WidgetStateProperty.all(const EdgeInsets.symmetric(horizontal: 12)),
          constraints: const BoxConstraints(minHeight: 40, maxHeight: 40),

          onChanged: onChanged,
        ),
      ),
    );
  }
}
