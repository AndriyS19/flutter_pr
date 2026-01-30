import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:heimwatt_flutter/ui/sidebar/sidebar_widget.dart';
import '../../../../core/enum/product_enum.dart';
import '../bloc/deal_bloc.dart';
import '../dashboard/dashboard_base_widget.dart';
import '../theme/colors.dart';
import 'deal_card_full_widget.dart';
import 'deal_documents_panel.dart';

class DealDesktopPage extends StatefulWidget {
  const DealDesktopPage({super.key});

  @override
  State<DealDesktopPage> createState() => _DealDesktopPageState();
}

class _DealDesktopPageState extends State<DealDesktopPage> {
  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();
    return BaseWindowWidget(
      childWidget: SafeArea(
        child: Row(
          children: [
            Sidebar(folder: SidebarEnum.dashboard),
            mainContent(scrollController),
            MediaQuery.of(context).size.width > 1200
                ? SizedBox(width: 448, child: const DealDocumentsPanel())
                : Container(),
          ],
        ),
      ),
    );
  }

  Widget mainContent(ScrollController scrollController) {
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
        padding: const EdgeInsets.only(left: 24, top: 24.0, bottom: 16.0),
        child: BlocBuilder<DealBloc, DealState>(
          builder: (context, state) {
            if (state is DealLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is DealError) {
              return Center(
                child: Text(
                  state.message,
                  style: GoogleFonts.manrope(fontSize: 14, color: Colors.red),
                ),
              );
            }

            if (state is! DealLoaded) {
              return const SizedBox.shrink();
            }

            final deal = state.deal;
            final p = deal.properties;

            // labels + fields
            final produktLabel = p['produkt__geklont__label'] as String?;
            final dealName = (p['dealname'] as String?) ?? '';
            final stageLabel = p['deal_stage_label'] as String?;
            final telliStatusLabel = p['telli_status_label'] as String?;

            final productType = ProductEnumAsset.fromHubspotLabel(
              deal.properties['produkt__geklont__label'] as String?,
            );

            final address = buildAddress(p, telliStatusLabel ?? dealName);
            final hasQuote =
                deal.properties['unterschriebenes_angebot'] != null &&
                deal.properties['unterschriebenes_angebot'].toString().trim().isNotEmpty;
            final descriptionKey = hasQuote ? 'Quote.Description.Ready' : 'Quote.Description';
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => context.go('/dashboard'),
                      child: const Center(child: Icon(Icons.arrow_back_ios_new, size: 16.0)),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: Text(
                        dealName,
                        style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Container(),
                  ],
                ),

                const SizedBox(height: 4),
                Text(deal.id, style: GoogleFonts.manrope(fontSize: 14, color: notActiveIcon)),
                const SizedBox(height: 16),

                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        right: MediaQuery.of(context).size.width < 1200 ? 24.0 : 0.0,
                      ),
                      child: DealCardFullWidget(
                        iconBg: secondary900,
                        iconData: productType.assetPath,
                        title: produktLabel ?? 'Unknown.Product'.tr(),
                        statusText: stageLabel ?? '',
                        description: descriptionKey.tr(args: [produktLabel ?? '']),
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
                      ),
                    ),
                    MediaQuery.of(context).size.width < 1200
                        ? SizedBox(height: 448, child: const DealDocumentsPanel())
                        : Container(),
                  ],
                ),

                const SizedBox(height: 16.0),
              ],
            );
          },
        ),
      ),
    );
  }
}
