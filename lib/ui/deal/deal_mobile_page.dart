import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/enum/product_enum.dart';

import '../../core/models/deal_model.dart';
import '../bloc/deal_bloc.dart';
import '../custom_widgets/pill_tabs_widget.dart';
import '../sidebar/sidebar_widget.dart';
import '../theme/colors.dart';
import 'deal_card_full_widget.dart';
import 'deal_documents_panel.dart';

class DealMobilePage extends StatefulWidget {
  const DealMobilePage({super.key});

  @override
  State<DealMobilePage> createState() => _DealMobilePageState();
}

class _DealMobilePageState extends State<DealMobilePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int currentTab = 0;

  @override
  Widget build(BuildContext context) {
    // (Better: make this a field in State and dispose it in dispose())
    final scrollController = ScrollController();

    return Scaffold(
      key: _scaffoldKey,
      drawer: Sidebar(folder: SidebarEnum.dashboard),
      backgroundColor: grayBackGround,
      body: BlocBuilder<DealBloc, DealState>(
        builder: (context, state) {
          if (state is DealLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DealError) {
            return Center(
              child: Text(
                state.message,
                style: GoogleFonts.manrope(fontSize: 14, color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          if (state is! DealLoaded) {
            // DealInitial or unexpected state
            return const SizedBox.shrink();
          }

          final deal = state.deal;
          final dealName = deal.properties['dealname'] as String? ?? '';

          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top app bar row
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        context.go('/dashboard');
                      },
                      icon: const Icon(Icons.arrow_back_ios_new, size: 16.0),
                    ),
                    Expanded(
                      child: Text(
                        dealName,
                        style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w600),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 16.0),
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

              // Tabs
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

              // Content
              currentTab == 0
                  ? mainContent(scrollController, deal)
                  : const Expanded(child: DealDocumentsPanel()),
            ],
          );
        },
      ),
    );
  }

  Expanded mainContent(ScrollController scrollController, DealResponse deal) {
    final p = deal.properties;
    final dealName = (p['dealname'] as String?) ?? '';
    // old reads (labels)
    final produktLabel = p['produkt__geklont__label'] as String?;
    final stageLabel = p['deal_stage_label'] as String?;
    final telliStatusLabel = p['telli_status_label'] as String?;

    final productType = ProductEnumAsset.fromHubspotLabel(
      deal.properties['produkt__geklont__label'] as String?,
    );

    // build address (recommended)
    final street = p['objekt_adresszeile'] as String?;
    final zip = p['objekt_postleitzahl'] as String?;
    final city = p['objekt_stadt'] as String?;
    final address = [
      if (street != null && street.trim().isNotEmpty) street.trim(),
      [
        if (zip != null && zip.trim().isNotEmpty) zip.trim(),
        if (city != null && city.trim().isNotEmpty) city.trim(),
      ].where((e) => e.isNotEmpty).join(' '),
    ].where((e) => e.trim().isNotEmpty).join(', ');

    // helpers for num parsing (HubSpot sometimes returns strings)
    num? parseNum(dynamic v) {
      if (v == null) return null;
      if (v is num) return v;
      return num.tryParse(v.toString());
    }

    final hasQuote =
        deal.properties['unterschriebenes_angebot'] != null &&
        deal.properties['unterschriebenes_angebot'].toString().trim().isNotEmpty;
    final descriptionKey = hasQuote ? 'Quote.Description.Ready' : 'Quote.Description';
    return Expanded(
      flex: 2,
      child: Container(
        color: grayBackGround,
        padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(deal.id, style: GoogleFonts.manrope(fontSize: 14, color: notActiveIcon)),
            const SizedBox(height: 16),

            DealCardFullWidget(
              iconBg: secondary900,
              iconData: productType.assetPath,

              // same mapping as before
              title: produktLabel ?? 'Unknown.Product'.tr(),
              statusText: stageLabel ?? '',
              description: descriptionKey.tr(args: [dealName]),
              address: address.isNotEmpty ? address : (telliStatusLabel ?? deal.id),
              progressPercent: 1.0,
              date: deal.createdAt.toString(),

              // ✅ new facts mapping (labels when show_labels=true)
              implementationTimeframeLabel: p['implementation_timeframe_label'] as String?,

              energyConsumption: parseNum(p['energy_consumption']),
              consumptionUnitLabel: p['consumption_unit_label'] as String?,

              heatedLivingArea: parseNum(p['beheizte_wohnflache']),
              buildingAge: p['alter_des_gebaudes']?.toString(),
              personsCount: p['anzahl_der_personen']?.toString(),

              existingHeatingTypeLabel: p['heizungstyp_der_bestehenden_anlage_label'] as String?,

              roomHeatingLabel: p['beheizung_der_raeume_label'] as String?,
            ),
          ],
        ),
      ),
    );
  }
}
