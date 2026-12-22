import 'package:material_ui/material_ui.dart';

import 'app_strings.dart';

class StatItem {
  const StatItem({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.badgeText,
    required this.icon,
    required this.accentColor,
    required this.accentBg,
    this.isPositive = true,
  });

  final String title;
  final String value;
  final String subtitle;
  final String badgeText;
  final IconData icon;
  final Color accentColor;
  final Color accentBg;
  final bool isPositive;
}

class QuickActionItem {
  const QuickActionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color bgColor;
}

class AttendanceDay {
  const AttendanceDay({
    required this.dayBn,
    required this.dayEn,
    required this.percent,
    required this.presentCount,
    required this.totalCount,
  });

  final String dayBn;
  final String dayEn;
  final double percent;
  final int presentCount;
  final int totalCount;

  String label(AppStrings s) => s.isBn ? dayBn : dayEn;
}

class NoticeItem {
  const NoticeItem({
    required this.titleBn,
    required this.titleEn,
    required this.categoryBn,
    required this.categoryEn,
    required this.dateBn,
    required this.dateEn,
    required this.color,
    required this.bgColor,
    this.isPinned = false,
  });

  final String titleBn;
  final String titleEn;
  final String categoryBn;
  final String categoryEn;
  final String dateBn;
  final String dateEn;
  final Color color;
  final Color bgColor;
  final bool isPinned;
}

class EventItem {
  const EventItem({
    required this.dayBn,
    required this.dayEn,
    required this.monthBn,
    required this.monthEn,
    required this.titleBn,
    required this.titleEn,
    required this.timeBn,
    required this.timeEn,
    required this.locationBn,
    required this.locationEn,
    required this.accentColor,
  });

  final String dayBn;
  final String dayEn;
  final String monthBn;
  final String monthEn;
  final String titleBn;
  final String titleEn;
  final String timeBn;
  final String timeEn;
  final String locationBn;
  final String locationEn;
  final Color accentColor;
}

class ClassFeeProgress {
  const ClassFeeProgress({
    required this.classNameBn,
    required this.classNameEn,
    required this.collectedBn,
    required this.collectedEn,
    required this.ratio,
    required this.color,
  });

  final String classNameBn;
  final String classNameEn;
  final String collectedBn;
  final String collectedEn;
  final double ratio;
  final Color color;
}

