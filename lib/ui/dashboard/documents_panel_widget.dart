import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api/heimwatt_api_client.dart';
import '../../core/enum/product_enum.dart';
import '../../core/injectable_config.dart';
import '../../core/models/deal_model.dart';
import '../bloc/deals_bloc.dart';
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
    if (raw is String && raw.trim().isNotEmpty) {
      items.add(
        UiDocumentItem(
          dealId: deal.id,
          docKey: key,
          sectionLabel: sectionLabel,
          title: fallbackTitle,
          productType: productType,
          date: deal.createdAt,
          fileId: raw.trim(), // 👈 fileId
        ),
      );
    }
  }

  return items;
}

/// Returns true if the document's displayed fields match the search query.
bool documentMatchesQuery(
  UiDocumentItem doc,
  String query,
  String Function(dynamic) formatDate,
) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return true;

  final words = q.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return true;

  final dateStr = doc.date != null ? formatDate(doc.date) : '';
  final haystack = [
    doc.sectionLabel,
    doc.title,
    dateStr,
    doc.dealId,
    doc.docKey,
  ].join(' ').toLowerCase();

  return words.every((word) => haystack.contains(word));
}

class DocumentsPanel extends StatefulWidget {
  const DocumentsPanel({
    super.key,
    this.searchQuery = '',
    this.dealMatchesFilter,
  });

  final String searchQuery;
  final bool Function(DealResponse)? dealMatchesFilter;

  @override
  State<DocumentsPanel> createState() => _DocumentsPanelState();
}

class _DocumentsPanelState extends State<DocumentsPanel> {
  bool _isAscending = false;

  String formatDate(dynamic date) {
    if (date == null) return '';

    DateTime dateTime;

    if (date is String) {
      try {
        dateTime = DateTime.parse(date);
      } catch (e) {
        return date;
      }
    } else if (date is DateTime) {
      dateTime = date;
    } else {
      return '';
    }
    return DateFormat('MMM d, yyyy', 'en_US').format(dateTime);
  }

  void _toggleSortOrder() {
    setState(() {
      _isAscending = !_isAscending;
    });
  }

  @override
  Widget build(BuildContext context) {
    final surfaceBg = grayBackGround;
    final cardBg = Theme.of(context).colorScheme.surface;

    return Expanded(
      child: Container(
        color: surfaceBg,
        padding: MediaQuery.of(context).size.width < 1200
            ? EdgeInsets.only(right: 16, top: 24.0)
            : EdgeInsets.all(24),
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
          child: BlocBuilder<DealsBloc, DealsState>(
            builder: (context, state) {
              if (state is DealsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is DealsError) {
                return Center(
                  child: Text(
                    'Failed to load deals:\n${state.message}',
                    style: GoogleFonts.manrope(fontSize: 14, color: Colors.red),
                  ),
                );
              }

              if (state is! DealsLoaded) {
                return const SizedBox.shrink();
              }

              final deals = state.deals;

              final dealById = {for (final d in deals) d.id: d};

              // Flatten: deals -> documents
              final allDocs = <UiDocumentItem>[
                for (final d in deals) ...extractDocumentsFromDeal(d),
              ];

              // Filter by search: show doc if query is empty, or doc fields match, or parent deal matches
              final searchQuery = widget.searchQuery.trim();
              final docs = searchQuery.isEmpty
                  ? allDocs
                  : allDocs.where((doc) {
                      final docMatches = documentMatchesQuery(
                        doc,
                        searchQuery,
                        formatDate,
                      );
                      if (docMatches) return true;
                      final filter = widget.dealMatchesFilter;
                      if (filter == null) return false;
                      final deal = dealById[doc.dealId];
                      return deal != null && filter(deal);
                    }).toList();

              // Sort newest first
              docs.sort((a, b) {
                final dateA = a.date ?? DateTime(0);
                final dateB = b.date ?? DateTime(0);

                int result = dateA.compareTo(dateB);

                // sort by name
                if (result == 0) {
                  result = a.title.compareTo(b.title);
                }

                return _isAscending ? result : -result;
              });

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
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: neutralColor800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Documents.Found'.tr(
                                  args: [docs.length.toString()],
                                ),
                                style: GoogleFonts.manrope(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: neutralColor500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            InkWell(
                              onTap: _toggleSortOrder,
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                height: 32,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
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
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1, color: grayDivider),
                            itemBuilder: (context, index) {
                              final doc = docs[index];

                              return DocumentListItem(
                                fileId: doc.fileId,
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
                            icon: Image.asset(
                              'assets/icons/Download.png',
                              width: 18,
                              height: 18,
                              color: Colors.white,
                            ),
                            label: Text(
                              'Download.All'.tr(),
                              style: GoogleFonts.manrope(color: Colors.white),
                            ),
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
  final String fileId;

  const DocumentListItem({
    super.key,
    required this.fileId,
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
                  fontWeight: FontWeight.w500,
                  color: neutralColor500,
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
                      onPressed: () async {
                        try {
                          final api = getIt<HeimwattApiClient>();
                          final url = await api.getFileSignedUrl(fileId);

                          await launchUrl(
                            Uri.parse(url.url),
                            mode: LaunchMode.externalApplication,
                          );
                        } catch (e) {
                          print(e);
                        }
                      },
                      icon: const Icon(Icons.save_alt, size: 16.0),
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
  final DateTime? date; // if unknown -> null
  final String title; // e.g. "Quote QT-000001"
  final String fileId; // if you have it
  final String docKey; // property key (for debugging)

  UiDocumentItem({
    required this.dealId,
    required this.docKey,
    required this.sectionLabel,
    required this.title,
    this.productType,
    this.date,
    required this.fileId,
  });
}
