/// Every word the user reads. No widget holds a literal.
abstract final class S {
  static const appTitle = 'هوم كير طنطا';

  // tabs
  static const tabHome = 'الرئيسية';
  static const tabWorkers = 'العمال';
  static const tabClients = 'العملاء';
  static const tabMore = 'المزيد';
  static const navDashboard = 'لوحة المتابعة';
  static const navContracts = 'العقود';
  static const navReports = 'التقارير';
  static const navAudit = 'سجل العمليات';
  static const navSettings = 'الإعدادات';
  static const brandSubtitle = 'إدارة العمال والعملاء';
  static const soon = 'قريباً';
  static const home = 'الرئيسية';
  static const noAccess = 'مش مسموح';
  static const recordName = 'الاسم';
  static const recordSpeciality = 'التخصص';
  static const recordArea = 'المنطقة';
  static const recordContracts = 'العقود';
  static const recordStatus = 'الحالة';
  static const recordLiveIn = 'الإقامة';
  static const recordType = 'النوع';
  static const recordWhen = 'الوقت';
  static const recordClose = 'إغلاق';
  static const recordReadOnly = 'قراءة فقط، من البيانات التجريبية';
  static const kindPayment = 'دفعة';
  static const kindClient = 'عميل جديد';
  static const kindSwap = 'تبديل';
  static const kindAssignment = 'تعديل تعيين';

  // home
  static const goodMorning = 'صباح الخير';

  /// The date and the greeting on one line, with the Arabic comma.
  static String greetingLine(String date, String greeting) =>
      '$date، $greeting';
  static const goodEvening = 'مساء الخير';
  static String homeHeadline(String name, int count) =>
      '$name، عندك $count حاجات محتاجة مراجعة';
  static const newEntry = 'إدخال جديد';
  static const newEntrySub = 'عميل، عاملة، تعيين، تبديل أو دفعة';
  static const reviewRecords = 'مراجعة السجلات';
  static const reviewRecordsSub = 'تعديل تواريخ التعيين بسبب مكتوب';
  static const statNewClients = 'عملاء جداد';
  static const statPayments = 'دفعات مسجلة';
  static const statAssignments = 'تعيين جديد';
  static const statSwaps = 'تبديلات';
  static const sectionRecent = 'آخر اللي عملته';
  static const badgeNew = 'جديد';
  static String seeOthers(int n) => 'شوف الـ$n كمان';
  static const alertsTitle = 'التنبيهات';
  static const alertsNeedsAction = 'محتاجة إجراء';
  static const alertsResolved = 'اتظبطت';
  static const alertsNoneOpen = 'مفيش تنبيهات مفتوحة.';
  static const alertsNoneResolved = 'مفيش تنبيهات اتظبطت لسه.';
  static const alertDismiss = 'إخفاء';
  static const alertDismissed = 'اتشال من القائمة، مش متسجل في أي مكان';
  static const alertLocalNote = 'الإخفاء محلي على الجهاز، مش بيتسجل';
  static String statPeriod(String month) => '$month · الشهر ده';
  static const liveIn = 'مقيمة';
  static const notLiveIn = 'غير مقيمة';
  static String contractsCount(int n) => '$n عقد';
  static const all = 'الكل';
  static const notifications = 'الإشعارات';

  // workers and clients
  static const searchHint = 'بحث بالاسم أو الموبايل';
  static const statusActive = 'شغالة';
  static const statusAvailable = 'متاحة';
  static const statusWaiting = 'في انتظار';
  static const workersEmpty = 'مفيش عمال بهذا البحث. جرّب اسم تاني.';
  static const clientsEmpty = 'مفيش عملاء بهذا البحث. جرّب اسم تاني.';

  // more
  static const appearance = 'المظهر';
  static const signOut = 'تسجيل الخروج';
  static const themeLight = 'فاتح';
  static const themeDark = 'غامق';
  static const themeSystem = 'حسب النظام';

  // roles
  static const roleAdmin = 'مدير';
  static const roleEmployee = 'موظف';
  static const noRole = 'بلا صلاحية';

  // auth and errors
  static const signIn = 'تسجيل الدخول';
  static const signInTitle = 'دخول';
  static const signInNote = 'دخول تجريبي على الجهاز، مفيش سيرفر متصل';
  static const signInWelcome = 'هوم كير طنطا';
  static const emailInvalid = 'اكتب بريد إلكتروني صحيح.';
  static const passwordShort = 'كلمة المرور 8 حروف على الأقل.';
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

