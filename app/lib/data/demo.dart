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

/// What kind of thing happened. The stat tiles count these, so a tile can
/// never show a number the fixture list does not contain.
enum DemoActivityKind { client, payment, swap, assignment }

class DemoActivity {
  const DemoActivity({
    required this.title,
    required this.meta,
    required this.time,
    required this.isNew,
    required this.kind,
  });

  final String title;
  final String meta;
  final DateTime time;
  final bool isNew;
  final DemoActivityKind kind;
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

final demoActivities = <DemoActivity>[
  DemoActivity(
    title: 'تعديل تاريخ تعيين، عقد #1042',
    meta: 'بسبب مكتوب، 4:42 م',
    time: DateTime(2026, 12, 27, 16, 42),
    isNew: true,
    kind: DemoActivityKind.assignment,
  ),
  DemoActivity(
    title: 'دفعة على عقد #1042',
    meta: 'مسجلة، 3:10 م',
    time: DateTime(2026, 12, 27, 15, 10),
    isNew: false,
    kind: DemoActivityKind.payment,
  ),
  DemoActivity(
    title: 'عميل جديد، منى عبد الرحمن',
    meta: 'سيدي سالم، 11:05 ص',
    time: DateTime(2026, 12, 27, 11, 5),
    isNew: false,
    kind: DemoActivityKind.client,
  ),
  DemoActivity(
    title: 'تبديل: شيماء جمال الدين',
    meta: 'عقد #1021، امبارح 11:37 ص',
    time: DateTime(2026, 12, 26, 11, 37),
    isNew: false,
    kind: DemoActivityKind.swap,
  ),
  DemoActivity(
    title: 'دفعة على عقد #1038',
    meta: 'مسجلة، 26 ديسمبر',
    time: DateTime(2026, 12, 26, 9, 20),
    isNew: false,
    kind: DemoActivityKind.payment,
  ),
  DemoActivity(
    title: 'عميل جديد: سارة محمد الشلبي',
    meta: 'متعاقد في الانتظار، 24 ديسمبر',
    time: DateTime(2026, 12, 24, 17, 5),
    isNew: false,
    kind: DemoActivityKind.client,
  ),
  DemoActivity(
    title: 'دفعة على عقد #1042',
    meta: 'مسجلة، 22 ديسمبر',
    time: DateTime(2026, 12, 22, 14, 40),
    isNew: false,
    kind: DemoActivityKind.payment,
  ),
  DemoActivity(
    title: 'تبديل: رحاب عبد الفتاح منصور',
    meta: 'عقد #1031، 18 ديسمبر',
    time: DateTime(2026, 12, 18, 10, 15),
    isNew: false,
    kind: DemoActivityKind.swap,
  ),
  DemoActivity(
    title: 'عميل جديد: عادل رشاد النجار',
    meta: 'متعاقد في الانتظار، 12 ديسمبر',
    time: DateTime(2026, 12, 12, 13, 0),
    isNew: false,
    kind: DemoActivityKind.client,
  ),
  DemoActivity(
    title: 'دفعة على عقد #1021',
    meta: 'مسجلة، 5 ديسمبر',
    time: DateTime(2026, 12, 5, 12, 30),
    isNew: false,
    kind: DemoActivityKind.payment,
  ),
  // November, so the month filter on the stat tiles has something to exclude
  DemoActivity(
    title: 'دفعة على عقد #1019',
    meta: 'مسجلة، 28 نوفمبر',
    time: DateTime(2026, 11, 28, 15, 45),
    isNew: false,
    kind: DemoActivityKind.payment,
  ),
];

/// The tiles for one month, counted from the activity list. Nothing here is
/// a literal: if the fixtures change, the tiles move with them.
List<DemoStat> demoStatsFor(DateTime month) {
  int count(DemoActivityKind kind) => demoActivities
      .where((a) => a.kind == kind)
      .where((a) => a.time.year == month.year && a.time.month == month.month)
      .length;

  return [
    DemoStat(
      value: '${count(DemoActivityKind.client)}',
      label: 'عملاء جداد',
      icon: Icons.person_add_alt_1,
    ),
    DemoStat(
      value: '${count(DemoActivityKind.payment)}',
      label: 'دفعات مسجلة',
      icon: Icons.receipt_long,
    ),
    DemoStat(
      value: '${count(DemoActivityKind.swap)}',
      label: 'تبديلات',
      icon: Icons.swap_horiz,
    ),
  ];
}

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

/// How urgent an alert is. Expired and over-limit items come first on
/// every screen that lists them, so the order never depends on the data.
enum AlertSeverity { expired, overdue, soon, upcoming, resolved }

class DemoAlert {
  const DemoAlert({
    required this.title,
    required this.meta,
    required this.badge,
    required this.severity,
    required this.icon,
  });

  final String title;
  final String meta;
  final String badge;
  final AlertSeverity severity;
  final IconData icon;
}

/// Alerts that were dealt with, shown on the resolved tab.
final demoResolvedAlerts = <DemoAlert>[
  const DemoAlert(
    title: 'ضمان عقد اتجدد',
    meta: 'عقد #1031، اتظبط 27 ديسمبر',
    badge: 'اتظبط',
    severity: AlertSeverity.resolved,
    icon: Icons.verified_outlined,
  ),
];

/// The order every screen uses: expired first, then over the limit, then
/// the ones with a date close by, then informational, then resolved. The
/// order is derived, so it cannot drift with the order of the fixtures.
List<DemoAlert> alertsByUrgency(List<DemoAlert> alerts) =>
    [...alerts]..sort((a, b) => a.severity.index.compareTo(b.severity.index));

/// Sorted the way the audit screen sorts: expired, then over the limit,
/// then the ones with a date close by, then the informational ones.
final demoAlerts = <DemoAlert>[
  const DemoAlert(
    title: 'عاملة مستندها انتهى',
    meta: 'سعاد إبراهيم الشرقاوي، انتهى 18 ديسمبر',
    badge: 'منتهي',
    severity: AlertSeverity.expired,
    icon: Icons.badge_outlined,
  ),
  const DemoAlert(
    title: 'عقد عدّى حد التبديلات',
    meta: 'عقد #1021، طارق السيد الجندي، 4 من حد 3',
    badge: 'تجاوز',
    severity: AlertSeverity.overdue,
    icon: Icons.warning_amber_rounded,
  ),
  const DemoAlert(
    title: 'فيش جنائي قرب ينتهي',
    meta: 'عبير حسن قنديل، ينتهي 11 يناير',
    badge: '15 يوم',
    severity: AlertSeverity.soon,
    icon: Icons.badge_outlined,
  ),
  const DemoAlert(
    title: 'ضمان عقد قرب ينتهي',
    meta: 'عقد #1038، سمير عبد الحميد',
    badge: '9 أيام',
    severity: AlertSeverity.soon,
    icon: Icons.description_outlined,
  ),
  const DemoAlert(
    title: 'عميل هيتحول لـ«حالي»',
    meta: 'سارة محمد الشلبي، يبدأ 1 يناير',
    badge: 'قريب',
    severity: AlertSeverity.upcoming,
    icon: Icons.event_available_outlined,
  ),
];
