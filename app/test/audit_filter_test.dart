import 'package:flutter_test/flutter_test.dart';
import 'package:hct/core/result.dart';
import 'package:hct/features/audit/domain/audit_event.dart';
import 'package:hct/features/users/domain/app_user.dart';

void main() {
  test('the filter and the page travel in one set of parameters', () {
    final params = const AuditFilter(
      actorId: '00000000-0000-0000-0000-00000000000a',
      action: 'role_change',
      entityTable: 'user_roles',
    ).toParams(limit: 25, offset: 50);

    expect(params['p_actor'], '00000000-0000-0000-0000-00000000000a');
    expect(params['p_action'], 'role_change');
    expect(params['p_entity_table'], 'user_roles');
    expect(params['p_limit'], 25);
    expect(params['p_offset'], 50);
    expect(params['p_from'], isNull);
  });

  test('a date window is sent as UTC so the database compares one thing', () {
    final from = DateTime.utc(2026, 12, 1, 9);
    final params = AuditFilter(from: from).toParams(limit: 10, offset: 0);
    expect(params['p_from'], '2026-12-01T09:00:00.000Z');
  });

  test('an unknown role string is null, not a guess', () {
    expect(AppRole.parse('admin'), AppRole.admin);
    expect(AppRole.parse('owner'), isNull);
    expect(AppRole.parse(null), isNull);
  });

  test('a page keeps the server count beside the rows', () {
    const page = Paged<int>(rows: [1, 2, 3], total: 97);
    expect(page.rows.length, 3);
    expect(page.total, 97);
  });
}
