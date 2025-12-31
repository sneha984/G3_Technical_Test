import 'package:g3_technical/src/models/role_model.dart';

class PersonnelModel {
  final int id;
  final String firstName;
  final String? lastName;
  final String address;
  final String? suburb;
  final String? state;
  final String? country;
  final String contactNumber;
  final int status;
  final List<RoleModel> roles;

  PersonnelModel({
    required this.id,
    required this.firstName,
    this.lastName,
    required this.address,
    this.suburb,
    this.state,
    this.country,
    required this.contactNumber,
    required this.status,
    required this.roles,
  });

  factory PersonnelModel.fromJson(Map<String, dynamic> json) {
    return PersonnelModel(
      id: int.parse(json['id'].toString()),
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString(),
      address: json['address']?.toString() ?? '',
      suburb: json['suburb']?.toString(),
      state: json['state']?.toString(),
      country: json['country']?.toString(),
      contactNumber: json['contact_number']?.toString() ?? '',
      status: int.parse(json['status'].toString()),
      roles:
          (json['role_details'] as List? ?? [])
              .map((e) => RoleModel.fromJson(e))
              .toList(),
    );
  }
}
