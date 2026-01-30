import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/enum/product_enum.dart';
import '../../core/models/deal_model.dart';
import '../bloc/deal_bloc.dart';
import '../theme/colors.dart';

const dealDocumentKeys = <String, String>{
  // propertyKey : fallbackTitle
  'unterschriebenes_angebot': 'Quote',
  'beratungsprotokoll': 'Consultation protocol',
  'doc_partnerschaftsbonus': 'Partner bonus',
  // add more when Ruben confirms
};

List<UiDocumentItem> extractDocumentsFromDeal(DealResponse deal) {
  final p = deal.properties;

  final produktLabel = p['produkt__geklont__label'] as String?;
  final productType = ProductEnumAsset.fromHubspotLabel(produktLabel);
  final sectionLabel = '/${produktLabel ?? 'Unknown.Product'.tr()}';

  final items = <UiDocumentItem>[];

  for (final entry in dealDocumentKeys.entries) {
    final key = entry.key;
    final fallbackTitle = entry.value;

    final raw = p[key];
    if (raw == null) continue;

    // --- Case A: string URL
    if (raw is String) {
      final url = raw.trim();
      if (url.isEmpty) continue;

      items.add(UiDocumentItem(
        dealId: deal.id,
        docKey: key,
        sectionLabel: sectionLabel,
        title: fallbackTitle,
        productType: productType,
        date: deal.createdAt, // fallback, unless you have document date
        url: url,
      ));
      continue;
    }

    // --- Case B: list of docs
    if (raw is List) {
      for (final d in raw) {
        if (d is Map) {
          final name = d['name']?.toString();
          final url = d['url']?.toString();
          final createdAtRaw = d['createdAt']?.toString();

          items.add(UiDocumentItem(
            dealId: deal.id,
            docKey: key,
            sectionLabel: sectionLabel,
            title: (name != null && name.trim().isNotEmpty) ? name : fallbackTitle,
            productType: productType,
            date: createdAtRaw != null ? DateTime.tryParse(createdAtRaw)?.toLocal() : deal.createdAt,
            url: url,
          ));
        } else if (d is String && d.trim().isNotEmpty) {
          items.add(UiDocumentItem(
            dealId: deal.id,
            docKey: key,
            sectionLabel: sectionLabel,
            title: fallbackTitle,
            productType: productType,
            date: deal.createdAt,
            url: d.trim(),
          ));
        }
      }
      continue;
    }

    // --- Case C: single map doc
    if (raw is Map) {
      final name = raw['name']?.toString();
      final url = raw['url']?.toString();
      final createdAtRaw = raw['createdAt']?.toString();

      items.add(UiDocumentItem(
        dealId: deal.id,
        docKey: key,
        sectionLabel: sectionLabel,
        title: (name != null && name.trim().isNotEmpty) ? name : fallbackTitle,
        productType: productType,
        date: createdAtRaw != null ? DateTime.tryParse(createdAtRaw)?.toLocal() : deal.createdAt,
        url: url,
      ));
    }
  }

  return items;
}


class DealDocumentsPanel extends StatefulWidget {
  const DealDocumentsPanel({super.key});

  @override
  State<DealDocumentsPanel> createState() => _DealDocumentsPanelState();
}

class _DealDocumentsPanelState extends State<DealDocumentsPanel> {
  String formatDate(DateTime? dt) {
    if (dt == null) return '';
    // replace with your intl formatter if you want
    return '${dt.year}-${dt.month.toString().padLeft(2,'0')}-${dt.day.toString().padLeft(2,'0')}';
  }

