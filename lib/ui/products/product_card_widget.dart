import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:heimwatt_flutter/ui/custom_widgets/time_line_indicator.dart';

import '../theme/colors.dart';

class ProductCard extends StatelessWidget {
  final Color iconBg;
  final String iconData;
  final String title;
  final String statusText;
  final String description;
  final String address;
  final String date;
  final double progressPercent;
  final bool isMobile;

  // Optional fields
  final String? implementationTimeframeLabel;
  final num? energyConsumption;
  final String? consumptionUnitLabel;
  final num? heatedLivingArea;
  final String? buildingAge;
  final String? personsCount;
  final String? id;
  final String? existingHeatingTypeLabel;
  final String? roomHeatingLabel;

  const ProductCard({
    super.key,
    required this.id,
    required this.iconBg,
    required this.iconData,
    required this.title,
    required this.statusText,
    required this.description,
    required this.address,
    required this.date,
    required this.progressPercent,
    this.isMobile = false,
    this.implementationTimeframeLabel,
    this.energyConsumption,
    this.consumptionUnitLabel,
    this.heatedLivingArea,
    this.buildingAge,
    this.personsCount,
    this.existingHeatingTypeLabel,
    this.roomHeatingLabel,
  });

  bool _hasText(String? v) => v != null && v.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final facts = <_FactItem>[
      if (_hasText(implementationTimeframeLabel))
        _FactItem(icon: Icons.calendar_today, text: implementationTimeframeLabel!),
      if (energyConsumption != null)
        _FactItem(
          icon: Icons.bolt,
          text: '${energyConsumption!.toString()}${_hasText(consumptionUnitLabel) ? ' $consumptionUnitLabel' : ''}',
        ),
      if (_hasText(personsCount))
        _FactItem(icon: Icons.group, text: personsCount!),
      if (_hasText(buildingAge))
        _FactItem(icon: Icons.home, text: buildingAge!),
      if (heatedLivingArea != null)
        _FactItem(icon: Icons.square_foot, text: '${heatedLivingArea!.toString()} m²'),
      if (_hasText(existingHeatingTypeLabel))
        _FactItem(icon: Icons.local_fire_department, text: existingHeatingTypeLabel!),
      if (_hasText(roomHeatingLabel))
        _FactItem(icon: Icons.thermostat, text: roomHeatingLabel!),
    ];

    return InkWell(
      onTap: () {
        if (id != null) {
          context.go('/dashboard/deal/$id');
        }
      },
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(
            color: Theme.of(context).colorScheme.scrim.withValues(alpha: 0.07),
          ),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: isMobile
            ? EdgeInsets.zero 
            : const EdgeInsets.only(right: 24.0, left: 24.0, bottom: 16.0),
        child: IntrinsicHeight(
          child: isMobile
              ? _buildMobileLayout(context, facts)
              : _buildDesktopLayout(context, facts),
        ),
      ),
    );
  }

  // --- Mobile Layout ---
  Widget _buildMobileLayout(BuildContext context, List<_FactItem> facts) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsetsGeometry.directional(top: 20, start: 20, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center, 
                  children: [
                    _buildIconBox(context),
                    
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        statusText,
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: neutralColor800,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),

                Text(
                  title,
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: baseCardForeground,
                  ),
                ),
                const SizedBox(height: 8),

                _buildDescription(),
                
                if (facts.isNotEmpty) _buildFacts(facts),

                const SizedBox(height: 16),
                _buildAddress(),
              ],
            ),
          ),
        ),
        
        // Timeline
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 24, bottom: 24),
          child: const ProjectTimelineNarrow(height: double.infinity, width: 24),
        )
      ],
    );
  }

  // --- Desktop Layout ---
  Widget _buildDesktopLayout(BuildContext context, List<_FactItem> facts) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Column(
            children: [
              _buildIconBox(context),
              Expanded(
                child: Container(
                  width: 1.0,
                  color: verticalDivider,
                  margin: const EdgeInsets.only(top: 8.0, bottom: 8),
                ),
              )
            ],
          ),
        ),
        const SizedBox(width: 24),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 44, 
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: GoogleFonts.manrope(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: baseCardForeground,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        statusText,
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: neutralColor800,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 8),

                _buildDescription(),

                if (facts.isNotEmpty) _buildFacts(facts),

                const SizedBox(height: 12),
                _buildAddress(),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
        
        // Timeline
        const SizedBox(width: 8),
        Padding(padding: EdgeInsetsGeometry.directional(bottom: 8),
        child: const ProjectTimelineNarrow(height: 140, width: 24),)
      ],
    );
  }

  Widget _buildIconBox(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: iconBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Image.asset(
          iconData,
          color: Theme.of(context).colorScheme.scrim,
          width: 24, 
          height: 24,
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      description,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.manrope(
        fontSize: 14,
        height: 1.4,
        color: neutralColor700,
      ),
    );
  }

  Widget _buildFacts(List<_FactItem> facts) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        children: facts
            .map((f) => _FactChip(icon: f.icon, text: f.text))
            .toList(),
      ),
    );
  }

  Widget _buildAddress() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/icons/Location.png',
          color: notActiveIcon,
          width: 16.0,
          height: 16.0,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            address,
            style: GoogleFonts.manrope(
              fontSize: 13,
              color: notActiveIcon,
            ),
          ),
        ),
      ],
    );
  }
}

String formatUserDateLocalized(String isoDate, BuildContext context) {
  final locale = context.locale.toString();
  final dt = DateTime.parse(isoDate).toLocal();
  return DateFormat.yMMMMd(locale).format(dt);
}

class _FactItem {
  final IconData icon;
  final String text;
  const _FactItem({required this.icon, required this.text});
}

class _FactChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _FactChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: grayBackGround,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: notActiveIcon, size: 15),
          const SizedBox(width: 6),
          Text(
            text,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: notActiveIcon,
            ),
          ),
        ],
      ),
    );
  }
}