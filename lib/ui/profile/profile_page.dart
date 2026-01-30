import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heimwatt_flutter/ui/bloc/contact_bloc.dart';
import 'package:heimwatt_flutter/ui/profile/profile_desktop_page.dart';
import 'package:heimwatt_flutter/ui/profile/profile_mobile_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    final contactBloc = context.read<ContactBloc>();
    Future.microtask(() {
      contactBloc.add(LoadCurrentContactEvent(showLabels: true));
    });
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width < 1024
        ? const ProfileMobilePage()
        : const ProfileDesktopPage();
  }
}