  // empty states
  static const noResults = 'لا نتائج بهذه الفلاتر. جرّب فلتراً أوسع.';
  static const auditEmpty = 'لا توجد تغييرات مسجلة بعد.';
  static const actionAll = 'الكل';
  static const actionRole = 'تغيير صلاحية';
  static const actionUpdate = 'تعديل';
  static const actionInsert = 'إضافة';
  static const actionArchive = 'أرشفة';
  static const before = 'قبل';
  static const after = 'بعد';
  static const reason = 'السبب';
  static const actor = 'بواسطة';
  static const noReason = 'بدون سبب مكتوب';
  static const filterHint = 'تصفية بالسجل';

  // entry hub
  static const entryTitle = 'إدخال جديد';
  static const entryClient = 'عميل جديد';
  static const entryClientSub = 'بيانات العميل والعنوان';
  static const entryWorker = 'عاملة جديدة';
  static const entryWorkerSub = 'بيانات العاملة والتخصص';
  static const entryAssign = 'تعيين';
  static const entryAssignSub = 'ربط عاملة بعقد';
  static const entrySwap = 'تبديل';
  static const entrySwapSub = 'إغلاق تعيين وفتح آخر';
  static const entryPayment = 'دفعة';
  static const entryPaymentSub = 'تسجيل مبلغ على عقد';
  static const comingSoon = 'قريباً';

  // payment form
  static const paymentTitle = 'تسجيل دفعة';
  static const contractNumber = 'رقم العقد';
  static const amount = 'المبلغ';
  static const method = 'طريقة الدفع';
  static const methodCash = 'نقدي';
  static const methodWallet = 'محفظة';
  static const methodBank = 'تحويل';
  static const paymentDate = 'التاريخ';
  static const note = 'ملاحظة';
  static const noteOptional = 'ملاحظة، اختياري';
  static const savePayment = 'حفظ الدفعة';
  // nothing is written until the database phase, and the screens say so
  static const savedLocal = 'اتضاف محلياً، مش متسجل في قاعدة البيانات';
  static const paymentSaved = 'اتسجلت محلياً، مش متسجل في قاعدة البيانات';
  static const required = 'هذا الحقل مطلوب.';
  static const amountInvalid = 'اكتب مبلغاً أكبر من صفر.';
  static const fieldName = 'الاسم';
  static const fieldPhone = 'الموبايل';
  static const fieldNationalId = 'الرقم القومي';
  static const fieldArea = 'المنطقة';
  static const fieldProfession = 'التخصص';
  static const fieldWorkersNeeded = 'عدد العمال المطلوب';
  static const fieldStartDate = 'تاريخ البداية';
  static const fieldResidency = 'الإقامة عند العميل';
  static const saveClient = 'حفظ العميل';
  static const saveWorker = 'حفظ العاملة';
  static const fieldClient = 'العميل';
  static const fieldWorker = 'العاملة';
  static const fieldReplacement = 'العاملة البديلة';
  static const fieldReason = 'سبب التبديل';
  static const saveAssign = 'حفظ التعيين';
  static const saveSwap = 'حفظ التبديل';
  static const assignTitle = 'تعيين عاملة';
  static const swapTitle = 'تبديل عاملة';
  static const pickOne = 'اختر';
  static const noWaitingClients = 'مفيش عملاء في الانتظار.';
  static const noAvailableWorkers = 'مفيش عمال متاحين.';
  static const swapNeedsReason = 'سبب التبديل مطلوب ومكتوب.';
  static const assignDone = 'التعيين جاهز، مش متسجل في قاعدة البيانات';
  static const swapDone = 'التبديل جاهز، مش متسجل في قاعدة البيانات';
  static const phoneInvalid = 'رقم الموبايل 11 رقم ويبدأ بـ 01.';
  static const nationalIdInvalid = 'الرقم القومي 14 رقم.';
  static const nameTooShort = 'الاسم قصير جداً.';
  static const hintClientName = 'سارة محمد الشلبي';
  static const hintWorkerName = 'أمينة السيد فتحي';
  static const hintPhone = '01000000000';
  static const hintArea = 'سيدي سالم';
  static const hintProfession = 'طبخ';
  static const hintNationalId = '14 رقم';
  static const amountTooLarge = 'المبلغ كبير بشكل غير معتاد. راجعه.';
  static const currencyShort = 'ج.م';
  static const unitAccount = 'حساب';
  static const unitChange = 'تغيير مسجل';

  static const signedIn = 'تم تسجيل الدخول';
  static const signedOut = 'تم تسجيل الخروج';
  static const accounts = 'الحسابات';
  static const settingsTitle = 'الإعدادات';
  static const auditTitle = 'سجل التغييرات';

  /// A count is always the number the query returned, never a length
  /// computed in the app.
  static String count(String n, String unit) => '$n $unit';

  static String settingsLine(int swap, int warranty, int documents) =>
      'حد التبديل $swap · تنبيه الضمان $warranty يوم · '
      'تنبيه المستندات $documents يوم';
}
