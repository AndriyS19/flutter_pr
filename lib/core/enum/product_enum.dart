
import 'package:easy_localization/easy_localization.dart';

enum ProductEnum {
  heatPump,
  photovoltaicSystem,
  wallbox,
  stromTarif,
  smartY,
  smartYMeter,
  balkonkraftwerk,
}


extension ProductEnumAsset on ProductEnum {
  /// Returns asset path like: `assets/icons/heatPump.png`
  String get assetPath => 'assets/images/$name.png';

  /// Optional: user-friendly label (if you need it for UI)
  String get label {
    switch (this) {
      case ProductEnum.heatPump:
        return 'Heatpump'.tr();
      case ProductEnum.photovoltaicSystem:
        return 'Photovoltaic.System'.tr();
      case ProductEnum.wallbox:
        return 'Wallbox'.tr();
      case ProductEnum.stromTarif:
        return 'StromTarif'.tr();
      case ProductEnum.smartY:
        return 'SmartY'.tr();
      case ProductEnum.smartYMeter:
        return 'SmartYMeter'.tr();
      case ProductEnum.balkonkraftwerk:
        return 'Balkonkraftwerk'.tr();
    }
  }

  static ProductEnum fromHubspotLabel(String? label) {
    if (label == null) return ProductEnum.photovoltaicSystem;

    switch (label.trim()) {
      case 'Wärmepumpe':
        return ProductEnum.heatPump;

      case 'Photovoltaikanlage':
        return ProductEnum.photovoltaicSystem;

      case 'Wallbox':
        return ProductEnum.wallbox;

      case 'dyn. Stromtarif':
        return ProductEnum.stromTarif;

      case 'smartY':
        return ProductEnum.smartY;

      case 'smartY Meter':
        return ProductEnum.smartYMeter;

      case 'Balkonkraftwerk':
        return ProductEnum.balkonkraftwerk;

      default:
        return ProductEnum.photovoltaicSystem; // unknown / future product
    }
  }
}