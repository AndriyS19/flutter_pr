import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/contact_bloc.dart';
import '../bloc/deal_bloc.dart';
import 'deal_desktop_page.dart';
import 'deal_mobile_page.dart';

class DealPage extends StatefulWidget {
  final String dealId;
  const DealPage({super.key, required this.dealId});

  @override
  State<DealPage> createState() => _DealPageState();
}

class _DealPageState extends State<DealPage> {

  @override
  Widget build(BuildContext context) {
    return MediaQuery.of(context).size.width < 1024 ? DealMobilePage() : DealDesktopPage();
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ContactBloc>().add(
        LoadCurrentContactEvent(
          // optional override
          properties: [
            'firstname',
            'lastname',
            'email',
            'salutation',
          ],
          showLabels: true,
        ),
      );
    });
    Future.microtask(() {
      context.read<DealBloc>().add(
        LoadDealEvent(
          dealId: widget.dealId
        ),
      );
    });
  }
}
