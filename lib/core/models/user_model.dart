import 'dart:convert';

class UserModel {
  final String id;
  final String createdAt;
  final String updatedAt;
  final bool archived;
  final UserProperties properties;

  UserModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.archived,
    required this.properties,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      archived: json['archived'] ?? false,
      properties: UserProperties.fromJson(json['properties'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'archived': archived,
      'properties': properties.toJson(),
    };
  }

  static UserModel fromRawJson(String str) =>
      UserModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
}

class UserProperties {
  final String createdate;
  final String email;
  final String firstname;
  final String hsObjectId;
  final String lastmodifieddate;
  final String lastname;
  final String salutation;
  final String salutationLabel;

  UserProperties({
    required this.createdate,
    required this.email,
    required this.firstname,
    required this.hsObjectId,
    required this.lastmodifieddate,
    required this.lastname,
    required this.salutation,
    required this.salutationLabel,
  });

  factory UserProperties.fromJson(Map<String, dynamic> json) {
    return UserProperties(
      createdate: json['createdate'] ?? '',
      email: json['email'] ?? '',
      firstname: json['firstname'] ?? '',
      hsObjectId: json['hs_object_id'] ?? '',
      lastmodifieddate: json['lastmodifieddate'] ?? '',
      lastname: json['lastname'] ?? '',
      salutation: json['salutation'] ?? '',
      salutationLabel: json['salutation_label'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'createdate': createdate,
      'email': email,
      'firstname': firstname,
      'hs_object_id': hsObjectId,
      'lastmodifieddate': lastmodifieddate,
      'lastname': lastname,
      'salutation': salutation,
      'salutation_label': salutationLabel,
    };
  }
}
