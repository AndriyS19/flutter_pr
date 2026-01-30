import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// Response item from Nominatim search (subset we use).
class NominatimResult {
  const NominatimResult({
    required this.displayName,
    this.address,
  });

  factory NominatimResult.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>?;
    return NominatimResult(
      displayName: json['display_name'] as String? ?? '',
      address: address != null ? Map<String, dynamic>.from(address) : null,
    );
  }

  final String displayName;
  final Map<String, dynamic>? address;

  /// Prefer city/town/village from address, otherwise first part of display_name.
  String get cityName {
    if (address != null) {
      final city = address!['city'] as String?;
      if (city != null && city.isNotEmpty) return city;
      final town = address!['town'] as String?;
      if (town != null && town.isNotEmpty) return town;
      final village = address!['village'] as String?;
      if (village != null && village.isNotEmpty) return village;
      final municipality = address!['municipality'] as String?;
      if (municipality != null && municipality.isNotEmpty) return municipality;
    }
    // Fallback: first part of "Berlin, Germany" or "Lüneburg, ..."
    final parts = displayName.split(',');
    return parts.isNotEmpty ? parts.first.trim() : displayName;
  }

  /// City name with country when available (e.g. "Berlin, Germany") for worldwide search.
  String get cityNameWithCountry {
    final country = address?['country'] as String?;
    if (country != null && country.isNotEmpty) {
      return '$cityName, $country';
    }
    return cityName;
  }
}

/// Service that searches for cities by name using the Nominatim (OpenStreetMap) API.
/// Results include cities worldwide. Respects Nominatim usage policy.
@singleton
class CitySearchService {
  CitySearchService() : _dio = _createDio();

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://nominatim.openstreetmap.org',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'User-Agent': 'HeimwattFlutter/1.0 (contact@heim-watt.de)',
        },
      ),
    );
    return dio;
  }

  final Dio _dio;

  /// Searches for places by name worldwide; returns a list of city/settlement names
  /// (with country when useful, e.g. "Berlin, Germany"). Empty query returns empty list.
  /// Deduplicates by display string.
  Future<List<String>> searchCities(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    try {
      final response = await _dio.get<List<dynamic>>(
        '/search',
        queryParameters: <String, dynamic>{
          'q': trimmed,
          'format': 'json',
          'addressdetails': 1,
          'limit': 15,
          'featuretype': 'settlement',
        },
      );

      final list = response.data;
      if (list == null || list.isEmpty) return [];

      final seen = <String>{};
      final names = <String>[];
      for (final item in list) {
        final result = NominatimResult.fromJson(item as Map<String, dynamic>);
        final name = result.cityNameWithCountry;
        if (name.isNotEmpty && seen.add(name)) {
          names.add(name);
        }
      }
      return names;
    } on DioException {
      return [];
    }
  }
}
