import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/enum/product_enum.dart';
import '../../bloc/deals_bloc.dart';
import '../../custom_widgets/pill_tabs_widget.dart';
import '../../products/product_card_widget.dart';
import '../../sidebar/sidebar_widget.dart';
import '../../theme/colors.dart';
import '../documents_panel_widget.dart';

class DashboardMobilePage extends StatefulWidget {
  const DashboardMobilePage({super.key});

  @override
  State<DashboardMobilePage> createState() => _DashboardMobilePageState();
}

class _DashboardMobilePageState extends State<DashboardMobilePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int currentTab = 0;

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

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();
    return Scaffold(
      key: _scaffoldKey,
      drawer: Sidebar(folder: SidebarEnum.dashboard),
      backgroundColor: grayBackGround,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 19,
                  child: Image.asset('assets/images/login_app.png'),
                ),
                IconButton(
                  onPressed: () {
                    _scaffoldKey.currentState?.openDrawer();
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
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0, bottom: 8.0),
            child: SafePillTabs(
              items: ['General'.tr(), 'Documents'.tr()],
              onChanged: (i) {
                setState(() {
                  currentTab = i;
                });
              },
            ),
          ),
          currentTab == 0
              ? mainContent(scrollController)
              : const DocumentsPanel(),

          // DocumentsPanel()
        ],
      ),
    );
  }

  Expanded mainContent(ScrollController scrollController) {
    return Expanded(
      flex: 2,
      child: Container(
        color: grayBackGround,
        padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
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
                      onPressed: () {},
                      child: Text(
                        'Reload'.tr(),
                        style: GoogleFonts.manrope(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              );
            }

            if (state is! DealsLoaded) {
              return const SizedBox();
            }

            final listDeal = state.deals;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top header row
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0, right: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Dashboard'.tr(),
                        style: GoogleFonts.manrope(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${listDeal.length} ${'Dashboard.Hint'.tr()}',
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          color: notActiveIcon,
                        ),
                      ),
                    ],
                  ),
                ),

                // Main list of deals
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

                        // old reads (labels)
                        final produktLabel =
                            p['produkt__geklont__label'] as String?;
                        final stageLabel = _getMockedStageLabel(p);
                        final telliStatusLabel =
                            p['telli_status_label'] as String?;

                        final productType = ProductEnumAsset.fromHubspotLabel(
                          deal.properties['produkt__geklont__label'] as String?,
                        );

                        // build address (recommended)
                        final street = p['objekt_adresszeile'] as String?;
                        final zip = p['objekt_postleitzahl'] as String?;
                        final city = p['objekt_stadt'] as String?;
                        final address = [
                          if (street != null && street.trim().isNotEmpty)
                            street.trim(),
                          [
                            if (zip != null && zip.trim().isNotEmpty)
                              zip.trim(),
                            if (city != null && city.trim().isNotEmpty)
                              city.trim(),
                          ].where((e) => e.isNotEmpty).join(' '),
                        ].where((e) => e.trim().isNotEmpty).join(', ');

                        // helpers for num parsing (HubSpot sometimes returns strings)
                        num? parseNum(dynamic v) {
                          if (v == null) return null;
                          if (v is num) return v;
                          return num.tryParse(v.toString());
                        }

                        final hasQuote =
                            deal.properties['unterschriebenes_angebot'] !=
                                null &&
                            deal.properties['unterschriebenes_angebot']
                                .toString()
                                .trim()
                                .isNotEmpty;
                        final descriptionKey = hasQuote
                            ? 'Quote.Description.Ready'
                            : 'Quote.Description';
                        return ProductCard(
                          id: deal.id,
                          iconBg: secondary900,
                          iconData: productType.assetPath,
                          isMobile: true,

                          // same mapping as before
                          title: produktLabel ?? 'Unknown.Product'.tr(),
                          statusText: stageLabel,
                          description: descriptionKey.tr(
                            args: [produktLabel ?? ''],
                          ),
                          address: address.isNotEmpty
                              ? address
                              : (telliStatusLabel ?? deal.id),
                          progressPercent: 1.0,
                          date: deal.createdAt.toString(),

                          // ✅ new facts mapping (labels when show_labels=true)
                          implementationTimeframeLabel:
                              p['implementation_timeframe_label'] as String?,

                          energyConsumption: parseNum(p['energy_consumption']),
                          consumptionUnitLabel:
                              p['consumption_unit_label'] as String?,

                          heatedLivingArea: parseNum(p['beheizte_wohnflache']),
                          buildingAge: p['alter_des_gebaudes']?.toString(),
                          personsCount: p['anzahl_der_personen']?.toString(),

                          existingHeatingTypeLabel:
                              p['heizungstyp_der_bestehenden_anlage_label']
                                  as String?,

                          roomHeatingLabel:
                              p['beheizung_der_raeume_label'] as String?,
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