  @override
  Widget build(BuildContext context) {
    final surfaceBg = grayBackGround;
    final cardBg = Theme.of(context).colorScheme.surface;

    return Expanded(
      child: Container(
        color: surfaceBg,
        padding: MediaQuery.of(context).size.width < 1200 ? EdgeInsets.only(right:24, top: 24.0) :EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(12),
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
          child: BlocBuilder<DealBloc, DealState>(
            builder: (context, state) {
              if (state is DealLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is DealError) {
                return Center(
                  child: Text(
                    'Failed to load deals:\n${state.message}',
                    style: GoogleFonts.manrope(fontSize: 14, color: Colors.red),
                  ),
                );
              }

              if (state is! DealLoaded) {
                return const SizedBox.shrink();
              }

              final deal = state.deal;

              // ✅ flatten: deals -> documents
              final docs =
                extractDocumentsFromDeal(deal);

              // optional: sort newest first
              docs.sort((a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)));

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Documents'.tr(),
                                style: GoogleFonts.manrope(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Documents.Found'.tr(args: [docs.length.toString()]),
                                style: GoogleFonts.manrope(
                                  fontSize: 13,
                                  color: Colors.black.withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {},
                              child: Container(
                                height: 32,
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                decoration: const BoxDecoration(
                                  color: grayBackGround,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.swap_vert, size: 18),
                              ),
                            ),
                            const SizedBox(width: 8),

                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 4),

                  // LIST
                  Expanded(
                    child: docs.isEmpty
                        ? Center(
                      child: Text(
                        'No documents yet',
                        style: GoogleFonts.manrope(fontSize: 14),
                      ),
                    )
                        : ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: docs.length,
                      separatorBuilder: (_, __) => const Divider(height: 1, color: grayDivider),
                      itemBuilder: (context, index) {
                        final doc = docs[index];

                        return DocumentListItem(
                          sectionLabel: doc.sectionLabel,
                          dateLabel: formatDate(doc.date),
                          title: doc.title,
                          // keep your current visuals for now
                          iconActionName: 'assets/icons/Status_Save.png',
                          actionLabel: '',
                          actionColor: tailWindBlue100,
                          actionTextColor: tailWindBlue800,
                          leadingColor: tailWindBlue100,
                          leadingIconColor: tailWindBlue800,
                          leadingIconPath: 'assets/icons/BookOpen.png',
                        );
                      },
                    ),
                  ),

                  // FOOTER (wire later)
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    child: Row(
                      children: [
                        // Expanded(
                        //   child: OutlinedButton.icon(
                        //     onPressed: () {},
                        //     icon: Image.asset('assets/icons/Upload.png', width: 18, height: 18),
                        //     label: Text('Upload.Document'.tr()),
                        //   ),
                        // ),
                        // const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () {
                              // docs.where((d) => d.url != null).map((d) => d.url!)
                            },
                            icon: Image.asset('assets/icons/Download.png', width: 18, height: 18, color: Colors.white),
                            label: Text('Download.All'.tr(), style: GoogleFonts.manrope(color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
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

                    // // status chip
                    // FilledButton(
                    //   onPressed: () {},
                    //   style: FilledButton.styleFrom(
                    //     backgroundColor: actionColor,
                    //     padding: EdgeInsets.only(left: 8.0, right: 8.0),
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       Image.asset(
                    //         iconActionName,
                    //         width: 15.0,
                    //         height: 15.0,
                    //         color: actionTextColor,
                    //       ),
                    //       const SizedBox(width: 4),
                    //       Text(
                    //         actionLabel,
                    //         style: GoogleFonts.manrope(
                    //           fontSize: 13,
                    //           fontWeight: FontWeight.w700,
                    //           color: actionTextColor,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    //
                    // const SizedBox(width: 4),

                    // overflow menu dots
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.save_alt,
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

class UiDocumentItem {
  final String dealId;
  final ProductEnum? productType;
  final String sectionLabel; // e.g. "/Heat Pump"
  final DateTime? date;      // if unknown -> null
  final String title;        // e.g. "Quote QT-000001"
  final String? url;         // if you have it
  final String docKey;       // property key (for debugging)

  UiDocumentItem({
    required this.dealId,
    required this.docKey,
    required this.sectionLabel,
    required this.title,
    this.productType,
    this.date,
    this.url,
  });
}