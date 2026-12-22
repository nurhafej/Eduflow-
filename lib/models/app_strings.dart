enum AppLanguage { bn, en }

class AppStrings {
  const AppStrings(this.lang);

  final AppLanguage lang;

  bool get isBn => lang == AppLanguage.bn;

  String text({required String bn, required String en}) => isBn ? bn : en;

  String digits(String input) {
    if (!isBn) return input;
    const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    final buffer = StringBuffer();
    for (final codeUnit in input.codeUnits) {
      if (codeUnit >= 48 && codeUnit <= 57) {
        buffer.write(bnDigits[codeUnit - 48]);
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }

  // Header
  String get appName => 'EduFlow';
  String get principalName => text(
        bn: 'আদর্শ বিদ্যাপীঠ (অ্যাডমিন)',
        en: 'Adarsha Vidyapith (Admin)',
      );
  String get schoolMeta => text(
        bn: 'EIIN: ১২৩৪৫৬ • সেশন ২০২৬',
        en: 'EIIN: 123456 • Session 2026',
      );
  String get notificationsTitle => text(bn: 'বিজ্ঞপ্তি', en: 'Notifications');
  String get close => text(bn: 'বন্ধ করুন', en: 'Close');

  // Card 1: Fund balance + Attendance summary
  String get currentFund => text(bn: 'বর্তমান তহবিল', en: 'Current Fund');
  String get currentFundAmount => text(bn: '৳ ৩,৮০,৩০০', en: '৳ 380,300');
  String get todayAttendanceLabel => text(bn: 'উপস্থিতি', en: 'Attendance');
  String get todayAttendanceValue => text(bn: '৯৪.৬%', en: '94.6%');

  String get incomeLabel => text(bn: 'আয়', en: 'Income');
  String get incomeAmount => text(bn: '৳ ৫,৬৩,৮০০', en: '৳ 563,800');
  String get expenseLabel => text(bn: 'ব্যয়', en: 'Expense');
  String get expenseAmount => text(bn: '৳ ১,৮৩,৫০০', en: '৳ 183,500');
  String get dueLabel => text(bn: 'বকেয়া ফি', en: 'Fee Due');
  String get dueAmount => text(bn: '৳ ৫২,৫০০', en: '৳ 52,500');

  // Card 2: Today's attendance / tasks CTA
  String get todayTotalStudents => text(
        bn: 'আজকের মোট উপস্থিতি',
        en: "Today's Attendance",
      );
  String get todayPresentCount => text(
        bn: '১,১৮১ / ১,২৪৮ জন',
        en: '1,181 / 1,248 Students',
      );
  String get takeAttendanceCta => text(bn: 'উপস্থিতি নিন', en: 'Take Roll');

  // Card 3: Quick financial buttons + Recent transactions
  String get addIncomeBtn => text(bn: 'ফি আদায়', en: 'Collect Fee');
  String get addExpenseBtn => text(bn: 'খরচ', en: 'Expense');
  String get walletTooltip => text(bn: 'হিসাব ও রশিদ', en: 'Fees & Receipts');
  String get recentTransactions => text(
        bn: 'সাম্প্রতিক লেনদেন',
        en: 'Recent Transactions',
      );
  String get seeAll => text(bn: 'সব দেখুন', en: 'See all');
  String get incomeTag => text(bn: 'আয়', en: 'Income');
  String get expenseTag => text(bn: 'ব্যয়', en: 'Expense');

  // Section 4: 3 Pastel Highlight Cards
  String get featureStudents => text(bn: 'শিক্ষার্থী ও ক্লাস', en: 'Students');
  String get featureDues => text(bn: 'বকেয়া ও রশিদ', en: 'Fee & Dues');
  String get featureAi => text(bn: 'AI প্রশ্ন ও রিপোর্ট', en: 'AI & Reports');

  // Section 5: Quick icon menu grid
  String get menuTeachers => text(bn: 'শিক্ষক ও স্টাফ', en: 'Teachers');
  String get menuRoutine => text(bn: 'ক্লাস রুটিন', en: 'Routine');
  String get menuExams => text(bn: 'পরীক্ষা ও ফল', en: 'Exams');
  String get menuNotices => text(bn: 'নোটিশ ও অ্যালার্ম', en: 'Notices');
  String get menuAdmission => text(bn: 'নতুন ভর্তি', en: 'Admission');
  String get menuGuardians => text(bn: 'অভিভাবক', en: 'Guardians');
  String get menuLibrary => text(bn: 'লাইব্রেরি', en: 'Library');
  String get menuTransport => text(bn: 'পরিবহন', en: 'Transport');

  // Notices Card
  String get noticeBoardTitle => text(bn: 'জরুরি নোটিশ বোর্ড', en: 'Notice Board');

  // Bottom Navigation
  String get navHome => text(bn: 'হোম', en: 'Home');
  String get navClasses => text(bn: 'শ্রেণি', en: 'Classes');
  String get navAccounts => text(bn: 'হিসাব', en: 'Accounts');
  String get navAccount => text(bn: 'অ্যাকাউন্ট', en: 'Account');
  String get voiceEntry => text(bn: 'ভয়েস এন্ট্রি', en: 'Voice Entry');

  String comingSoonMessage(String moduleName) => text(
        bn: '“$moduleName” পেজটি পরের ধাপে যুক্ত করা হবে। এখন হোমপেজ ডিজাইন তৈরি হয়েছে।',
        en: 'The “$moduleName” page will be added next. This step focuses on the homepage design.',
      );
}
