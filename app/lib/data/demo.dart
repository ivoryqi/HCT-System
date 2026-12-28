import 'package:flutter/material.dart';

/// Demo fixtures so the interface can be built and reviewed before a
/// database exists. Data, not copy: the names and numbers here are the
/// prototype's, and this file disappears when the repositories are
/// wired to the project.

enum WorkerStatus { active, available, waiting }

class DemoWorker {
  const DemoWorker({
    required this.name,
    required this.speciality,
    required this.liveIn,
    required this.status,
  });

  final String name;
  final String speciality;
  final bool liveIn;
  final WorkerStatus status;
}

class DemoClient {
  const DemoClient({
    required this.name,
    required this.area,
    required this.contracts,
    required this.status,
  });

  final String name;
  final String area;
  final int contracts;
  final WorkerStatus status;
}

class DemoActivity {
  const DemoActivity({
    required this.title,
    required this.meta,
    required this.time,
    required this.isNew,
  });

  final String title;
  final String meta;
  final DateTime time;
  final bool isNew;
}

class DemoStat {
  const DemoStat({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;
}

const demoUser = (
  name: 'أحمد عبد الله',
  phone: '01012345678',
  role: 'موظف',
);

const demoWorkers = <DemoWorker>[
  DemoWorker(
    name: 'نادية عبد العظيم محمد',
    speciality: 'رعاية مسنين',
    liveIn: true,
    status: WorkerStatus.active,
  ),
  DemoWorker(
    name: 'سعاد إبراهيم الشرقاوي',
    speciality: 'نظافة',
    liveIn: false,
    status: WorkerStatus.available,
  ),
  DemoWorker(
    name: 'هدى مصطفى عبد الله',
    speciality: 'رعاية أطفال',
    liveIn: true,
    status: WorkerStatus.active,
  ),
  DemoWorker(
    name: 'أمينة السيد فتحي',
    speciality: 'طبخ',
    liveIn: false,
    status: WorkerStatus.active,
  ),
  DemoWorker(
    name: 'شيماء جمال الدين',
    speciality: 'نظافة',
    liveIn: false,
    status: WorkerStatus.active,
  ),
  DemoWorker(
    name: 'رحاب عبد الفتاح منصور',
    speciality: 'رعاية أطفال',
    liveIn: true,
    status: WorkerStatus.active,
  ),
  DemoWorker(
    name: 'فاطمة رمضان السيد',
    speciality: 'نظافة',
    liveIn: false,
    status: WorkerStatus.waiting,
  ),
];

const demoClients = <DemoClient>[
  DemoClient(
    name: 'طارق السيد الجندي',
    area: 'سيدي سالم',
    contracts: 2,
    status: WorkerStatus.active,
  ),
  DemoClient(
    name: 'منى عبد الرحمن',
    area: 'طنطا، أول المحلة',
    contracts: 1,
    status: WorkerStatus.active,
  ),
  DemoClient(
    name: 'إبراهيم فؤاد شلبي',
    area: 'المحلة الكبرى',
    contracts: 1,
    status: WorkerStatus.waiting,
  ),
  DemoClient(
    name: 'سلمى حسين عطية',
    area: 'طنطا، شارع البحر',
    contracts: 3,
    status: WorkerStatus.active,
  ),
  DemoClient(
    name: 'علاء الدين مصطفى',
    area: 'كفر الزيات',
    contracts: 1,
    status: WorkerStatus.available,
  ),
];

final demoStats = <DemoStat>[
  DemoStat(value: '2', label: 'عميل جديد', icon: Icons.person_add_alt_1),
  DemoStat(value: '4', label: 'دفعة سجلتها', icon: Icons.receipt_long),
  DemoStat(value: '1', label: 'تعيين جديد', icon: Icons.assignment_turned_in),
];

final demoActivities = <DemoActivity>[
  DemoActivity(
    title: 'تعديل تاريخ تعيين، عقد #1042',
    meta: 'بسبب مكتوب، 4:42 م',
    time: DateTime(2026, 12, 27, 16, 42),
    isNew: true,
  ),
  DemoActivity(
    title: 'دفعة على عقد #1042',
    meta: 'مسجلة، 3:10 م',
    time: DateTime(2026, 12, 27, 15, 10),
    isNew: false,
  ),
  DemoActivity(
    title: 'عميل جديد، منى عبد الرحمن',
    meta: 'سيدي سالم، 11:05 ص',
    time: DateTime(2026, 12, 27, 11, 5),
    isNew: false,
  ),
];

class DemoAuditEvent {
  const DemoAuditEvent({
    required this.action,
    required this.entityTable,
    required this.entityId,
    required this.actorName,
    required this.reason,
    required this.time,
    this.before,
    this.after,
  });

  final String action;
  final String entityTable;
  final String entityId;
  final String actorName;
  final String? reason;
  final DateTime time;
  final Map<String, String>? before;
  final Map<String, String>? after;
}

final demoAudit = <DemoAuditEvent>[
  DemoAuditEvent(
    action: 'role_change',
    entityTable: 'user_roles',
    entityId: 'شيماء جمال الدين',
    actorName: 'أحمد عبد الله',
    reason: 'ترقية بعد انتهاء فترة الاختبار',
    time: DateTime(2026, 12, 27, 16, 42),
    before: {'role': 'employee'},
    after: {'role': 'admin'},
  ),
  DemoAuditEvent(
    action: 'update',
    entityTable: 'app_settings',
    entityId: 'app_settings',
    actorName: 'أحمد عبد الله',
    reason: 'تعديل حد التبديل بعد مراجعة العقود',
    time: DateTime(2026, 12, 27, 15, 10),
    before: {'swap_limit': '2'},
    after: {'swap_limit': '3'},
  ),
  DemoAuditEvent(
    action: 'insert',
    entityTable: 'profiles',
    entityId: 'منى عبد الرحمن',
    actorName: 'أحمد عبد الله',
    reason: 'إضافة عميل جديد',
    time: DateTime(2026, 12, 27, 11, 5),
  ),
  DemoAuditEvent(
    action: 'archive',
    entityTable: 'contracts',
    entityId: '#1038',
    actorName: 'أحمد عبد الله',
    reason: 'العميل طلب إيقاف العقد',
    time: DateTime(2026, 12, 26, 13, 20),
    before: {'archived_at': '—'},
    after: {'archived_at': '2026-12-26'},
  ),
  DemoAuditEvent(
    action: 'update',
    entityTable: 'assignments',
    entityId: '#1042',
    actorName: 'أحمد عبد الله',
    reason: 'تصحيح تاريخ البداية',
    time: DateTime(2026, 12, 25, 9, 30),
    before: {'start_date': '2026-12-01'},
    after: {'start_date': '2026-12-03'},
  ),
];
