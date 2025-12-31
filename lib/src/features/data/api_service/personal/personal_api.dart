import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../app/network/api_client.dart';
import '../../../../models/personal_model.dart';
import '../../../../models/role_model.dart';

class PersonalApi {
  Future<List<RoleModel>> getRoles() async {
    try {
      final response = await ApiClient.dio.get("roles/apiary-roles");
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is List) {
          return data
              .map((e) => RoleModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }

        if (data is Map && data["data"] is List) {
          return (data["data"] as List)
              .map((e) => RoleModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }

        if (data is Map && data["roles"] is List) {
          return (data["roles"] as List)
              .map((e) => RoleModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print("getRoles error: $e");
      }
      return [];
    }
  }

  Future<bool> addPersonnelDetails({
    required String firstName,
    required int roleId,
    required int status,
    String? address,
    String? latitude,
    String? longitude,
    String? suburb,
    String? state,
    String? postcode,
    String? country,
    String? contactNumber,
  }) async {
    try {
      final formData = FormData.fromMap({
        "first_name": firstName,
        "role_ids": [roleId],
        "status": status,

        if (address?.isNotEmpty == true) "address": address,
        if (latitude?.isNotEmpty == true) "latitude": latitude,
        if (longitude?.isNotEmpty == true) "longitude": longitude,
        if (suburb?.isNotEmpty == true) "suburb": suburb,
        if (state?.isNotEmpty == true) "state": state,
        if (postcode?.isNotEmpty == true) "postcode": postcode,
        if (country?.isNotEmpty == true) "country": country,
        if (contactNumber?.isNotEmpty == true) "contact_number": contactNumber,
      });

      if (kDebugMode) {
        print("FORM DATA: ${formData.fields}");
      }

      final response = await ApiClient.dio.post(
        "personnel-details/add",
        data: formData,
      );

      if (kDebugMode) {
        print("ADD PERSONNEL RESPONSE: ${response.data}");
      }

      return response.statusCode == 200;
    } catch (e) {
      if (kDebugMode) {
        print("addPersonnelDetails error: $e");
      }
      return false;
    }
  }

  Future<List<PersonnelModel>> getPersonnelList() async {
    try {
      final response = await ApiClient.dio.get("personnel-details");

      if (kDebugMode) {
        print("PERSONNEL LIST RESPONSE: ${response.data}");
      }

      if (response.statusCode == 200 && response.data is Map) {
        final data = response.data;

        if (data["data"] is List) {
          return (data["data"] as List)
              .map((e) => PersonnelModel.fromJson(e))
              .toList();
        }
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print("getPersonnelList error: $e");
      }
      return [];
    }
  }
}
