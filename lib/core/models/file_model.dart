class HubspotFileSignedUrlResponse {
  final String url;
  final DateTime expiresAt;
  final String name;
  final String extension;
  final String type;
  final int size;

  HubspotFileSignedUrlResponse({
    required this.url,
    required this.expiresAt,
    required this.name,
    required this.extension,
    required this.type,
    required this.size,
  });

  factory HubspotFileSignedUrlResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return HubspotFileSignedUrlResponse(
      url: json['url'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      name: json['name'] as String,
      extension: json['extension'] as String,
      type: json['type'] as String,
      size: json['size'] as int,
    );
  }
}