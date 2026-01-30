import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heimwatt_flutter/ui/bloc/contact_bloc.dart';
import 'package:heimwatt_flutter/ui/dashboard/desktop/dashboard_desktop_page.dart';

import '../bloc/deals_bloc.dart';
import 'mobile/dashboard_mobile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width < 1024
        ? DashboardMobilePage()
        : DashboardDesktopPage();
  }





  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
      context.read<ContactBloc>().add(
        LoadCurrentContactEvent(
          properties: const [
            'firstname',
            'lastname',
            'email',
            'salutation',
          ],
          showLabels: true,
        ),
      );

      context.read<DealsBloc>().add(LoadDealsEvent());
  }


  // Future<void> _checkVerification() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final verified = prefs.getBool("verified_user") ?? false;
  //
  //   if (!verified) {
  //     Future.microtask(() async {
  //       final result = await showVerifyDataDialog(context);
  //
  //       // if user finishes verification
  //       if (result != null) {
  //         await prefs.setBool("verified_user", true);
  //       }
  //     });
  //   }
  // }
}
