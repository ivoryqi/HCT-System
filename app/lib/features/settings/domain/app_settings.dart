class AppSettings {
  const AppSettings({
    required this.swapLimit,
    required this.warrantyAlertDays,
    required this.documentAlertDays,
    required this.updatedAt,
  });

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
        swapLimit: (json['swap_limit'] as num).toInt(),
        warrantyAlertDays:
            (json['warranty_alert_days'] as num).toInt(),
        documentAlertDays:
            (json['document_alert_days'] as num).toInt(),
        updatedAt: DateTime.parse(json['updated_at'] as String).toLocal(),
      );

  final int swapLimit;
  final int warrantyAlertDays;
  final int documentAlertDays;
  final DateTime updatedAt;
}
