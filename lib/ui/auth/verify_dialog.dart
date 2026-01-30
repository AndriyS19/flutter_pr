import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/firebase/auth_service.dart';
import '../custom_widgets/shake_widget.dart';
import '../theme/colors.dart';

Future<VerifyResult?> showVerifyDataDialog(BuildContext context) {
  return showDialog<VerifyResult>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const VerifyDataDialog(),
  );
}

Future<void> showVerifySuccessDialog(BuildContext context) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 405),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: Image.asset(
                    'assets/images/login_app.png', // change to your asset!
                    height: 19,
                  ),
                ),

                Text(
                  "Submission.Complete".tr(),
                  style: GoogleFonts.manrope(
                    fontSize: 24.0,
                    fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                Text(
                  "Submission.Hint".tr(),
                  style: GoogleFonts.manrope(
                    fontSize: 14.0, color: neutralColor700),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool("verified_user", true);
                      Navigator.of(context).pop(); // close success dialog
                      Navigator.of(context).pop(); // close original verify flow
                    },
                    child: Text("Submission.Button".tr()),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class VerifyResult {
  final String fullName;
  final String email;
  final String phone;
  final String billingPostal;
  final String billingCity;
  final String billingStreet;
  final String regPostal;
  final String regCity;
  final String regStreet;
  const VerifyResult({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.billingPostal,
    required this.billingCity,
    required this.billingStreet,
    required this.regPostal,
    required this.regCity,
    required this.regStreet,
  });
}

/// -------- DIALOG ------------------------------------------------------------

class VerifyDataDialog extends StatefulWidget {
  const VerifyDataDialog({super.key});

  @override
  State<VerifyDataDialog> createState() => _VerifyDataDialogState();
}

enum _Step { account, billing, registration }

class _VerifyDataDialogState extends State<VerifyDataDialog> {
  _Step current = _Step.account;

  // simple controllers (replace with your own form state)
  final fullName = TextEditingController();
  final email = TextEditingController(text: AuthService.instance.user?.email ?? '');
  final phone = TextEditingController();

  final billPostal = TextEditingController();
  String billCity = 'Berlin';
  final billStreet = TextEditingController();

  final regPostal = TextEditingController();
  String regCity = 'Berlin';
  final regStreet = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  final _shakeNameKey = GlobalKey<ShakeWidgetState>();
  final _shakeEmailKey = GlobalKey<ShakeWidgetState>();
  final _shakePhoneKey = GlobalKey<ShakeWidgetState>();

  final _shakeBillPostalKey = GlobalKey<ShakeWidgetState>();
  final _shakeBillCityKey = GlobalKey<ShakeWidgetState>();   // wraps the dropdown
  final _shakeBillStreetKey = GlobalKey<ShakeWidgetState>();

  final _shakeRegPostalKey = GlobalKey<ShakeWidgetState>();
  final _shakeRegCityKey = GlobalKey<ShakeWidgetState>();    // wraps the dropdown
  final _shakeRegStreetKey = GlobalKey<ShakeWidgetState>();
  void _next() {
    // keep existing form validator if you want red error borders
    if (!_formKey.currentState!.validate()) {
      // also shake empties for better feedback
      if (!_validateCurrentStep()) return;
      // if form fails but fields not empty (e.g., other rules), still block
      return;
    }

    // additionally block if any empty (covers non-Form widgets like dropdown/phone)
    if (!_validateCurrentStep()) return;

    setState(() {
      if (current == _Step.account) {
        current = _Step.billing;
      } else if (current == _Step.billing) {
        current = _Step.registration;
      } else {
        // finish
        // Navigator.of(context).pop(
        //   VerifyResult(
        //     fullName: fullName.text,
        //     email: email.text,
        //     phone: phone.text,
        //     billingPostal: billPostal.text,
        //     billingCity: billCity,
        //     billingStreet: billStreet.text,
        //     regPostal: regPostal.text,
        //     regCity: regCity,
        //     regStreet: regStreet.text,
        //   ),
        // );
        showVerifySuccessDialog(context);
        return;
      }
    });
  }

  bool _validateCurrentStep() {
    bool ok = true;

    switch (current) {
      case _Step.account:
        if (fullName.text.trim().isEmpty) { _shakeNameKey.currentState?.shake(); ok = false; }
        if (email.text.trim().isEmpty)     { _shakeEmailKey.currentState?.shake(); ok = false; }
        if (phone.text.trim().isEmpty)     { _shakePhoneKey.currentState?.shake(); ok = false; }
        break;

      case _Step.billing:
        if (billPostal.text.trim().isEmpty) { _shakeBillPostalKey.currentState?.shake(); ok = false; }
        if (billCity.trim().isEmpty)         { _shakeBillCityKey.currentState?.shake(); ok = false; }
        if (billStreet.text.trim().isEmpty)  { _shakeBillStreetKey.currentState?.shake(); ok = false; }
        break;

      case _Step.registration:
        if (regPostal.text.trim().isEmpty) { _shakeRegPostalKey.currentState?.shake(); ok = false; }
        if (regCity.trim().isEmpty)         { _shakeRegCityKey.currentState?.shake(); ok = false; }
        if (regStreet.text.trim().isEmpty)  { _shakeRegStreetKey.currentState?.shake(); ok = false; }
        break;
    }

    return ok;
  }

  void _back() {
    setState(() {
      if (current == _Step.registration) {
        current = _Step.billing;
      } else if (current == _Step.billing) {
        current = _Step.account;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 405),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title + close
                Row(
                  children: [
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Verify.Data'.tr(),
                        textAlign: TextAlign.center,
                        style:  GoogleFonts.manrope(
                          fontWeight: FontWeight.w600,
                            fontSize: 24.0),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),
                Text(
                  'Verify.Data.Hint'.tr(),
                  textAlign: TextAlign.center,
                  style:  GoogleFonts.manrope(
                      fontSize: 14.0, color: neutralColor700),
                ),

                const SizedBox(height: 24),
                _ProgressSegments(
                  total: 3,
                  index: current.index, // 0..2
                ),

                const SizedBox(height: 24),
                Text(
                  _sectionTitle(current),
                  style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w600,
                      fontSize: 16.0)
                  ),
                const SizedBox(height: 24),

                // CONTENT
                Flexible(
                  child: SingleChildScrollView(
                    child: switch (current) {
                      _Step.account => _AccountFields(
                        fullName: fullName,
                        email: email,
                        phone: phone,
                        nameShakeKey: _shakeNameKey,
                        emailShakeKey: _shakeEmailKey,
                        phoneShakeKey: _shakePhoneKey,
                      ),
                      _Step.billing => _AddressFields(
                        postal: billPostal,
                        cityValue: billCity,
                        onCityChanged: (v) => setState(() => billCity = v),
                        street: billStreet,
                        postalShakeKey: _shakeBillPostalKey,
                        cityShakeKey: _shakeBillCityKey,
                        streetShakeKey: _shakeBillStreetKey,
                      ),
                      _Step.registration => _AddressFields(
                        postal: regPostal,
                        cityValue: regCity,
                        onCityChanged: (v) => setState(() => regCity = v),
                        street: regStreet,
                        postalShakeKey: _shakeRegPostalKey,
                        cityShakeKey: _shakeRegCityKey,
                        streetShakeKey: _shakeRegStreetKey,
                      ),
                    },
                  ),
                ),

                const SizedBox(height: 32),
                // Footer buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: current == _Step.account ? null : _back,
                        icon: const Icon(Icons.arrow_back, size: 18),
                        label: Text('Go.Back'.tr()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: _next,
                        child: Text(
                          current == _Step.registration
                              ? 'Continue'.tr() // final (you can rename to "Finish")
                              : 'Continue'.tr(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _sectionTitle(_Step s) => switch (s) {
    _Step.account => 'Profile.Account.Details'.tr(),
    _Step.billing => 'Profile.Account.Billing.Address'.tr(),
    _Step.registration => 'Profile.Account.Registration.Address'.tr(),
  };
}

/// -------- PROGRESS (3 green segments + gray rest) ---------------------------

class _ProgressSegments extends StatelessWidget {
  const _ProgressSegments({required this.total, required this.index});
  final int total; // e.g. 3
  final int index; // 0..(total-1)

  @override
  Widget build(BuildContext context) {
    final activeColor = secondary900;
    final inactive = verticalDivider;

    return Row(
      children: List.generate(total, (i) {
        final isActive = i <= index;
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(
              left: i == 0 ? 0 : 8,
              right: i == total - 1 ? 0 : 0,
            ),
            decoration: BoxDecoration(
              color: isActive ? activeColor : inactive,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}

/// -------- STEP WIDGETS ------------------------------------------------------

class _AccountFields extends StatelessWidget {
  const _AccountFields({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.nameShakeKey,
    required this.emailShakeKey,
    required this.phoneShakeKey,
  });

  final TextEditingController fullName;
  final TextEditingController email;
  final TextEditingController phone;
  final GlobalKey<ShakeWidgetState> nameShakeKey;
  final GlobalKey<ShakeWidgetState> emailShakeKey;
  final GlobalKey<ShakeWidgetState> phoneShakeKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _LabeledField(
          label: 'Profile.Account.Full.Name'.tr(),
          child: ShakeWidget(
            key: nameShakeKey,
            child: _Input(fullName),
          ),
        ),
        const SizedBox(height: 12),
        _LabeledField(
          label: 'Profile.Account.Email'.tr(),
          child: ShakeWidget(
            key: emailShakeKey,
            child: _Input(email, keyboardType: TextInputType.emailAddress),
          ),
        ),
        const SizedBox(height: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profile.Account.Phone.Number'.tr(),
                style: GoogleFonts.manrope(fontSize: 14.0, fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            ShakeWidget(
              key: phoneShakeKey,
              child: IntlPhoneField(
                initialCountryCode: 'DE',
                showDropdownIcon: false,
                flagsButtonPadding: const EdgeInsets.only(left: 16.0, bottom: 2.0),
                pickerDialogStyle:  PickerDialogStyle(width: 405),
                dropdownTextStyle: GoogleFonts.manrope(fontSize: 16.0, height: 0.1, fontWeight: FontWeight.w500),
                dropdownDecoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(32), bottomLeft: Radius.circular(32)),
                ),
                controller: phone,
                keyboardType: TextInputType.phone,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AddressFields extends StatelessWidget {
  const _AddressFields({
    required this.postal,
    required this.cityValue,
    required this.onCityChanged,
    required this.street,
    required this.postalShakeKey,
    required this.cityShakeKey,
    required this.streetShakeKey,
  });

  final TextEditingController postal;
  final String cityValue;
  final ValueChanged<String> onCityChanged;
  final TextEditingController street;
  final GlobalKey<ShakeWidgetState> postalShakeKey;
  final GlobalKey<ShakeWidgetState> cityShakeKey;
  final GlobalKey<ShakeWidgetState> streetShakeKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _LabeledField(
          label: 'Profile.Account.Current.Postal.Code'.tr(),
          child: ShakeWidget(
            key: postalShakeKey,
            child: _Input(postal),
          ),
        ),
        const SizedBox(height: 12),
        _LabeledField(
          label: 'Profile.Account.Current.City'.tr(),
          child: ShakeWidget(
            key: cityShakeKey,
            child: DropdownButtonFormField<String>(
              value: cityValue,
              items: const [
                DropdownMenuItem(value: 'Berlin', child: Text('Berlin')),
                DropdownMenuItem(value: 'Munich', child: Text('Munich')),
                DropdownMenuItem(value: 'Hamburg', child: Text('Hamburg')),
              ],
              onChanged: (v) => onCityChanged(v ?? cityValue),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _LabeledField(
          label: 'Profile.Account.Current.Street'.tr(),
          child: ShakeWidget(
            key: streetShakeKey,
            child: _Input(street),
          ),
        ),
      ],
    );
  }
}


class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style:  GoogleFonts.manrope(
        fontSize: 14.0, fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}

class _Input extends StatelessWidget {
  const _Input(this.controller, {this.keyboardType});
  final TextEditingController controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      // validator: (v) => (v == null || v.isEmpty) ? '' : null, // simple required; style error as you like
    );
  }
}
