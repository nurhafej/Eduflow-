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

  String get appName => 'EduFlow';
  String get schoolName => text(bn: 'আদর্শ বিদ্যাপীঠ', en: 'Adarsha Vidyapith');
  String get schoolSubtitle => text(
        bn: 'স্কুল ম্যানেজমেন্ট সিস্টেম',
        en: 'School Management System',
      );
  String get sessionBadge => text(bn: 'সেশন ২০২৬', en: 'Session 2026');
  String get searchHint => text(
        bn: 'শিক্ষার্থী, শিক্ষক বা নোটিশ খুঁজুন...',
        en: 'Search students, teachers or notices...',
      );

  // Greeting / Hero
  String get heroGreeting => text(
        bn: 'শুভ সকাল, প্রধান শিক্ষক',
        en: 'Good Morning, Principal',
      );
  String get heroDate => text(
        bn: 'মঙ্গলবার, ২২ ডিসেম্বর ২০২৬',
        en: 'Tuesday, 22 December 2026',
      );
  String get heroSummary => text(
        bn: 'আজকের উপস্থিতি ৯৪.৬% এবং ৩টি নতুন নোটিশ প্রকাশের অপেক্ষায় রয়েছে।',
        en: 'Today’s attendance is 94.6% with 3 notices ready for review.',
      );
  String get newAdmission => text(bn: 'নতুন ভর্তি', en: 'New Admission');
  String get takeAttendance => text(bn: 'উপস্থিতি নিন', en: 'Take Attendance');

  // Navigation
  String get navDashboard => text(bn: 'ড্যাশবোর্ড', en: 'Dashboard');
  String get navHome => text(bn: 'হোম', en: 'Home');
  String get navStudents => text(bn: 'শিক্ষার্থী', en: 'Students');
  String get navTeachers => text(bn: 'শিক্ষক', en: 'Teachers');
  String get navAttendance => text(bn: 'উপস্থিতি', en: 'Attendance');
  String get navFees => text(bn: 'ফি আদায়', en: 'Fees');
  String get navExams => text(bn: 'পরীক্ষা ও ফল', en: 'Exams');
  String get navRoutine => text(bn: 'ক্লাস রুটিন', en: 'Routine');
  String get navNotices => text(bn: 'নোটিশ', en: 'Notices');
  String get navSettings => text(bn: 'সেটিংস', en: 'Settings');
  String get navMore => text(bn: 'আরো', en: 'More');

  // Section Titles
  String get sectionOverview => text(bn: 'আজকের সারসংক্ষেপ', en: "Today's Overview");
  String get sectionQuickActions => text(bn: 'দ্রুত কাজসমূহ', en: 'Quick Actions');
  String get sectionAttendanceTrend => text(
        bn: 'সাপ্তাহিক উপস্থিতির হার',
        en: 'Weekly Attendance Trend',
      );
  String get sectionAttendanceSubtitle => text(
        bn: 'শনিবার থেকে বৃহস্পতিবার (সর্বশেষ ৭ দিন)',
        en: 'Saturday to Thursday (last school week)',
      );
  String get sectionNotices => text(bn: 'নোটিশ বোর্ড', en: 'Notice Board');
  String get sectionEvents => text(bn: 'আসন্ন সময়সূচি', en: 'Upcoming Events');
  String get sectionFeeProgress => text(
        bn: 'শ্রেণিভিত্তিক ফি সংগ্রহ',
        en: 'Class-wise Fee Collection',
      );
  String get sectionRecentActivity => text(
        bn: 'সাম্প্রতিক কার্যক্রম',
        en: 'Recent Activity',
      );
  String get viewAll => text(bn: 'সব দেখুন', en: 'View all');
  String get comingSoonBadge => text(bn: 'পরের ধাপে', en: 'Next step');

  String comingSoonMessage(String moduleName) => text(
        bn: '“$moduleName” মডিউলটি পরের ধাপে যুক্ত করা হবে। এখন হোমপেজ ডিজাইন তৈরি হয়েছে।',
        en: 'The “$moduleName” module will be built next. This release focuses on the homepage.',
      );

  // KPI Labels
  String get totalStudents => text(bn: 'মোট শিক্ষার্থী', en: 'Total Students');
  String get totalTeachers => text(bn: 'শিক্ষক ও কর্মী', en: 'Teachers & Staff');
  String get presentToday => text(bn: 'আজকের উপস্থিতি', en: "Today's Attendance");
  String get monthlyFees => text(bn: 'মাসিক ফি আদায়', en: 'Monthly Fees');

  String get studentsSub => text(bn: '১,১৮১ জন আজ উপস্থিত', en: '1,181 present today');
  String get teachersSub => text(bn: '৫৮ জন শিক্ষক, ৬ জন কর্মী', en: '58 teachers, 6 staff');
  String get attendanceSub => text(bn: 'গত সপ্তাহের চেয়ে +১.৮%', en: '+1.8% vs last week');
  String get feesSub => text(bn: 'লক্ষ্যমাত্রার ৮৬% সম্পন্ন', en: '86% of monthly target');

  String get avgLabel => text(bn: 'গড় উপস্থিতি', en: 'Average');
  String get targetLabel => text(bn: 'লক্ষ্যমাত্রা: ৯২%', en: 'Target: 92%');
  String get notificationsTitle => text(bn: 'বিজ্ঞপ্তি', en: 'Notifications');
  String get adminRole => text(bn: 'প্রধান শিক্ষক', en: 'Principal');
  String get demoDataNote => text(
        bn: 'ডেমো ডেটা • লোকাল মোড (ডাটাবেস ছাড়া)',
        en: 'Demo data • Local UI mode (no backend yet)',
      );
  String get close => text(bn: 'বন্ধ করুন', en: 'Close');
}
