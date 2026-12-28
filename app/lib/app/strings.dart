/// Every word the user reads. No widget holds a literal.
abstract final class S {
  static const appTitle = 'هوم كير طنطا';

  static const signIn = 'تسجيل الدخول';
  static const signOut = 'تسجيل الخروج';
  static const email = 'البريد الإلكتروني';
  static const password = 'كلمة المرور';
  static const save = 'حفظ التعديل';
  static const retry = 'إعادة المحاولة';

  static const notAllowed = 'ليس لديك صلاحية لهذا الإجراء.';
  static const notFound = 'لم يتم العثور على السجل.';
  static const noConnection =
      'تعذر الاتصال. تحقق من الشبكة وجرّب مرة أخرى.';
  static const unknown =
      'لم يتم التنفيذ، والسبب غير معروف. جرّب مرة أخرى.';
  static const reasonRequired = 'اكتب سبب التغيير أولاً.';
  static const badCredentials = 'البريد أو كلمة المرور غير صحيحة.';

  static const noResults = 'لا نتائج بهذه الفلاتر. جرّب فلتراً أوسع.';
  static const auditEmpty = 'لا توجد تغييرات مسجلة بعد.';

  static const roleAdmin = 'مدير';
  static const roleEmployee = 'موظف';
  static const noRole = 'بلا صلاحية';
  static const suspended = 'موقوف';
  static const signedIn = 'تم تسجيل الدخول';
  static const signedOut = 'تم تسجيل الخروج';

  static const accounts = 'الحسابات';
  static const appearance = 'الوضع';
  static const unitAccount = 'حساب';
  static const unitChange = 'تغيير مسجل';
  static const settingsTitle = 'الإعدادات';
  static const auditTitle = 'سجل التغييرات';

  /// A count is always the number the query returned, never a
  /// length computed in the app.
  static String count(String n, String unit) => '$n $unit';

  static String settingsLine(int swap, int warranty, int documents) =>
      'حد التبديل $swap · تنبيه الضمان $warranty يوم · '
      'تنبيه المستندات $documents يوم';
}
