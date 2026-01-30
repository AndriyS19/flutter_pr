// heimwatt_api_client.dart

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../models/contact_model.dart';
import '../models/deal_model.dart';
import '../models/file_model.dart';

@singleton
class HeimwattApiClient {
  final Dio dio;

  HeimwattApiClient(this.dio);

  // GET /api/Contact/{id}
  Future<ContactResponse> getContactById(String id) async {
    final response = await dio.get<Map<String, dynamic>>('/api/Contact/$id');

    // final response = await dio.get<Map<String, dynamic>>(
    //   '/api/Contact/435398352097',
    // );

    return ContactResponse.fromJson(response.data!);
  }

  Future<HubspotFileSignedUrlResponse> getFileSignedUrl(String fileId) async {
    final response = await dio.get<Map<String, dynamic>>(
      'https://europe-west3-heimwatt-app-ffe6c.cloudfunctions.net/'
      'hubspotProxy/files/v3/files/$fileId/signed-url',
    );

    return HubspotFileSignedUrlResponse.fromJson(response.data!);
  }

  // GET /api/deal/{id}
  Future<DealResponse> getDealById(String id, {List<String>? properties, bool? showLabels}) async {
    final properties = [
      'objekt_adresszeile',
      'objekt_postleitzahl',
      'objekt_stadt',
      'object_address_country',
      'billing_address_street',
      'billing_address_zip',
      'billing_address_city',
      'billing_address_country',
      'implementation_timeframe',
      'energy_consumption',
      'consumption_unit',
      'heizungstyp_der_bestehenden_anlage',
      'beheizte_wohnflache',
      'alter_des_gebaudes',
      'beheizung_der_raeume',
      'anzahl_der_personen',
      'geplanter_heizungstyp',
      'speicher__wp___',
      'planned_inverter',
      'planned_battery',
      "unterschriebenes_angebot",
      "doc_partnerschaftsbonus",
      "beratungsprotokoll",
    ];

    final response = await dio.get<Map<String, dynamic>>(
      '/api/deal/$id',
      queryParameters: {'show_labels': 'true', 'properties': properties.join(',')},
    );

    return DealResponse.fromJson(response.data!);
  }

  // POST /api/deal/search
  Future<List<DealResponse>> searchDeals() async {
    final queryParameters = <String, dynamic>{'show_labels': 'true', 'limit': 50};

    final response = await dio.post<List<dynamic>>(
      '/api/deal/search',
      queryParameters: queryParameters,
      data: {
        "sorts": [
          {"propertyName": "createdate", "direction": "DESCENDING"},
        ],
        "properties": [
          "dealname",
          "dealstage",
          "telli_status",
          "produkt__geklont_",
          "createdate",
          "closedate",

          "objekt_adresszeile",
          "objekt_postleitzahl",
          "objekt_stadt",
          "object_address_country",
          "object_address_lat",
          "object_address_lng",

          "billing_address_street",
          "billing_address_zip",
          "billing_address_city",
          "billing_address_country",

          "implementation_timeframe",
          "energy_consumption",
          "consumption_unit",
          "heizungstyp_der_bestehenden_anlage",
          "beheizte_wohnflache",
          "alter_des_gebaudes",
          "beheizung_der_raeume",
          "anzahl_der_personen",

          "geplanter_heizungstyp",
          "speicher__wp___",
          "planned_inverter",
          "planned_battery",

          "unterschriebenes_angebot",
          "doc_partnerschaftsbonus",
          "beratungsprotokoll",
        ],
        "filterGroups": [
          {
            "filters": [
              {
                // "propertyName": "dealstage",
                // "operator": "EQ",
                // "value": "157247217"
                "propertyName": "associations.contact",
                "operator": "EQ",
                "value": "435398352097", //contact-id
              },
            ],
          },
        ],
        "limit": 50,
      },
    );

    final data = response.data ?? [];
    return data.map((e) => DealResponse.fromJson(e as Map<String, dynamic>)).toList();
  }
}
