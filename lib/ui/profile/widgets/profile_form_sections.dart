import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/colors.dart';
import 'city_dropdown_field.dart';

/// Contact property keys used for profile (HubSpot-style).
abstract class ProfileContactKeys {
  ProfileContactKeys._();
  static const id = 'hs_object_id';
  static const firstname = 'firstname';
  static const lastname = 'lastname';
  static const email = 'email';
  static const phone = 'phone';
  static const billingStreet = 'billing_address_street';
  static const billingZip = 'billing_address_zip';
  static const billingCity = 'billing_address_city';
  static const addressStreet = 'address_street';
  static const addressZip = 'address_zip';
  static const addressCity = 'address_city';
}

/// Account details form (full name, email, phone) bound to contact state.
class ProfileAccountDetailsForm extends StatelessWidget {
  const ProfileAccountDetailsForm({super.key, this.contactProperties, this.isMobile = false});

  final bool isMobile;
  final Map<String, dynamic>? contactProperties;

  @override
  Widget build(BuildContext context) {
    final userId = contactProperties?[ProfileContactKeys.id]?.toString() ?? '';

    final firstName = contactProperties?[ProfileContactKeys.firstname]?.toString() ?? '';
    final lastName = contactProperties?[ProfileContactKeys.lastname]?.toString() ?? '';
    final fullName = '$firstName $lastName'.trim();
    final email = contactProperties?[ProfileContactKeys.email]?.toString() ?? '';
    final phone = contactProperties?[ProfileContactKeys.phone]?.toString() ?? '';

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: isMobile ? 8 : 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                tr('Profile.Account.Details'),
                style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              if (userId.isNotEmpty) ...[
                const SizedBox(width: 8),
                Text(
                  'ID: $userId',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    color: neutralColor600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (isMobile) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 24), 
            child: Text(
              tr('Profile.Account.Details.Hint'),
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: neutralColor700, 
              ),
            ),
          ),
        ],
        ProfileLabeledField(
          label: 'Profile.Account.Full.Name'.tr(),
          initialValue: fullName,
          hasEditIcon: true,
        ),
        const SizedBox(height: 8),
        ProfileLabeledField(
          label: 'Profile.Account.Email'.tr(),
          initialValue: email,
          hasEditIcon: true,
        ),
        const SizedBox(height: 8),
        ProfileLabeledField(
          label: 'Profile.Account.Phone.Number'.tr(),
          initialValue: phone,
          hasEditIcon: true,
        ),
      ],
    );
  }
}

/// Billing address form bound to contact state.
class ProfileBillingAddressForm extends StatelessWidget {
  const ProfileBillingAddressForm({super.key, this.contactProperties});

  final Map<String, dynamic>? contactProperties;

  @override
  Widget build(BuildContext context) {
    final postalCode = contactProperties?[ProfileContactKeys.billingZip]?.toString() ?? '';
    final city = contactProperties?[ProfileContactKeys.billingCity]?.toString() ?? '';
    final street = contactProperties?[ProfileContactKeys.billingStreet]?.toString() ?? '';

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Text(
            tr('Profile.Account.Billing.Address'),
            style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ),
        ProfileLabeledField(
          label: 'Profile.Account.Current.Postal.Code'.tr(),
          initialValue: postalCode,
        ),
        const SizedBox(height: 8),
        CityDropdownField(value: city.isEmpty ? null : city),
        const SizedBox(height: 8),
        ProfileLabeledField(label: 'Profile.Account.Current.Street'.tr(), initialValue: street),
      ],
    );
  }
}

/// Registration address form bound to contact state.
class ProfileRegistrationAddressForm extends StatelessWidget {
  const ProfileRegistrationAddressForm({super.key, this.contactProperties});

  final Map<String, dynamic>? contactProperties;

  @override
  Widget build(BuildContext context) {
    final postalCode = contactProperties?[ProfileContactKeys.addressZip]?.toString() ?? '';
    final city = contactProperties?[ProfileContactKeys.addressCity]?.toString() ?? '';
    final street = contactProperties?[ProfileContactKeys.addressStreet]?.toString() ?? '';

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Text(
            'Profile.Account.Registration.Address'.tr(),
            style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ),
        ProfileLabeledField(
          label: 'Profile.Account.Current.Postal.Code'.tr(),
          initialValue: postalCode,
        ),
        const SizedBox(height: 8),
        CityDropdownField(value: city.isEmpty ? null : city),
        const SizedBox(height: 8),
        ProfileLabeledField(label: 'Profile.Account.Current.Street'.tr(), initialValue: street),
      ],
    );
  }
}

/// Labeled text field with optional initial value from contact state.
class ProfileLabeledField extends StatefulWidget {
  const ProfileLabeledField({
    super.key,
    required this.label,
    this.initialValue,
    this.hasEditIcon = false,
  });

  final String label;
  final String? initialValue;
  final bool hasEditIcon;

  @override
  State<ProfileLabeledField> createState() => _ProfileLabeledFieldState();
}

class _ProfileLabeledFieldState extends State<ProfileLabeledField> {
  late final TextEditingController _controller;
  bool _isEditing = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue ?? '');
  }

  @override
  void didUpdateWidget(covariant ProfileLabeledField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue &&
        _controller.text != (widget.initialValue ?? '')) {
      _controller.text = widget.initialValue ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _toggleEditing() {
    setState(() {
      _isEditing = !_isEditing;
    });
    if (_isEditing) {
      // Delay slightly to allow the UI to update to editable state before requesting focus
      Future.delayed(const Duration(milliseconds: 50), () {
        if (mounted) {
          FocusScope.of(context).requestFocus(_focusNode);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // If hasEditIcon is true, the field is read-only until _isEditing is true.
    // If hasEditIcon is false, the field behaves as a standard TextField (editable).
    final bool isReadOnly = widget.hasEditIcon && !_isEditing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(widget.label, style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          readOnly: isReadOnly,
          decoration: InputDecoration(
            suffixIcon: widget.hasEditIcon
                ? IconButton(
                    icon: SvgPicture.asset('assets/icons/EditField.svg', width: 18, height: 18),
                    onPressed: _toggleEditing,
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
