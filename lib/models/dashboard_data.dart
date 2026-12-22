import 'package:material_ui/material_ui.dart';

class SchoolTransaction {
  const SchoolTransaction({
    required this.titleBn,
    required this.titleEn,
    required this.subtitleBn,
    required this.subtitleEn,
    required this.dateBn,
    required this.dateEn,
    required this.amountBn,
    required this.amountEn,
    required this.isIncome,
  });

  final String titleBn;
  final String titleEn;
  final String subtitleBn;
  final String subtitleEn;
  final String dateBn;
  final String dateEn;
  final String amountBn;
  final String amountEn;
  final bool isIncome;
}

class FeatureHighlightItem {
  const FeatureHighlightItem({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.bgColor,
    required this.borderColor,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final Color bgColor;
  final Color borderColor;
}

class QuickMenuTileItem {
  const QuickMenuTileItem({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
}

class NoticeItem {
  const NoticeItem({
    required this.titleBn,
    required this.titleEn,
    required this.tagBn,
    required this.tagEn,
    required this.dateBn,
    required this.dateEn,
    required this.color,
    required this.bgColor,
    this.isPinned = false,
  });

  final String titleBn;
  final String titleEn;
  final String tagBn;
  final String tagEn;
  final String dateBn;
  final String dateEn;
  final Color color;
  final Color bgColor;
  final bool isPinned;
}

class DashboardMockData {
  const DashboardMockData._();

  static const List<SchoolTransaction> recentTransactions = [
    SchoolTransaction(
      titleBn: 'তানভীর আহমেদ (৮ম - ক)',
      titleEn: 'Tanvir Ahmed (Class 8-A)',
      subtitleBn: 'মাসিক বেতন ও পরীক্ষা ফি',
      subtitleEn: 'Monthly tuition & exam fee',
      dateBn: '২২/১২/২০২৬, ১০:৫৮ AM',
      dateEn: '22/12/2026, 10:58 AM',
      amountBn: '+৳ ৩,৮০০',
      amountEn: '+৳ 3,800',
      isIncome: true,
    ),
    SchoolTransaction(
      titleBn: 'সাদিয়া ইসলাম (৬ষ্ঠ - খ)',
      titleEn: 'Sadia Islam (Class 6-B)',
      subtitleBn: 'নতুন ভর্তি ও সেশন ফি',
      subtitleEn: 'New admission & session fee',
      dateBn: '২২/১২/২০২৬, ০৯:৪০ AM',
      dateEn: '22/12/2026, 09:40 AM',
      amountBn: '+৳ ৫,২০০',
      amountEn: '+৳ 5,200',
      isIncome: true,
    ),
    SchoolTransaction(
      titleBn: 'বিদ্যুৎ ও ইন্টারনেট বিল',
      titleEn: 'Electricity & Internet Bill',
      subtitleBn: 'প্রশাসনিক অফিস খরচ',
      subtitleEn: 'Admin office utility',
      dateBn: '২১/১২/২০২৬, ০৪:১৫ PM',
      dateEn: '21/12/2026, 04:15 PM',
      amountBn: '-৳ ১২,৫০০',
      amountEn: '-৳ 12,500',
      isIncome: false,
    ),
  ];

  static const List<NoticeItem> notices = [
    NoticeItem(
      titleBn: 'বার্ষিক পরীক্ষার ফলাফল প্রকাশ ২৭ ডিসেম্বর সকাল ৯টায়',
      titleEn: 'Annual exam results publish on 27 Dec at 9:00 AM',
      tagBn: 'জরুরি',
      tagEn: 'Urgent',
      dateBn: '২২ ডিসে',
      dateEn: '22 Dec',
      color: Color(0xFFE53935),
      bgColor: Color(0xFFFFEBEE),
      isPinned: true,
    ),
    NoticeItem(
      titleBn: 'শীতকালীন ছুটি ও নতুন ক্লাস শুরুর সময়সূচি ঘোষণা',
      titleEn: 'Winter vacation and reopening schedule announced',
      tagBn: 'সাধারণ',
      tagEn: 'General',
      dateBn: '২১ ডিসে',
      dateEn: '21 Dec',
      color: Color(0xFF1A56A0),
      bgColor: Color(0xFFEAF2FC),
    ),
    NoticeItem(
      titleBn: 'নবম ও দশম শ্রেণির অভিভাবক সমাবেশ আগামী বৃহস্পতিবার',
      titleEn: 'Parent-teacher meeting for Class 9 & 10 on Thursday',
      tagBn: 'সমাবেশ',
      tagEn: 'Meeting',
      dateBn: '২০ ডিসে',
      dateEn: '20 Dec',
      color: Color(0xFF7E57C2),
      bgColor: Color(0xFFF3EBF9),
    ),
  ];
}