class ActivityItem {
  const ActivityItem({
    required this.titleBn,
    required this.titleEn,
    required this.timeBn,
    required this.timeEn,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  final String titleBn;
  final String titleEn;
  final String timeBn;
  final String timeEn;
  final IconData icon;
  final Color color;
  final Color bgColor;
}

class DashboardMockData {
  const DashboardMockData._();

  static const List<AttendanceDay> weeklyAttendance = [
    AttendanceDay(
      dayBn: 'শনি',
      dayEn: 'Sat',
      percent: 93.2,
      presentCount: 1163,
      totalCount: 1248,
    ),
    AttendanceDay(
      dayBn: 'রবি',
      dayEn: 'Sun',
      percent: 95.4,
      presentCount: 1191,
      totalCount: 1248,
    ),
    AttendanceDay(
      dayBn: 'সোম',
      dayEn: 'Mon',
      percent: 92.8,
      presentCount: 1158,
      totalCount: 1248,
    ),
    AttendanceDay(
      dayBn: 'মঙ্গল',
      dayEn: 'Tue',
      percent: 94.6,
      presentCount: 1181,
      totalCount: 1248,
    ),
    AttendanceDay(
      dayBn: 'বুধ',
      dayEn: 'Wed',
      percent: 96.1,
      presentCount: 1199,
      totalCount: 1248,
    ),
    AttendanceDay(
      dayBn: 'বৃহ',
      dayEn: 'Thu',
      percent: 91.5,
      presentCount: 1142,
      totalCount: 1248,
    ),
  ];

  static const List<NoticeItem> notices = [
    NoticeItem(
      titleBn: 'বার্ষিক পরীক্ষার ফলাফল প্রকাশ ২৭ ডিসেম্বর',
      titleEn: 'Annual exam results publish on 27 December',
      categoryBn: 'জরুরি',
      categoryEn: 'Urgent',
      dateBn: '২২ ডিসে ২০২৬',
      dateEn: '22 Dec 2026',
      color: Color(0xFFE11D48),
      bgColor: Color(0xFFFFF1F2),
      isPinned: true,
    ),
    NoticeItem(
      titleBn: 'শীতকালীন ছুটি ও ক্লাস শুরুর সময়সূচি ঘোষণা',
      titleEn: 'Winter vacation and reopening schedule announced',
      categoryBn: 'সাধারণ',
      categoryEn: 'General',
      dateBn: '২১ ডিসে ২০২৬',
      dateEn: '21 Dec 2026',
      color: Color(0xFF2563EB),
      bgColor: Color(0xFFEFF6FF),
    ),
    NoticeItem(
      titleBn: 'নবম ও দশম শ্রেণির অভিভাবক সমাবেশ',
      titleEn: 'Parent-teacher meeting for Class 9 & 10',
      categoryBn: 'সমাবেশ',
      categoryEn: 'Meeting',
      dateBn: '২০ ডিসে ২০২৬',
      dateEn: '20 Dec 2026',
      color: Color(0xFF7C3AED),
      bgColor: Color(0xFFF5F3FF),
    ),
    NoticeItem(
      titleBn: 'ডিসেম্বর মাসের বেতন পরিশোধের শেষ তারিখ ২৫ ডিসেম্বর',
      titleEn: 'December tuition fee deadline is 25 December',
      categoryBn: 'ফি',
      categoryEn: 'Fees',
      dateBn: '১৯ ডিসে ২০২৬',
      dateEn: '19 Dec 2026',
      color: Color(0xFFD97706),
      bgColor: Color(0xFFFFFBEB),
    ),
  ];

  static const List<EventItem> upcomingEvents = [
    EventItem(
      dayBn: '২৪',
      dayEn: '24',
      monthBn: 'ডিসে',
      monthEn: 'DEC',
      titleBn: 'শিক্ষক পর্ষদের মাসিক সভা',
      titleEn: 'Monthly Teachers Council Meeting',
      timeBn: 'সকাল ১০:৩০',
      timeEn: '10:30 AM',
      locationBn: 'প্রধান শিক্ষকের কক্ষ',
      locationEn: 'Conference Room',
      accentColor: Color(0xFF2563EB),
    ),
    EventItem(
      dayBn: '২৭',
      dayEn: '27',
      monthBn: 'ডিসে',
      monthEn: 'DEC',
      titleBn: 'বার্ষিক ফলাফল প্রকাশ ও পুরস্কার বিতরণ',
      titleEn: 'Annual Result & Award Ceremony',
      timeBn: 'সকাল ০৯:০০',
      timeEn: '09:00 AM',
      locationBn: 'স্কুল অডিটোরিয়াম',
      locationEn: 'School Auditorium',
      accentColor: Color(0xFF059669),
    ),
    EventItem(
      dayBn: '০২',
      dayEn: '02',
      monthBn: 'জানু',
      monthEn: 'JAN',
      titleBn: 'নতুন শিক্ষাবর্ষের বই উৎসব ও ভর্তি',
      titleEn: 'New Session Book Festival & Admission',
      timeBn: 'সকাল ০৮:৩০',
      timeEn: '08:30 AM',
      locationBn: 'মূল খেলার মাঠ',
      locationEn: 'Main Campus Field',
      accentColor: Color(0xFF7C3AED),
    ),
  ];

  static const List<ClassFeeProgress> feeProgress = [
    ClassFeeProgress(
      classNameBn: '৬ষ্ঠ শ্রেণি',
      classNameEn: 'Class 6',
      collectedBn: '১,৫৫,০০০ / ১,৭০,০০০ ৳',
      collectedEn: '৳1,55,000 / ৳1,70,000',
      ratio: 0.91,
      color: Color(0xFF059669),
    ),
    ClassFeeProgress(
      classNameBn: '৭ম শ্রেণি',
      classNameEn: 'Class 7',
      collectedBn: '১,৪৮,০০০ / ১,৭৫,০০০ ৳',
      collectedEn: '৳1,48,000 / ৳1,75,000',
      ratio: 0.85,
      color: Color(0xFF2563EB),
    ),
    ClassFeeProgress(
      classNameBn: '৮ম শ্রেণি',
      classNameEn: 'Class 8',
      collectedBn: '১,৬২,০০০ / ১,৮৫,০০০ ৳',
      collectedEn: '৳1,62,000 / ৳1,85,000',
      ratio: 0.88,
      color: Color(0xFF2563EB),
    ),
    ClassFeeProgress(
      classNameBn: '৯ম শ্রেণি',
      classNameEn: 'Class 9',
      collectedBn: '১,৮৪,০০০ / ২,৩০,০০০ ৳',
      collectedEn: '৳1,84,000 / ৳2,30,000',
      ratio: 0.80,
      color: Color(0xFFD97706),
    ),
    ClassFeeProgress(
      classNameBn: '১০ম শ্রেণি',
      classNameEn: 'Class 10',
      collectedBn: '১,৯৬,০০০ / ২,২০,০০০ ৳',
      collectedEn: '৳1,96,000 / ৳2,20,000',
      ratio: 0.89,
      color: Color(0xFF059669),
    ),
  ];

  static const List<ActivityItem> recentActivities = [
    ActivityItem(
      titleBn: 'তানভীর আহমেদ (৮ম - ক) মাসিক ফি জমা দিয়েছেন',
      titleEn: 'Tanvir Ahmed (Class 8-A) paid monthly fee',
      timeBn: '১০ মিনিট আগে',
      timeEn: '10 mins ago',
      icon: Icons.payments_rounded,
      color: Color(0xFF059669),
      bgColor: Color(0xFFECFDF5),
    ),
    ActivityItem(
      titleBn: 'নবম শ্রেণি (খ) শাখার উপস্থিতি সম্পন্ন হয়েছে',
      titleEn: 'Attendance completed for Class 9-B',
      timeBn: '৩৫ মিনিট আগে',
      timeEn: '35 mins ago',
      icon: Icons.fact_check_rounded,
      color: Color(0xFF2563EB),
      bgColor: Color(0xFFEFF6FF),
    ),
    ActivityItem(
      titleBn: 'নতুন ভর্তি আবেদন: সাদিয়া ইসলাম (৬ষ্ঠ শ্রেণি)',
      titleEn: 'New admission request: Sadia Islam (Class 6)',
      timeBn: '১ ঘণ্টা আগে',
      timeEn: '1 hour ago',
      icon: Icons.person_add_alt_1_rounded,
      color: Color(0xFF7C3AED),
      bgColor: Color(0xFFF5F3FF),
    ),
    ActivityItem(
      titleBn: 'গণিত বিষয়ের চূড়ান্ত নম্বর জমা দিয়েছেন রাশেদ স্যার',
      titleEn: 'Rashed Sir submitted final Math marks',
      timeBn: '২ ঘণ্টা আগে',
      timeEn: '2 hours ago',
      icon: Icons.grading_rounded,
      color: Color(0xFFD97706),
      bgColor: Color(0xFFFFFBEB),
    ),
  ];
}
