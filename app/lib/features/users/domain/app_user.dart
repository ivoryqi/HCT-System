import '../../../app/strings.dart';

enum AppRole {
  admin,
  employee;

  static AppRole? parse(String? value) => switch (value) {
        'admin' => AppRole.admin,
        'employee' => AppRole.employee,
        _ => null,
      };

  String get label => switch (this) {
        AppRole.admin => S.roleAdmin,
        AppRole.employee => S.roleEmployee,
      };
}

class AppUser {
  const AppUser({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.role,
    required this.isActive,
    required this.lastSignInAt,
    required this.createdAt,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        id: json['id'] as String,
        fullName: json['full_name'] as String,
        phone: json['phone'] as String?,
        role: AppRole.parse(json['role'] as String?),
        isActive: json['is_active'] as bool? ?? false,
        lastSignInAt: json['last_sign_in_at'] == null
            ? null
            : DateTime.parse(json['last_sign_in_at'] as String).toLocal(),
        createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
      );

  final String id;
  final String fullName;
  final String? phone;
  final AppRole? role;
  final bool isActive;
  final DateTime? lastSignInAt;
  final DateTime createdAt;
}
