// import 'package:heim_watt/core/models/product_model.dart';
// import 'package:heim_watt/core/models/user_model.dart';
//
// import 'deal_model.dart';
//
// final deal = DealModel.fromRawJson(jsonDealString);
// final List<DealModel> listDeal = dealListFromJson(jsonDealsListString);
// final user = UserModel.fromRawJson(jsonUserString);
// final List<ProductModel> products = productListFromJson(rawProducts);
//
// const rawProducts = '''
//   [
//     {
//       "id": "229069721818",
//       "properties": {
//         "accessory_type": "floor_stand",
//         "category": "accessory",
//         "compatible_products": "229069721805;229114409158;230670432497",
//         "createdate": "2025-09-22T12:23:19.017Z",
//         "depth": null,
//         "description": "Set zur Bodenmontage",
//         "height": null,
//         "hs_images": "https://26873248.fs1.hubspotusercontent-eu1.net/hubfs/26873248/iq5sockel.jpg",
//         "hs_lastmodifieddate": "2025-10-15T07:26:51.485Z",
//         "hs_object_id": "229069721818",
//         "hs_price_eur": "440",
//         "installation_type": "floor_mount",
//         "is_active": "true",
//         "manufacturer": "enphase",
//         "name": "Enphase Standsockel für IQ Battery 5P",
//         "price": "440",
//         "warranty_years": "15",
//         "weight": null,
//         "accessory_type_label": "Bodenständer / Standsockel",
//         "category_label": "Zubehör",
//         "installation_type_label": "Bodenaufstellung",
//         "is_active_label": "Ja",
//         "manufacturer_label": "Enphase"
//       },
//       "createdAt": "2025-09-22T12:23:19.017Z",
//       "updatedAt": "2025-10-15T07:26:51.485Z",
//       "archived": false
//     }
//   ]
//   ''';
//
// const jsonUserString = '''
//   {
//     "id": "435398352097",
//     "properties": {
//       "createdate": "2025-09-10T07:39:47.623Z",
//       "email": "ruben.sylvester@heim-watt.de",
//       "firstname": "RUben",
//       "hs_object_id": "435398352097",
//       "lastmodifieddate": "2025-10-21T15:00:55.348Z",
//       "lastname": "Test",
//       "salutation": "Herr",
//       "salutation_label": "Herr"
//     },
//     "createdAt": "2025-09-10T07:39:47.623Z",
//     "updatedAt": "2025-10-21T15:00:55.348Z",
//     "archived": false
//   }
//   ''';
//
// const jsonDealString = '''
//   {
//     "id": "274770218196",
//     "properties": {
//       "amount": null,
//       "closedate": "2025-09-10T07:33:17.965Z",
//       "createdate": "2025-07-29T19:52:15.387Z",
//       "dealname": "TEST_WP_Sylvester_Ruben",
//       "dealstage": "157247217",
//       "hs_lastmodifieddate": "2025-10-21T15:01:51.049Z",
//       "hs_object_id": "274770218196",
//       "pipeline": "65742066",
//       "produkt__geklont_": "Wärmepumpe",
//       "telli_status": "lost_after_telli_call",
//       "deal_stage_label": "Neuer Lead",
//       "produkt__geklont__label": "Wärmepumpe",
//       "telli_status_label": "Nach telli Anruf verloren"
//     },
//     "createdAt": "2025-07-29T19:52:15.387Z",
//     "updatedAt": "2025-10-21T15:01:51.049Z",
//     "archived": false
//   }
//   ''';
//
// const jsonDealsListString = '''
// [
//
//     {
//
//         "id": "9120549612",
//
//         "properties": {
//
//             "amount": "24713",
//
//             "closedate": "2023-10-26T05:30:58.884Z",
//
//             "createdate": "2023-09-26T05:32:06.653Z",
//
//             "dealname": "PV_Ahmad_Ataul",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:03:12.137Z",
//
//             "hs_object_id": "9120549612",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2023-09-26T05:32:06.653Z",
//
//         "updatedAt": "2025-10-23T11:03:12.137Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "20634686948",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2024-09-26T14:55:29.359Z",
//
//             "createdate": "2024-09-30T06:45:50.933Z",
//
//             "dealname": "PV_Sievers_Hermann ",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:42:25.338Z",
//
//             "hs_object_id": "20634686948",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "smartY",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "smartY"
//
//         },
//
//         "createdAt": "2024-09-30T06:45:50.933Z",
//
//         "updatedAt": "2025-10-21T02:42:25.338Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "63398758620",
//
//         "properties": {
//
//             "amount": "1111.22",
//
//             "closedate": "2025-01-05T15:47:51.773Z",
//
//             "createdate": "2024-12-06T15:48:44.250Z",
//
//             "dealname": "HK_Weitzing_Holger",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-15T09:34:27.717Z",
//
//             "hs_object_id": "63398758620",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Heizkörper",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Heizkörper"
//
//         },
//
//         "createdAt": "2024-12-06T15:48:44.250Z",
//
//         "updatedAt": "2025-10-15T09:34:27.717Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "99531693285",
//
//         "properties": {
//
//             "amount": "4095.31",
//
//             "closedate": "2025-02-09T10:43:04.058Z",
//
//             "createdate": "2025-01-10T10:43:46.725Z",
//
//             "dealname": "PV_Erweiterung_Heidbrook_Hermann",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T07:02:28.795Z",
//
//             "hs_object_id": "99531693285",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-01-10T10:43:46.725Z",
//
//         "updatedAt": "2025-10-23T07:02:28.795Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "103713984750",
//
//         "properties": {
//
//             "amount": "1996.9",
//
//             "closedate": "2025-02-15T10:36:53.403Z",
//
//             "createdate": "2025-01-16T10:37:58.717Z",
//
//             "dealname": "HK_Gilcher _Arno",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:44:02.934Z",
//
//             "hs_object_id": "103713984750",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Heizkörper",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Heizkörper"
//
//         },
//
//         "createdAt": "2025-01-16T10:37:58.717Z",
//
//         "updatedAt": "2025-10-21T02:44:02.934Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "103818585318",
//
//         "properties": {
//
//             "amount": "4450.8",
//
//             "closedate": "2025-12-08T08:53:52.351Z",
//
//             "createdate": "2025-01-16T09:54:57.243Z",
//
//             "dealname": "LA_Frank_Ulrich",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:51:25.570Z",
//
//             "hs_object_id": "103818585318",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-01-16T09:54:57.243Z",
//
//         "updatedAt": "2025-10-21T02:51:25.570Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "198176200927",
//
//         "properties": {
//
//             "amount": "36401.9",
//
//             "closedate": "2025-06-04T09:35:21.350Z",
//
//             "createdate": "2025-05-05T09:35:22.099Z",
//
//             "dealname": "WP_Heinemann_Helmut",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-17T08:25:07.051Z",
//
//             "hs_object_id": "198176200927",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-05-05T09:35:22.099Z",
//
//         "updatedAt": "2025-10-17T08:25:07.051Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "204057162976",
//
//         "properties": {
//
//             "amount": "28289.9",
//
//             "closedate": "2025-06-11T10:05:09.296Z",
//
//             "createdate": "2025-05-12T10:05:28.503Z",
//
//             "dealname": "WP_Stern_Thorsten",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T03:06:36.881Z",
//
//             "hs_object_id": "204057162976",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-05-12T10:05:28.503Z",
//
//         "updatedAt": "2025-10-21T03:06:36.881Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "222435520760",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-05-28T07:16:24.043Z",
//
//             "dealname": "WP_vonChristian_Test",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:58:33.091Z",
//
//             "hs_object_id": "222435520760",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-05-28T07:16:24.043Z",
//
//         "updatedAt": "2025-10-21T02:58:33.091Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "239880860858",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-06-17T04:06:47.655Z",
//
//             "dealname": "WP_Riechers_Kurt",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-17T08:25:07.703Z",
//
//             "hs_object_id": "239880860858",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-06-17T04:06:47.655Z",
//
//         "updatedAt": "2025-10-17T08:25:07.703Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "252463807723",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2024-05-14T14:14:52.720Z",
//
//             "createdate": "2025-07-02T07:03:13.687Z",
//
//             "dealname": "WP_Köhler_Sigrid",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T03:08:29.544Z",
//
//             "hs_object_id": "252463807723",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-07-02T07:03:13.687Z",
//
//         "updatedAt": "2025-10-21T03:08:29.544Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "252942206153",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-12-19T11:10:53.882Z",
//
//             "createdate": "2025-07-02T17:13:00.407Z",
//
//             "dealname": "WP_Abendroth_Rene",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T03:00:06.776Z",
//
//             "hs_object_id": "252942206153",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-07-02T17:13:00.407Z",
//
//         "updatedAt": "2025-10-21T03:00:06.776Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "263490929897",
//
//         "properties": {
//
//             "amount": "803.4",
//
//             "closedate": "2025-08-16T14:53:43.972Z",
//
//             "createdate": "2025-07-17T14:54:38.709Z",
//
//             "dealname": "HK_Mrula_Ronald",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T05:20:25.606Z",
//
//             "hs_object_id": "263490929897",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Heizkörper",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Heizkörper"
//
//         },
//
//         "createdAt": "2025-07-17T14:54:38.709Z",
//
//         "updatedAt": "2025-10-22T05:20:25.606Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "272527362287",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-10-30T09:38:00.647Z",
//
//             "createdate": "2025-07-27T06:52:00.271Z",
//
//             "dealname": "WP_Sczepan_Johannes",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:50:50.609Z",
//
//             "hs_object_id": "272527362287",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-07-27T06:52:00.271Z",
//
//         "updatedAt": "2025-10-21T02:50:50.609Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "279411753169",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-02-02T13:42:27.786Z",
//
//             "createdate": "2025-08-05T04:00:32.297Z",
//
//             "dealname": "WP_Münch_Birgit",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T07:45:07.784Z",
//
//             "hs_object_id": "279411753169",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-08-05T04:00:32.297Z",
//
//         "updatedAt": "2025-10-23T07:45:07.784Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "279464890565",
//
//         "properties": {
//
//             "amount": "4773",
//
//             "closedate": "2025-09-04T09:33:04.769Z",
//
//             "createdate": "2025-08-05T09:35:11.718Z",
//
//             "dealname": "HK_Andres_Stefan",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T03:06:02.393Z",
//
//             "hs_object_id": "279464890565",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Heizkörper",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Heizkörper"
//
//         },
//
//         "createdAt": "2025-08-05T09:35:11.718Z",
//
//         "updatedAt": "2025-10-21T03:06:02.393Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "288682959083",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-28T11:00:10.816Z",
//
//             "createdate": "2025-08-19T07:48:57.513Z",
//
//             "dealname": "WP_Riemann_Randolf",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T03:03:56.148Z",
//
//             "hs_object_id": "288682959083",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-08-19T07:48:57.513Z",
//
//         "updatedAt": "2025-10-21T03:03:56.148Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "294857884885",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-08-25T04:15:28.416Z",
//
//             "dealname": "WP_Fischer_Uwe",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:55:58.606Z",
//
//             "hs_object_id": "294857884885",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-08-25T04:15:28.416Z",
//
//         "updatedAt": "2025-10-21T02:55:58.606Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "300851146958",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-01T21:22:57.700Z",
//
//             "dealname": "WP_Schmerse_Stefan",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:24:35.464Z",
//
//             "hs_object_id": "300851146958",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage;Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt"
//
//         },
//
//         "createdAt": "2025-09-01T21:22:57.700Z",
//
//         "updatedAt": "2025-10-23T09:24:35.464Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "301373841643",
//
//         "properties": {
//
//             "amount": "32256",
//
//             "closedate": null,
//
//             "createdate": "2025-09-02T12:06:17.056Z",
//
//             "dealname": "WP_Höhndorf_Jürgen",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T06:45:10.527Z",
//
//             "hs_object_id": "301373841643",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "forwarded_to_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "An telli weiterleiten"
//
//         },
//
//         "createdAt": "2025-09-02T12:06:17.056Z",
//
//         "updatedAt": "2025-10-22T06:45:10.527Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "301990819037",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-27T09:24:57.093Z",
//
//             "createdate": "2025-09-03T08:44:53.967Z",
//
//             "dealname": "PV_Schmerse_Stefan ",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:25:59.471Z",
//
//             "hs_object_id": "301990819037",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-09-03T08:44:53.967Z",
//
//         "updatedAt": "2025-10-23T09:25:59.471Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "302438950078",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-04T00:47:51.838Z",
//
//             "dealname": "PV_Schmidt_René",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T10:52:01.501Z",
//
//             "hs_object_id": "302438950078",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-09-04T00:47:51.838Z",
//
//         "updatedAt": "2025-10-23T10:52:01.501Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "303496476869",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-05T16:58:12.784Z",
//
//             "dealname": "WP_Stellmacher_Dietmar",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:11:13.317Z",
//
//             "hs_object_id": "303496476869",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-09-05T16:58:12.784Z",
//
//         "updatedAt": "2025-10-23T11:11:13.317Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "309212865760",
//
//         "properties": {
//
//             "amount": "36081",
//
//             "closedate": "2025-10-18T12:49:47.781Z",
//
//             "createdate": "2025-09-18T12:50:18.242Z",
//
//             "dealname": "WP_Nießen, Arndt",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T03:03:34.058Z",
//
//             "hs_object_id": "309212865760",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-09-18T12:50:18.242Z",
//
//         "updatedAt": "2025-10-21T03:03:34.058Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "312824608986",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-10-14T10:42:07.841Z",
//
//             "createdate": "2025-09-22T04:02:55.997Z",
//
//             "dealname": "WP_Stolze_Benjamin",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T08:13:29.388Z",
//
//             "hs_object_id": "312824608986",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-09-22T04:02:55.997Z",
//
//         "updatedAt": "2025-10-23T08:13:29.388Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "313524821198",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-22T20:13:36.838Z",
//
//             "dealname": "WP_Raese_Horst",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:30:31.702Z",
//
//             "hs_object_id": "313524821198",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-09-22T20:13:36.838Z",
//
//         "updatedAt": "2025-10-23T11:30:31.702Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "313892411590",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-12-22T08:12:11.689Z",
//
//             "createdate": "2025-09-23T13:55:14.151Z",
//
//             "dealname": "WP_Grosspeter_Rolf",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T15:06:29.751Z",
//
//             "hs_object_id": "313892411590",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-09-23T13:55:14.151Z",
//
//         "updatedAt": "2025-10-22T15:06:29.751Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "314866627784",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-10-24T13:36:19.087Z",
//
//             "createdate": "2025-09-24T13:37:32.151Z",
//
//             "dealname": "PV_Kufner_Sebastian",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T08:41:44.806Z",
//
//             "hs_object_id": "314866627784",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage;Wallbox;smartY;smartY Meter (=iMSys);dyn. Stromtarif",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt"
//
//         },
//
//         "createdAt": "2025-09-24T13:37:32.151Z",
//
//         "updatedAt": "2025-10-23T08:41:44.806Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "314876636407",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-10-27T14:01:16.741Z",
//
//             "createdate": "2025-09-27T13:03:14.618Z",
//
//             "dealname": "WP_Mende_Volker",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T20:42:13.720Z",
//
//             "hs_object_id": "314876636407",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-09-27T13:03:14.618Z",
//
//         "updatedAt": "2025-10-22T20:42:13.720Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "315311044836",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-01-05T08:58:27.461Z",
//
//             "createdate": "2025-09-24T15:50:45.173Z",
//
//             "dealname": "WP_T.-Rademacher_Manfred",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:45:44.849Z",
//
//             "hs_object_id": "315311044836",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-09-24T15:50:45.173Z",
//
//         "updatedAt": "2025-10-23T09:45:44.849Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "315378032876",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-24T21:49:31.696Z",
//
//             "dealname": "WP_Grieger_Raphael",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T03:06:44.515Z",
//
//             "hs_object_id": "315378032876",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-09-24T21:49:31.696Z",
//
//         "updatedAt": "2025-10-21T03:06:44.515Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "316620626111",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-25T18:27:57.742Z",
//
//             "dealname": "WP_Brunner_Ulf",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:51:24.763Z",
//
//             "hs_object_id": "316620626111",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-09-25T18:27:57.742Z",
//
//         "updatedAt": "2025-10-21T02:51:24.763Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "319164224717",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-29T04:18:01.751Z",
//
//             "dealname": "WP_Metzner_Dirk",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:09:01.666Z",
//
//             "hs_object_id": "319164224717",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-09-29T04:18:01.751Z",
//
//         "updatedAt": "2025-10-23T11:09:01.666Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "320345987295",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-09-30T08:34:48.876Z",
//
//             "dealname": "WP_Schacht_Hans-Joachim",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T08:25:34.877Z",
//
//             "hs_object_id": "320345987295",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-09-30T08:34:48.876Z",
//
//         "updatedAt": "2025-10-23T08:25:34.877Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "320500551902",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-10-30T10:44:26.869Z",
//
//             "createdate": "2025-09-30T09:44:27.675Z",
//
//             "dealname": "PV_Dethof_Helmut",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T07:47:37.727Z",
//
//             "hs_object_id": "320500551902",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage;Wärmepumpe",
//
//             "telli_status": "incomplete_data",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "telli_status_label": "Unvollständige Daten"
//
//         },
//
//         "createdAt": "2025-09-30T09:44:27.675Z",
//
//         "updatedAt": "2025-10-22T07:47:37.727Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "320917486833",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-01T04:13:38.558Z",
//
//             "dealname": "WP_Kramer_Michael",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T15:06:00.959Z",
//
//             "hs_object_id": "320917486833",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "forwarded_to_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "An telli weiterleiten"
//
//         },
//
//         "createdAt": "2025-10-01T04:13:38.558Z",
//
//         "updatedAt": "2025-10-22T15:06:00.959Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "321055712450",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-01T07:08:55.624Z",
//
//             "createdate": "2025-10-02T06:10:03.451Z",
//
//             "dealname": "WP_Steckelberg_Familie",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T04:31:04.402Z",
//
//             "hs_object_id": "321055712450",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-02T06:10:03.451Z",
//
//         "updatedAt": "2025-10-21T04:31:04.402Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "321305290972",
//
//         "properties": {
//
//             "amount": "41858.36",
//
//             "closedate": "2025-10-31T21:05:06.183Z",
//
//             "createdate": "2025-10-01T20:05:43.258Z",
//
//             "dealname": "WP_Holzmüller_Benjamin",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T22:29:56.776Z",
//
//             "hs_object_id": "321305290972",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-01T20:05:43.258Z",
//
//         "updatedAt": "2025-10-21T22:29:56.776Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "323413937384",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-04T18:56:08.674Z",
//
//             "dealname": "WP_Renner_Franz-Peter",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T06:06:46.735Z",
//
//             "hs_object_id": "323413937384",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-04T18:56:08.674Z",
//
//         "updatedAt": "2025-10-23T06:06:46.735Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "325592920275",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-28T16:29:23.893Z",
//
//             "createdate": "2025-10-06T04:05:48.014Z",
//
//             "dealname": "PV_Scholz_Sebastian",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:53:24.628Z",
//
//             "hs_object_id": "325592920275",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": "forwarded_to_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage",
//
//             "telli_status_label": "An telli weiterleiten"
//
//         },
//
//         "createdAt": "2025-10-06T04:05:48.014Z",
//
//         "updatedAt": "2025-10-21T02:53:24.628Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "326268361944",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-06T04:13:48.133Z",
//
//             "dealname": "WP_Schwarz_Viktor",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:04:19.709Z",
//
//             "hs_object_id": "326268361944",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-06T04:13:48.133Z",
//
//         "updatedAt": "2025-10-23T11:04:19.709Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "326842463434",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-01-06T08:16:55.221Z",
//
//             "createdate": "2025-10-06T11:24:28.169Z",
//
//             "dealname": "WP_Lomott_Frank",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:33:02.667Z",
//
//             "hs_object_id": "326842463434",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-06T11:24:28.169Z",
//
//         "updatedAt": "2025-10-23T09:33:02.667Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "327639164139",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-06T15:42:37.198Z",
//
//             "createdate": "2025-10-07T14:43:48.340Z",
//
//             "dealname": "WP_Fercho_Harry",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T06:08:23.061Z",
//
//             "hs_object_id": "327639164139",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-07T14:43:48.340Z",
//
//         "updatedAt": "2025-10-21T06:08:23.061Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "327940531391",
//
//         "properties": {
//
//             "amount": "30874.69",
//
//             "closedate": null,
//
//             "createdate": "2025-10-08T13:31:12.656Z",
//
//             "dealname": "WP_Schlopsna_Paul",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T15:05:59.743Z",
//
//             "hs_object_id": "327940531391",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-08T13:31:12.656Z",
//
//         "updatedAt": "2025-10-22T15:05:59.743Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "328198368470",
//
//         "properties": {
//
//             "amount": "1105",
//
//             "closedate": "2025-11-07T14:52:57.056Z",
//
//             "createdate": "2025-10-08T13:54:18.537Z",
//
//             "dealname": "HK_Möhlmann_Bert",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:06:13.121Z",
//
//             "hs_object_id": "328198368470",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Heizkörper",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Heizkörper"
//
//         },
//
//         "createdAt": "2025-10-08T13:54:18.537Z",
//
//         "updatedAt": "2025-10-23T09:06:13.121Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "328418095290",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-10-18T13:05:52.164Z",
//
//             "createdate": "2025-10-08T19:59:54.603Z",
//
//             "dealname": "PV_von Toll_Catharina",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T06:14:25.916Z",
//
//             "hs_object_id": "328418095290",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-08T19:59:54.603Z",
//
//         "updatedAt": "2025-10-22T06:14:25.916Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "329135115469",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-09T17:33:37.989Z",
//
//             "dealname": "WP_Eschmann_Steffi und Ronald",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T06:13:53.579Z",
//
//             "hs_object_id": "329135115469",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-09T17:33:37.989Z",
//
//         "updatedAt": "2025-10-23T06:13:53.579Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "330063493324",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-01-12T16:29:11.466Z",
//
//             "createdate": "2025-10-10T09:40:09.072Z",
//
//             "dealname": "PV_Greve_Jörn",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T10:42:56.910Z",
//
//             "hs_object_id": "330063493324",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-10T09:40:09.072Z",
//
//         "updatedAt": "2025-10-23T10:42:56.910Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "331426929852",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-13T04:13:12.119Z",
//
//             "dealname": "WP_Schindler_Johanna",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T10:34:20.385Z",
//
//             "hs_object_id": "331426929852",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-13T04:13:12.119Z",
//
//         "updatedAt": "2025-10-23T10:34:20.385Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "331487709402",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-13T07:39:31.390Z",
//
//             "dealname": "WP_Heimann_Martin ",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T02:57:00.307Z",
//
//             "hs_object_id": "331487709402",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-13T07:39:31.390Z",
//
//         "updatedAt": "2025-10-21T02:57:00.307Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "331497003212",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-13T07:41:37.856Z",
//
//             "dealname": "WP_Schmidt_Marcel",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T13:04:23.170Z",
//
//             "hs_object_id": "331497003212",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-13T07:41:37.856Z",
//
//         "updatedAt": "2025-10-22T13:04:23.170Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "332472611015",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-13T19:40:55.172Z",
//
//             "dealname": "WP_Harlos_Max",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T13:15:56.191Z",
//
//             "hs_object_id": "332472611015",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-13T19:40:55.172Z",
//
//         "updatedAt": "2025-10-22T13:15:56.191Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "333148603610",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-14T13:18:47.973Z",
//
//             "dealname": "WP_Olesch_Peter",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T05:32:50.972Z",
//
//             "hs_object_id": "333148603610",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-14T13:18:47.973Z",
//
//         "updatedAt": "2025-10-23T05:32:50.972Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "333179289827",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-13T12:01:28.869Z",
//
//             "createdate": "2025-10-14T11:01:49.108Z",
//
//             "dealname": "WP_Sonuvar_Ufuk",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T06:36:59.602Z",
//
//             "hs_object_id": "333179289827",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-14T11:01:49.108Z",
//
//         "updatedAt": "2025-10-23T06:36:59.602Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "333624107224",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-01-05T16:07:37.337Z",
//
//             "createdate": "2025-10-14T18:35:24.013Z",
//
//             "dealname": "WP_Breckenfelder_Tom",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T08:04:15.363Z",
//
//             "hs_object_id": "333624107224",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "forwarded_to_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "An telli weiterleiten"
//
//         },
//
//         "createdAt": "2025-10-14T18:35:24.013Z",
//
//         "updatedAt": "2025-10-23T08:04:15.363Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "333656221945",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-01-13T08:19:41.959Z",
//
//             "createdate": "2025-10-14T16:03:07.007Z",
//
//             "dealname": "PV_Wilhelmi_Bernd",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:32:20.816Z",
//
//             "hs_object_id": "333656221945",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-14T16:03:07.007Z",
//
//         "updatedAt": "2025-10-23T09:32:20.816Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "333759830250",
//
//         "properties": {
//
//             "amount": "16491",
//
//             "closedate": null,
//
//             "createdate": "2025-10-14T19:54:22.658Z",
//
//             "dealname": "PV_Grubbe_Jens",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:39:30.453Z",
//
//             "hs_object_id": "333759830250",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-14T19:54:22.658Z",
//
//         "updatedAt": "2025-10-23T11:39:30.453Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "334333903078",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-28T14:02:55.342Z",
//
//             "createdate": "2025-10-15T07:26:58.379Z",
//
//             "dealname": "PV_Prahl_Stephanie",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T05:25:03.722Z",
//
//             "hs_object_id": "334333903078",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-15T07:26:58.379Z",
//
//         "updatedAt": "2025-10-23T05:25:03.722Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "334377018599",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-15T06:59:45.998Z",
//
//             "dealname": "WP_Kluwe_Andreas",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T08:43:51.806Z",
//
//             "hs_object_id": "334377018599",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-15T06:59:45.998Z",
//
//         "updatedAt": "2025-10-23T08:43:51.806Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "335361363169",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-16T15:20:28.089Z",
//
//             "dealname": "PV_Müller-Wickop_Dr.Claudia ",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-21T07:06:18.579Z",
//
//             "hs_object_id": "335361363169",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-16T15:20:28.089Z",
//
//         "updatedAt": "2025-10-21T07:06:18.579Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "335778524407",
//
//         "properties": {
//
//             "amount": "4399",
//
//             "closedate": "2025-11-16T09:29:32.478Z",
//
//             "createdate": "2025-10-17T08:30:29.719Z",
//
//             "dealname": "HK_Stamp_Tanja",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-22T07:11:56.576Z",
//
//             "hs_object_id": "335778524407",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Heizkörper",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Heizkörper"
//
//         },
//
//         "createdAt": "2025-10-17T08:30:29.719Z",
//
//         "updatedAt": "2025-10-22T07:11:56.576Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "335805171912",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-17T06:30:36.456Z",
//
//             "dealname": "PV_Emmerich_Jürgen",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T10:40:19.483Z",
//
//             "hs_object_id": "335805171912",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-17T06:30:36.456Z",
//
//         "updatedAt": "2025-10-23T10:40:19.483Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "335894461629",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-17T08:51:49.177Z",
//
//             "dealname": "WP_Hashemi_Reza",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T07:38:45.123Z",
//
//             "hs_object_id": "335894461629",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-17T08:51:49.177Z",
//
//         "updatedAt": "2025-10-23T07:38:45.123Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "337552371907",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-01-06T13:04:22.838Z",
//
//             "createdate": "2025-10-20T04:03:20.105Z",
//
//             "dealname": "WP_Zobel_Christian",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T07:55:29.915Z",
//
//             "hs_object_id": "337552371907",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-20T04:03:20.105Z",
//
//         "updatedAt": "2025-10-23T07:55:29.915Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "337731020007",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-20T04:23:00.802Z",
//
//             "dealname": "WP_Jüttner_Gerd",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T04:14:09.972Z",
//
//             "hs_object_id": "337731020007",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-20T04:23:00.802Z",
//
//         "updatedAt": "2025-10-23T04:14:09.972Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "337762286820",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-20T04:18:10.674Z",
//
//             "dealname": "WP_Bethge_Olaf",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:10:28.094Z",
//
//             "hs_object_id": "337762286820",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe;smartY;smartY Meter (=iMSys)",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-20T04:18:10.674Z",
//
//         "updatedAt": "2025-10-23T11:10:28.094Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "337914586322",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-20T07:02:27.775Z",
//
//             "dealname": "PV_Wolf_Stefan",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:20:26.509Z",
//
//             "hs_object_id": "337914586322",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": "qualified_by_telli",
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage",
//
//             "telli_status_label": "Von telli erfolgreich vorqualifiziert"
//
//         },
//
//         "createdAt": "2025-10-20T07:02:27.775Z",
//
//         "updatedAt": "2025-10-23T11:20:26.509Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "338902912206",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2026-01-06T07:56:08.736Z",
//
//             "createdate": "2025-10-22T06:49:50.090Z",
//
//             "dealname": "WP_Ehrhorn_Holger",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T10:04:04.265Z",
//
//             "hs_object_id": "338902912206",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-22T06:49:50.090Z",
//
//         "updatedAt": "2025-10-23T10:04:04.265Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "339225681124",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-14T08:39:51.117Z",
//
//             "createdate": "2025-10-22T06:44:20.781Z",
//
//             "dealname": "WP_Hartmann_Volker ",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:51:07.022Z",
//
//             "hs_object_id": "339225681124",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "smartY;Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt"
//
//         },
//
//         "createdAt": "2025-10-22T06:44:20.781Z",
//
//         "updatedAt": "2025-10-23T09:51:07.022Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "339665027305",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-21T05:41:37.613Z",
//
//             "createdate": "2025-10-22T04:42:55.722Z",
//
//             "dealname": "WP_Hollack_Martin",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T10:03:52.679Z",
//
//             "hs_object_id": "339665027305",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-22T04:42:55.722Z",
//
//         "updatedAt": "2025-10-23T10:03:52.679Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "339674466511",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-11-21T07:00:30.980Z",
//
//             "createdate": "2025-10-22T06:02:30.951Z",
//
//             "dealname": "WP_Rugullis_Dieter",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:02:43.366Z",
//
//             "hs_object_id": "339674466511",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-22T06:02:30.951Z",
//
//         "updatedAt": "2025-10-23T09:02:43.366Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "339707591892",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-22T07:08:57.807Z",
//
//             "dealname": "PV_Meyer_Gunnar ",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T10:42:14.018Z",
//
//             "hs_object_id": "339707591892",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-22T07:08:57.807Z",
//
//         "updatedAt": "2025-10-23T10:42:14.018Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "339994724568",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": "2025-12-30T08:37:25.172Z",
//
//             "createdate": "2025-10-23T07:36:57.621Z",
//
//             "dealname": "PV_privat_Rehder_Jürgen",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T09:27:25.162Z",
//
//             "hs_object_id": "339994724568",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Photovoltaikanlage",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Photovoltaikanlage"
//
//         },
//
//         "createdAt": "2025-10-23T07:36:57.621Z",
//
//         "updatedAt": "2025-10-23T09:27:25.162Z",
//
//         "archived": false
//
//     },
//
//     {
//
//         "id": "341299883200",
//
//         "properties": {
//
//             "amount": null,
//
//             "closedate": null,
//
//             "createdate": "2025-10-23T10:53:26.625Z",
//
//             "dealname": "WP_Wolf_Stefan",
//
//             "dealstage": "157247219",
//
//             "hs_lastmodifieddate": "2025-10-23T11:10:53.614Z",
//
//             "hs_object_id": "341299883200",
//
//             "pipeline": "65742066",
//
//             "produkt__geklont_": "Wärmepumpe",
//
//             "telli_status": null,
//
//             "deal_stage_label": "Angebot angefragt",
//
//             "produkt__geklont__label": "Wärmepumpe"
//
//         },
//
//         "createdAt": "2025-10-23T10:53:26.625Z",
//
//         "updatedAt": "2025-10-23T11:10:53.614Z",
//
//         "archived": false
//
//     }
//
// ]
// ''';
