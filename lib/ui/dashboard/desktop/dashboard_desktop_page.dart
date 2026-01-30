import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heimwatt_flutter/ui/products/product_card_widget.dart';
import 'package:heimwatt_flutter/ui/sidebar/sidebar_widget.dart';
import '../../../../core/enum/product_enum.dart';
import '../../../core/injectable_config.dart';
import '../../../core/models/deal_model.dart';
import '../../bloc/deals_bloc.dart';
import '../../custom_widgets/custom_searchbar.dart';
import '../../custom_widgets/language_switcher_widget.dart';
import '../../products/product_filters_widget.dart';
import '../../theme/colors.dart';
import '../dashboard_base_widget.dart';
import '../documents_panel_widget.dart';

class DashboardDesktopPage extends StatefulWidget {
  const DashboardDesktopPage({super.key});

  @override
  State<DashboardDesktopPage> createState() => _DashboardDesktopPageState();
}

class _DashboardDesktopPageState extends State<DashboardDesktopPage> {
  Set<ProductEnum?> _selectedProjects = const {null}; // null = All Projects
  String _query = '';
  bool _dealMatchesProjectFilter(DealResponse deal) {
    if (_selectedProjects.contains(null)) return true; // All Projects

    final label = deal.properties['produkt__geklont__label'] as String?;
    final type = ProductEnumAsset.fromHubspotLabel(label); // returns ProductEnum? or ProductEnum
    return _selectedProjects.contains(type);
  }

  FilterCounts _buildCounts(List<DealResponse> deals) {
    final map = <ProductEnum?, int>{null: deals.length};

    for (final d in deals) {
      final label = d.properties['produkt__geklont__label'] as String?;
      final type = ProductEnumAsset.fromHubspotLabel(label);
      map[type] = (map[type] ?? 0) + 1;
    }

    return FilterCounts(projectCounts: map);
  }

  /// Returns true if the deal matches the search query (all displayed fields).
  bool dealMatchesQuery(DealResponse deal, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;

    final p = deal.properties;
    final words = q.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return true;

    bool hasQuote = (p['unterschriebenes_angebot']?.toString().trim().isNotEmpty ?? false);
    final stageLabel = _getMockedStageLabel(p);

    final productLabel = (p['produkt__geklont__label'] ?? '').toString().trim();
    final productTitle = productLabel.isEmpty ? 'Unknown.Product'.tr() : productLabel;

    final haystack = <String>[
      deal.id,
      (p['dealname'] ?? '').toString(),
      productTitle,
      (p['deal_stage_label'] ?? '').toString(),
      stageLabel,
      (p['telli_status_label'] ?? '').toString(),
      (p['objekt_adresszeile'] ?? '').toString(),
      (p['objekt_postleitzahl'] ?? '').toString(),
      (p['objekt_stadt'] ?? '').toString(),
      (p['implementation_timeframe_label'] ?? '').toString(),
      (p['energy_consumption'] ?? '').toString(),
      (p['consumption_unit_label'] ?? '').toString(),
      (p['beheizte_wohnflache'] ?? '').toString(),
      (p['alter_des_gebaudes'] ?? '').toString(),
      (p['anzahl_der_personen'] ?? '').toString(),
      (p['heizungstyp_der_bestehenden_anlage_label'] ?? '').toString(),
      (p['beheizung_der_raeume_label'] ?? '').toString(),
      if (hasQuote) 'quote angebot ready unterschriebenes angebot',
    ].join(' ').toLowerCase();

    return words.every((word) => haystack.contains(word));
  }

  String _getMockedStageLabel(Map<String, dynamic> properties) {
    if (properties['deal_stage_label'] != null &&
        properties['deal_stage_label'].toString().trim().isNotEmpty) {
      return properties['deal_stage_label'].toString();
    }

    final hasQuote =
        properties['unterschriebenes_angebot'] != null &&
        properties['unterschriebenes_angebot'].toString().trim().isNotEmpty;

    if (hasQuote) {
      return tr('Quote.Status.Ready'); 
    }

    final rawStageId = properties['dealstage']?.toString();
    switch (rawStageId) {
      case '157247220': //dealstage id
        return tr('Quote.Status'); 
      default:
        return tr('Quote.Status'); 
    }
  }

  static const double _breakpointWide = 1200;
  static const double _docPanelWidthFraction = 0.32;
  static const double _docPanelMinWidth = 320;
  static const double _docPanelMaxWidth = 560;
  static const double _docPanelHeightFraction = 0.35;
  static const double _docPanelMinHeight = 260;
  static const double _docPanelMaxHeight = 420;

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width > _breakpointWide;
    final documentsPanelWidth = (size.width * _docPanelWidthFraction).clamp(
      _docPanelMinWidth,
      _docPanelMaxWidth,
    );
    final documentsPanelHeight = (size.height * _docPanelHeightFraction).clamp(
      _docPanelMinHeight,
      _docPanelMaxHeight,
    );

