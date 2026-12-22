import 'package:material_ui/material_ui.dart';

import '../models/app_strings.dart';
import '../models/dashboard_data.dart';
import '../theme/app_theme.dart';
import '../widgets/attendance_chart_card.dart';
import '../widgets/fee_progress_card.dart';
import '../widgets/notice_board_card.dart';
import '../widgets/quick_action_grid.dart';
import '../widgets/recent_activity_card.dart';
import '../widgets/sidebar_nav.dart';
import '../widgets/summary_stat_card.dart';
import '../widgets/upcoming_events_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.language,
    required this.onToggleLanguage,
  });

  final AppLanguage language;
  final VoidCallback onToggleLanguage;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  int _selectedNavIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  AppStrings get _s => AppStrings(widget.language);

  List<SidebarNavItem> _buildNavItems(AppStrings s) => [
        SidebarNavItem(
          index: 0,
          label: s.navDashboard,
          icon: Icons.dashboard_outlined,
          selectedIcon: Icons.dashboard_rounded,
        ),
        SidebarNavItem(
          index: 1,
          label: s.navStudents,
          icon: Icons.groups_outlined,
          selectedIcon: Icons.groups_rounded,
          badgeText: s.isBn ? '১,২৪৮' : '1,248',
        ),
        SidebarNavItem(
          index: 2,
          label: s.navTeachers,
          icon: Icons.badge_outlined,
          selectedIcon: Icons.badge_rounded,
        ),
        SidebarNavItem(
          index: 3,
          label: s.navAttendance,
          icon: Icons.fact_check_outlined,
          selectedIcon: Icons.fact_check_rounded,
        ),
        SidebarNavItem(
          index: 4,
          label: s.navFees,
          icon: Icons.account_balance_wallet_outlined,
          selectedIcon: Icons.account_balance_wallet_rounded,
        ),
        SidebarNavItem(
          index: 5,
          label: s.navExams,
          icon: Icons.grading_outlined,
          selectedIcon: Icons.grading_rounded,
        ),
        SidebarNavItem(
          index: 6,
          label: s.navRoutine,
          icon: Icons.calendar_month_outlined,
          selectedIcon: Icons.calendar_month_rounded,
        ),
        SidebarNavItem(
          index: 7,
          label: s.navNotices,
          icon: Icons.campaign_outlined,
          selectedIcon: Icons.campaign_rounded,
        ),
        SidebarNavItem(
          index: 8,
          label: s.navSettings,
          icon: Icons.settings_outlined,
          selectedIcon: Icons.settings_rounded,
        ),
      ];

  List<StatItem> _buildStats(AppStrings s) => [
        StatItem(
          title: s.totalStudents,
          value: s.isBn ? '১,২৪৮' : '1,248',
          subtitle: s.studentsSub,
          badgeText: s.isBn ? '+৪.২%' : '+4.2%',
          icon: Icons.groups_rounded,
          accentColor: AppColors.primaryBright,
          accentBg: AppColors.primarySoft,
        ),
        StatItem(
          title: s.totalTeachers,
          value: s.isBn ? '৬৪' : '64',
          subtitle: s.teachersSub,
          badgeText: s.isBn ? '৯৮%' : '98%',
          icon: Icons.school_rounded,
          accentColor: AppColors.violet,
          accentBg: AppColors.violetSoft,
        ),
        StatItem(
          title: s.presentToday,
          value: s.isBn ? '৯৪.৬%' : '94.6%',
          subtitle: s.attendanceSub,
          badgeText: s.isBn ? '+১.৮%' : '+1.8%',
          icon: Icons.fact_check_rounded,
          accentColor: AppColors.emerald,
          accentBg: AppColors.emeraldSoft,
        ),
        StatItem(
          title: s.monthlyFees,
          value: s.isBn ? '৳ ৮,৪৫,০০০' : '৳ 845,000',
          subtitle: s.feesSub,
          badgeText: s.isBn ? '৮৬%' : '86%',
          icon: Icons.account_balance_wallet_rounded,
          accentColor: AppColors.amber,
          accentBg: AppColors.amberSoft,
          isPositive: false,
        ),
      ];

  List<QuickActionItem> _buildQuickActions(AppStrings s) => [
        QuickActionItem(
          id: 'admission',
          title: s.newAdmission,
          subtitle: s.text(bn: 'ফর্ম ও তালিকা', en: 'Form & records'),
          icon: Icons.person_add_alt_1_rounded,
          color: AppColors.primaryBright,
          bgColor: AppColors.primarySoft,
        ),
        QuickActionItem(
          id: 'attendance',
          title: s.navAttendance,
          subtitle: s.text(bn: 'দৈনিক হাজিরা', en: 'Daily roll call'),
          icon: Icons.fact_check_rounded,
          color: AppColors.emerald,
          bgColor: AppColors.emeraldSoft,
        ),
        QuickActionItem(
          id: 'fees',
          title: s.navFees,
          subtitle: s.text(bn: 'রশিদ ও বকেয়া', en: 'Receipts & dues'),
          icon: Icons.receipt_long_rounded,
          color: AppColors.amber,
          bgColor: AppColors.amberSoft,
        ),
        QuickActionItem(
          id: 'exams',
          title: s.navExams,
          subtitle: s.text(bn: 'নম্বর ও রেজাল্ট', en: 'Marks & results'),
          icon: Icons.grading_rounded,
          color: AppColors.violet,
          bgColor: AppColors.violetSoft,
        ),
        QuickActionItem(
          id: 'routine',
          title: s.navRoutine,
          subtitle: s.text(bn: 'সময়সূচি দেখুন', en: 'View schedule'),
          icon: Icons.calendar_month_rounded,
          color: const Color(0xFF0284C7),
          bgColor: const Color(0xFFF0F9FF),
        ),
        QuickActionItem(
          id: 'notices',
          title: s.navNotices,
          subtitle: s.text(bn: 'নতুন ঘোষণা', en: 'Announcements'),
          icon: Icons.campaign_rounded,
          color: AppColors.rose,
          bgColor: AppColors.roseSoft,
        ),
      ];

  void _showModuleComingSoon(String moduleName) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: Color(0xFF93C5FD), size: 18),
            const SizedBox(width: 10),
            Expanded(child: Text(_s.comingSoonMessage(moduleName))),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _handleNavSelect(int index, List<SidebarNavItem> items, {bool closeDrawer = false}) {
    if (closeDrawer) {
      Navigator.of(context).pop();
    }
    if (index == 0) {
      setState(() => _selectedNavIndex = 0);
      return;
    }
    final label = items.firstWhere((e) => e.index == index).label;
    _showModuleComingSoon(label);
  }

  void _showNotificationsSheet() {
    final s = _s;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      s.notificationsTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(s.close),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ...DashboardMockData.notices.take(3).map(
                      (n) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: n.bgColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.notifications_active_outlined,
                            color: n.color,
                            size: 19,
                          ),
                        ),
                        title: Text(
                          s.isBn ? n.titleBn : n.titleEn,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          s.isBn ? n.dateBn : n.dateEn,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = _s;
    final navItems = _buildNavItems(s);
    final stats = _buildStats(s);
    final quickActions = _buildQuickActions(s);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 960;

        return Scaffold(
          key: _scaffoldKey,
          drawer: isDesktop
              ? null
              : Drawer(
                  width: 260,
                  backgroundColor: AppColors.sidebarBg,
                  child: SidebarNav(
                    strings: s,
                    items: navItems,
                    selectedIndex: _selectedNavIndex,
                    onSelect: (index) => _handleNavSelect(
                      index,
                      navItems,
                      closeDrawer: true,
                    ),
                  ),
                ),
          bottomNavigationBar: isDesktop
              ? null
              : Container(
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: NavigationBar(
                    selectedIndex: 0,
                    onDestinationSelected: (i) {
                      if (i == 0) {
                        setState(() => _selectedNavIndex = 0);
                      } else if (i == 4) {
                        _scaffoldKey.currentState?.openDrawer();
                      } else if (i == 1) {
                        _showModuleComingSoon(s.navStudents);
                      } else if (i == 2) {
                        _showModuleComingSoon(s.navAttendance);
                      } else if (i == 3) {
                        _showModuleComingSoon(s.navFees);
                      }
                    },
                    destinations: [
                      NavigationDestination(
                        icon: const Icon(Icons.home_outlined),
                        selectedIcon: const Icon(Icons.home_rounded),
                        label: s.navHome,
                      ),
                      NavigationDestination(
                        icon: const Icon(Icons.groups_outlined),
                        selectedIcon: const Icon(Icons.groups_rounded),
                        label: s.navStudents,
                      ),
                      NavigationDestination(
                        icon: const Icon(Icons.fact_check_outlined),
                        selectedIcon: const Icon(Icons.fact_check_rounded),
                        label: s.navAttendance,
                      ),
                      NavigationDestination(
                        icon: const Icon(Icons.account_balance_wallet_outlined),
                        selectedIcon: const Icon(Icons.account_balance_wallet_rounded),
                        label: s.navFees,
                      ),
                      NavigationDestination(
                        icon: const Icon(Icons.menu_rounded),
                        selectedIcon: const Icon(Icons.menu_open_rounded),
                        label: s.navMore,
                      ),
                    ],
                  ),
                ),
          body: Row(
            children: [
              if (isDesktop)
                SidebarNav(
                  strings: s,
                  items: navItems,
                  selectedIndex: _selectedNavIndex,
                  onSelect: (index) => _handleNavSelect(index, navItems),
                ),
              Expanded(
                child: Column(
                  children: [
                    _TopBar(
                      strings: s,
                      isDesktop: isDesktop,
                      searchController: _searchController,
                      onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
                      onToggleLanguage: widget.onToggleLanguage,
                      onNotificationTap: _showNotificationsSheet,
                      onSearchSubmitted: (value) {
                        if (value.trim().isNotEmpty) {
                          _showModuleComingSoon(
                            s.text(bn: 'সার্চ', en: 'Search'),
                          );
                        }
                      },
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: isDesktop ? 28 : 16,
                          vertical: isDesktop ? 22 : 16,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1220),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _HeroBanner(
                                  strings: s,
                                  isDesktop: isDesktop,
                                  onNewAdmission: () =>
                                      _showModuleComingSoon(s.newAdmission),
                                  onTakeAttendance: () =>
                                      _showModuleComingSoon(s.takeAttendance),
                                ),
                                const SizedBox(height: 20),
                                _SectionHeader(
                                  title: s.sectionOverview,
                                  trailing: _DemoModeBadge(label: s.demoDataNote),
                                ),
                                const SizedBox(height: 12),
                                _StatsGrid(
                                  stats: stats,
                                  onCardTap: (item) =>
                                      _showModuleComingSoon(item.title),
                                ),
                                const SizedBox(height: 20),
                                LayoutBuilder(
                                  builder: (context, bodyConstraints) {
                                    final wide = bodyConstraints.maxWidth >= 900;
                                    final chartCard = AttendanceChartCard(
                                      strings: s,
                                      days: DashboardMockData.weeklyAttendance,
                                    );
                                    final quickCard = QuickActionGrid(
                                      strings: s,
                                      actions: quickActions,
                                      onActionTap: (action) =>
                                          _showModuleComingSoon(action.title),
                                    );

                                    if (wide) {
                                      return Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(flex: 6, child: chartCard),
                                          const SizedBox(width: 20),
                                          Expanded(flex: 5, child: quickCard),
                                        ],
                                      );
                                    }
                                    return Column(
                                      children: [
                                        quickCard,
                                        const SizedBox(height: 16),
                                        chartCard,
                                      ],
                                    );
                                  },
                                ),
                                const SizedBox(height: 20),
                                LayoutBuilder(
                                  builder: (context, bodyConstraints) {
                                    final wide = bodyConstraints.maxWidth >= 900;
                                    final noticeCard = NoticeBoardCard(
                                      strings: s,
                                      notices: DashboardMockData.notices,
                                      onViewAll: () =>
                                          _showModuleComingSoon(s.navNotices),
                                    );
                                    final eventsCard = UpcomingEventsCard(
                                      strings: s,
                                      events: DashboardMockData.upcomingEvents,
                                      onViewAll: () => _showModuleComingSoon(
                                        s.sectionEvents,
                                      ),
                                    );

                                    if (wide) {
                                      return Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(flex: 6, child: noticeCard),
                                          const SizedBox(width: 20),
                                          Expanded(flex: 5, child: eventsCard),
                                        ],
                                      );
                                    }
                                    return Column(
                                      children: [
                                        noticeCard,
                                        const SizedBox(height: 16),
                                        eventsCard,
                                      ],
                                    );
                                  },
                                ),
                                const SizedBox(height: 20),
                                LayoutBuilder(
                                  builder: (context, bodyConstraints) {
                                    final wide = bodyConstraints.maxWidth >= 900;
                                    final feeCard = FeeProgressCard(
                                      strings: s,
                                      items: DashboardMockData.feeProgress,
                                    );
                                    final activityCard = RecentActivityCard(
                                      strings: s,
                                      activities:
                                          DashboardMockData.recentActivities,
                                    );

                                    if (wide) {
                                      return Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(flex: 6, child: feeCard),
                                          const SizedBox(width: 20),
                                          Expanded(flex: 5, child: activityCard),
                                        ],
                                      );
                                    }
                                    return Column(
                                      children: [
                                        feeCard,
                                        const SizedBox(height: 16),
                                        activityCard,
                                      ],
                                    );
                                  },
                                ),
                                const SizedBox(height: 18),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.strings,
    required this.isDesktop,
    required this.searchController,
    required this.onMenuTap,
    required this.onToggleLanguage,
    required this.onNotificationTap,
    required this.onSearchSubmitted,
  });

  final AppStrings strings;
  final bool isDesktop;
  final TextEditingController searchController;
  final VoidCallback onMenuTap;
  final VoidCallback onToggleLanguage;
  final VoidCallback onNotificationTap;
  final ValueChanged<String> onSearchSubmitted;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 28 : 12,
            vertical: 10,
          ),
          child: Row(
            children: [
              if (!isDesktop) ...[
                IconButton(
                  onPressed: onMenuTap,
                  icon: const Icon(Icons.menu_rounded),
                  tooltip: 'Menu',
                ),
                const SizedBox(width: 4),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBright, Color(0xFF38BDF8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.school_rounded,
                    color: Colors.white,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.appName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.15,
                        ),
                      ),
                      Text(
                        strings.schoolName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: TextField(
                      controller: searchController,
                      onSubmitted: onSearchSubmitted,
                      decoration: InputDecoration(
                        hintText: strings.searchHint,
                        hintStyle: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          size: 20,
                          color: AppColors.textMuted,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
              ],
              // Bilingual toggle chip
              Material(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  key: const Key('language_toggle'),
                  borderRadius: BorderRadius.circular(10),
                  onTap: onToggleLanguage,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.translate_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          strings.isBn ? 'EN' : 'বাংলা',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Stack(
                children: [
                  IconButton(
                    onPressed: onNotificationTap,
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: AppColors.textPrimary,
                    ),
                    tooltip: strings.notificationsTitle,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.background,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    top: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.rose,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.surface, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
              if (isDesktop) ...[
                const SizedBox(width: 10),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    strings.isBn ? 'প্র' : 'P',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.strings,
    required this.isDesktop,
    required this.onNewAdmission,
    required this.onTakeAttendance,
  });

  final AppStrings strings;
  final bool isDesktop;
  final VoidCallback onNewAdmission;
  final VoidCallback onTakeAttendance;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryBright],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40,
            top: -50,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            right: 60,
            bottom: -65,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(isDesktop ? 26 : 20),
            child: isDesktop
                ? Row(
                    children: [
                      Expanded(child: _buildTextBlock()),
                      const SizedBox(width: 24),
                      _buildActionButtons(),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTextBlock(),
                      const SizedBox(height: 18),
                      _buildActionButtons(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextBlock() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(99),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.calendar_today_rounded,
                size: 12,
                color: Colors.white,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  '${strings.heroDate} • ${strings.sessionBadge}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          strings.heroGreeting,
          style: TextStyle(
            color: Colors.white,
            fontSize: isDesktop ? 26 : 22,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          strings.heroSummary,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.88),
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        ElevatedButton.icon(
          onPressed: onNewAdmission,
          icon: const Icon(Icons.person_add_alt_1_rounded, size: 18),
          label: Text(strings.newAdmission),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.primary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        OutlinedButton.icon(
          onPressed: onTakeAttendance,
          icon: const Icon(Icons.fact_check_outlined, size: 18),
          label: Text(strings.takeAttendance),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: BorderSide(color: Colors.white.withValues(alpha: 0.55)),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10,
      runSpacing: 6,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class _DemoModeBadge extends StatelessWidget {
  const _DemoModeBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.offline_pin_rounded,
            size: 13,
            color: AppColors.emerald,
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({
    required this.stats,
    required this.onCardTap,
  });

  final List<StatItem> stats;
  final ValueChanged<StatItem> onCardTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 920 ? 4 : 2;
        final spacing = width >= 920 ? 16.0 : 12.0;
        final cardWidth = (width - (columns - 1) * spacing) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: stats.map((item) {
            return SizedBox(
              width: cardWidth,
              child: SummaryStatCard(
                item: item,
                onTap: () => onCardTap(item),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
