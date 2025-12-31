class RoleModel {
  final int id;
  final String role;
  final int status;
  final int isDefault;

  RoleModel({
    required this.id,
    required this.role,
    required this.status,
    required this.isDefault,
  });

  factory RoleModel.fromJson(Map<String, dynamic> json) {
    return RoleModel(
      id: _toInt(json['id']),
      role: json['role']?.toString() ?? '',
      status: _toInt(json['status']),
      isDefault: _toInt(json['default']),
    );
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is bool) return value ? 1 : 0;
    return int.tryParse(value.toString()) ?? 0;
  }
}