    return BaseWindowWidget(
      fullScreen: true,
      childWidget: SafeArea(
        child: Row(
          children: [
            Sidebar(folder: SidebarEnum.dashboard),
            mainContent(context, scrollController, documentsPanelHeight, isWide),
            isWide
                ? Container(
                    color: grayBackGround,
                    width: documentsPanelWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 24.0, top: 28.0, right: 24),
                          child: Row(
                            children: [
                              const LanguageSwitcher(),
                              const SizedBox(width: 12),
                              Expanded(
                                child: CustomSearchBar(
                                  onChanged: (v) => setState(() => _query = v),
                                ),
                              ),
                            ],
                          ),
                        ),
                        DocumentsPanel(
                          searchQuery: _query,
                          dealMatchesFilter: _query.isEmpty
                              ? null
                              : (d) => dealMatchesQuery(d, _query),
                        ),
                      ],
                    ),
                  )
                : Container(),
          ],
        ),
      ),
    );
  }

  Expanded mainContent(
    BuildContext context,
    ScrollController scrollController,
    double documentsPanelHeight,
    bool isWide,
  ) {
    num? parseNum(dynamic v) {
      if (v == null) return null;
      if (v is num) return v;
      return num.tryParse(v.toString());
    }

    String s(dynamic v) => v == null ? '' : v.toString();

    bool has(String? v) => v != null && v.trim().isNotEmpty;

    String buildAddress(Map<String, dynamic> p, String fallback) {
      final street = p['objekt_adresszeile'] as String?;
      final zip = p['objekt_postleitzahl'] as String?;
      final city = p['objekt_stadt'] as String?;

      final parts = <String>[
        if (has(street)) street!.trim(),
        [
          if (has(zip)) zip!.trim(),
          if (has(city)) city!.trim(),
        ].where((e) => e.isNotEmpty).join(' '),
      ].where((e) => e.trim().isNotEmpty).toList();

      final addr = parts.join(', ');
      return addr.isNotEmpty ? addr : fallback;
    }

    return Expanded(
      flex: 2,
      child: Container(
        color: grayBackGround,
        padding: const EdgeInsets.only(left: 24, top: 22.0, bottom: 16.0),
        child: BlocBuilder<DealsBloc, DealsState>(
          builder: (context, state) {
            if (state is DealsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is DealsError) {
              return Center(
                child: Column(
                  children: [
                    Text(
                      '${'Error.Deals'.tr()}\n${state.message}',
                      style: GoogleFonts.manrope(fontSize: 14),
                    ),
                    SizedBox(height: 8.0),
                    ElevatedButton(
                      onPressed: () {
                        getIt<DealsBloc>().add(LoadDealsEvent());
                      },
                      child: Text('Reload'.tr(), style: GoogleFonts.manrope(fontSize: 14)),
                    ),
                  ],
                ),
              );
            }

            if (state is DealsLoaded) {
              final allDeals = state.deals;
              final counts = _buildCounts(allDeals);
              final listDeal = allDeals
                  .where(_dealMatchesProjectFilter)
                  .where((d) => dealMatchesQuery(d, _query))
                  .toList();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dashboard'.tr(),
                            style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${listDeal.length} ${'Dashboard.Hint'.tr()}',
                            style: GoogleFonts.manrope(fontSize: 14, color: notActiveIcon),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 16.0, top: 0.0),
                        child: FilterButton(
                          counts: counts,
                          initialProjects: _selectedProjects,
                          onApply: (res) {
                            setState(() {
                              _selectedProjects = res.projects;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18.0),

                  Expanded(
                    child: Scrollbar(
                      controller: scrollController,
                      thumbVisibility: true,
                      thickness: 6,
                      radius: const Radius.circular(8),
                      interactive: true,
                      child: ListView.separated(
                        controller: scrollController,
                        itemCount: listDeal.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 16),
                        padding: const EdgeInsets.only(right: 16.0),
                        itemBuilder: (context, index) {
                          final deal = listDeal[index];

                          final p = deal.properties;

                          // labels + fields
                          final produktLabel = p['produkt__geklont__label'] as String?;
                          final dealName = (p['dealname'] as String?) ?? '';
                          final stageLabel = _getMockedStageLabel(p);
                          final telliStatusLabel = p['telli_status_label'] as String?;

                          final productType = ProductEnumAsset.fromHubspotLabel(
                            deal.properties['produkt__geklont__label'] as String?,
                          );

                          final hasQuote =
                              deal.properties['unterschriebenes_angebot'] != null &&
                              deal.properties['unterschriebenes_angebot']
                                  .toString()
                                  .trim()
                                  .isNotEmpty;
                          final descriptionKey = hasQuote
                              ? 'Quote.Description.Ready'
                              : 'Quote.Description';
                          final address = buildAddress(p, telliStatusLabel ?? dealName);

                          return ProductCard(
                            id: deal.id,
                            iconBg: secondary900,
                            iconData: productType.assetPath,
                            title: produktLabel ?? 'Unknown.Product'.tr(),
                            statusText: stageLabel,
                            description: descriptionKey.tr(args: [dealName]),
                            address: address,
                            progressPercent: 1.0,
                            date: deal.createdAt.toString(),

                            // ✅ new facts mapping
                            implementationTimeframeLabel:
                                p['implementation_timeframe_label'] as String?,
                            energyConsumption: parseNum(p['energy_consumption']),
                            consumptionUnitLabel: p['consumption_unit_label'] as String?,
                            heatedLivingArea: parseNum(p['beheizte_wohnflache']),
                            buildingAge: s(p['alter_des_gebaudes']).trim().isEmpty
                                ? null
                                : s(p['alter_des_gebaudes']),
                            personsCount: s(p['anzahl_der_personen']).trim().isEmpty
                                ? null
                                : s(p['anzahl_der_personen']),
                            existingHeatingTypeLabel:
                                p['heizungstyp_der_bestehenden_anlage_label'] as String?,
                            roomHeatingLabel: p['beheizung_der_raeume_label'] as String?,
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 8.0),
                  isWide
                      ? Container()
                      : SizedBox(
                          height: documentsPanelHeight,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0, right: 24.0),
                                child: Row(
                                  children: [
                                    const LanguageSwitcher(),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: CustomSearchBar(
                                        onChanged: (v) => setState(() => _query = v),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              DocumentsPanel(
                                searchQuery: _query,
                                dealMatchesFilter: _query.isEmpty
                                    ? null
                                    : (d) => dealMatchesQuery(d, _query),
                              ),
                            ],
                          ),
                        ),
                ],
              );
            }

            // DealsInitial / default
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
