import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/colors.dart';

class QuotesWidget extends StatelessWidget {
  const QuotesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cardBg = Theme.of(context).colorScheme.surface;

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER ROW (Documents + filters)
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // left: "Documents" + "46 documents found"
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Quotes'.tr(),
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Quotes.Hint'.tr(args: ['']),
                          style: GoogleFonts.manrope(
                            fontSize: 13,
                            color: Colors.black.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // right: sort + filter chips
                  Row(
                    children: [
                      InkWell(
                        onTap: (){},
                        child: Container(
                          height: 32,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            color: grayBackGround,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.swap_vert, size: 18),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 4),

            // LIST
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DocumentListItem(
                    iconActionName: 'assets/icons/Status_Sign.png',
                    sectionLabel: '/Heat Pump',
                    dateLabel: 'Mar 14, 2025',
                    title: 'Quote QT-000001',
                    actionLabel: 'Sign',
                    actionColor: lime100,
                    actionTextColor: lime800,
                    leadingColor: tailWindPink800,
                    leadingIconColor: tailWindPink100,
                    leadingIconPath: 'assets/icons/ClipboardList.png',
                  ),
                  const Divider(height: 1, color: grayDivider),
                  DocumentListItem(
                    iconActionName: 'assets/icons/Status_Sign.png',
                    sectionLabel: '/Heat Pump',
                    dateLabel: 'Mar 14, 2025',
                    title: 'Quote QT-000001',
                    actionLabel: 'Sign',
                    actionColor: lime100,
                    actionTextColor: lime800,
                    leadingColor: tailWindPink800,
                    leadingIconColor: tailWindPink100,
                    leadingIconPath: 'assets/icons/ClipboardList.png',
                  ),
                  const Divider(height: 1, color: grayDivider),
                ],
              ),
            ),

            // FOOTER ACTION ROW (Upload / Download All)
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                      ),
                      onPressed: () {},
                      icon: Image.asset(
                        'assets/icons/Download.png',
                        width: 18,
                        height: 18,
                        fit: BoxFit.contain,
                        color: Colors.white,
                      ),
                      label: Text(
                        'Download.All'.tr(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DocumentListItem extends StatelessWidget {
  final String sectionLabel;
  final String dateLabel;
  final String title;
  final String actionLabel;
  final Color actionColor;
  final Color actionTextColor;
  final Color leadingColor;
  final Color leadingIconColor;
  final String leadingIconPath;
  final String iconActionName;

  const DocumentListItem({
    super.key,
    required this.sectionLabel,
    required this.dateLabel,
    required this.title,
    required this.iconActionName,
    required this.actionLabel,
    required this.actionColor,
    required this.actionTextColor,
    required this.leadingColor,
    required this.leadingIconPath,
    required this.leadingIconColor,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.scrim;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header row (/Heat Pump  Jul 22, 2025)
          Row(
            children: [
              Text(
                sectionLabel,
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                dateLabel,
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  color: Colors.black.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // leading doc icon box
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: leadingColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  leadingIconPath,
                  width: 16.0,
                  height: 16.0,
                  color: leadingIconColor,
                ),
              ),
              const SizedBox(width: 12),

              // title, badge, menu
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // title
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: textColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    const SizedBox(width: 8),

                    // status chip
                    FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: actionColor,
                        padding: EdgeInsets.only(left: 8.0, right: 8.0),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            iconActionName,
                            width: 15.0,
                            height: 15.0,
                            color: actionTextColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            actionLabel,
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: actionTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 4),

                    // overflow menu dots
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.more_vert,
                        size: 18,
                        color: Theme.of(context).colorScheme.scrim,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

