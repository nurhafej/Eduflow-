import 'package:material_ui/material_ui.dart';

import '../models/app_strings.dart';
import '../models/dashboard_data.dart';
import '../theme/app_theme.dart';
import '../widgets/dashboard_cards.dart';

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
  int _selectedTab = 0;

  AppStrings get _s => AppStrings(widget.language);

  List<FeatureHighlightItem> _buildHighlights(AppStrings s) => [
        FeatureHighlightItem(
          title: s.featureStudents,
          icon: Icons.groups_rounded,
          accentColor: AppColors.skyBlue,
          bgColor: AppColors.skyBlueSoft,
          borderColor: AppColors.skyBlueBorder,
        ),
        FeatureHighlightItem(
          title: s.featureDues,
          icon: Icons.menu_book_rounded,
          accentColor: AppColors.amber,
          bgColor: AppColors.amberSoft,
          borderColor: AppColors.amberBorder,
        ),
        FeatureHighlightItem(
          title: s.featureAi,
          icon: Icons.auto_awesome_rounded,
          accentColor: AppColors.teal,
          bgColor: AppColors.tealSoft,
          borderColor: AppColors.tealBorder,
        ),
      ];

  List<QuickMenuTileItem> _buildMenuItems(AppStrings s) => [
        QuickMenuTileItem(
          title: s.menuTeachers,
          icon: Icons.badge_rounded,
          iconColor: AppColors.teal,
          bgColor: AppColors.tealSoft,
        ),
        QuickMenuTileItem(
          title: s.menuRoutine,
          icon: Icons.calendar_month_rounded,
          iconColor: AppColors.incomeBright,
          bgColor: AppColors.incomeSoft,
        ),
        QuickMenuTileItem(
          title: s.menuExams,
          icon: Icons.grading_rounded,
          iconColor: AppColors.rose,
          bgColor: AppColors.roseSoft,
        ),
        QuickMenuTileItem(
          title: s.menuNotices,
          icon: Icons.notifications_active_rounded,
          iconColor: AppColors.purple,
          bgColor: AppColors.purpleSoft,
        ),
        QuickMenuTileItem(
          title: s.menuAdmission,
          icon: Icons.person_add_alt_1_rounded,
          iconColor: AppColors.skyBlue,
          bgColor: AppColors.skyBlueSoft,
        ),
        QuickMenuTileItem(
          title: s.menuGuardians,
          icon: Icons.family_restroom_rounded,
          iconColor: AppColors.due,
          bgColor: AppColors.dueSoft,
        ),
        QuickMenuTileItem(
          title: s.menuLibrary,
          icon: Icons.local_library_rounded,
          iconColor: AppColors.indigo,
          bgColor: AppColors.indigoSoft,
        ),
        QuickMenuTileItem(
          title: s.menuTransport,
          icon: Icons.directions_bus_rounded,
          iconColor: AppColors.cyan,
          bgColor: AppColors.cyanSoft,
        ),
      ];

  void _showComingSoon(String moduleName) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.info_outline_rounded,
              color: Color(0xFF93C5FD),
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(_s.comingSoonMessage(moduleName))),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showNotificationsSheet() {
    final s = _s;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
                      color: AppColors.divider,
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
                ...DashboardMockData.notices.map(
                  (n) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: n.bgColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.notifications_active_outlined,
                        color: n.color,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      s.isBn ? n.titleBn : n.titleEn,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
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

  void _handleBottomTabTap(int index) {
    if (index == 0) {
      setState(() => _selectedTab = 0);
      return;
    }
    final labels = {
      1: _s.navClasses,
      2: _s.navAccounts,
      3: _s.navAccount,
    };
    _showComingSoon(labels[index] ?? _s.navHome);
  }

  @override
  Widget build(BuildContext context) {
    final s = _s;
    final highlights = _buildHighlights(s);
    final menuItems = _buildMenuItems(s);

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: Column(
        children: [
          CurvedAppHeader(
            strings: s,
            onToggleLanguage: widget.onToggleLanguage,
            onNotificationTap: _showNotificationsSheet,
            onProfileTap: () => _showComingSoon(s.navAccount),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 108),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FundSummaryCard(
                        strings: s,
                        onTapFund: () => _showComingSoon(s.currentFund),
                        onTapAttendance: () =>
                            _showComingSoon(s.todayAttendanceLabel),
                      ),
                      const SizedBox(height: 14),
                      TodayAttendanceCtaCard(
                        strings: s,
                        onTapTakeRoll: () =>
                            _showComingSoon(s.takeAttendanceCta),
                      ),
                      const SizedBox(height: 14),
                      TransactionsActionCard(
                        strings: s,
                        transactions: DashboardMockData.recentTransactions,
                        onAddIncome: () => _showComingSoon(s.addIncomeBtn),
                        onAddExpense: () => _showComingSoon(s.addExpenseBtn),
                        onWalletTap: () => _showComingSoon(s.walletTooltip),
                        onSeeAll: () => _showComingSoon(s.recentTransactions),
                      ),
                      const SizedBox(height: 14),
                      FeatureHighlightRow(
                        items: highlights,
                        onTapItem: (item) => _showComingSoon(item.title),
                      ),
                      const SizedBox(height: 14),
                      QuickMenuCard(
                        items: menuItems,
                        onTapItem: (item) => _showComingSoon(item.title),
                      ),
                      const SizedBox(height: 14),
                      CompactNoticeCard(
                        strings: s,
                        notices: DashboardMockData.notices,
                        onSeeAll: () => _showComingSoon(s.noticeBoardTitle),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        width: 62,
        height: 62,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.brand.withValues(alpha: 0.35),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => _showComingSoon(s.voiceEntry),
          backgroundColor: AppColors.brand,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const CircleBorder(),
          tooltip: s.voiceEntry,
          child: const Icon(Icons.mic_rounded, size: 28),
        ),
      ),
      bottomNavigationBar: _NotchedBottomBar(
        strings: s,
        selectedTab: _selectedTab,
        onTapTab: _handleBottomTabTap,
      ),
    );
  }
}

class _NotchedBottomBar extends StatelessWidget {
  const _NotchedBottomBar({
    required this.strings,
    required this.selectedTab,
    required this.onTapTab,
  });

  final AppStrings strings;
  final int selectedTab;
  final ValueChanged<int> onTapTab;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(boxShadow: AppShadows.bottomBar),
      child: BottomAppBar(
        color: AppColors.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        height: 66,
        padding: EdgeInsets.zero,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: _BottomNavItem(
                    icon: Icons.home_rounded,
                    label: strings.navHome,
                    isSelected: selectedTab == 0,
                    onTap: () => onTapTab(0),
                  ),
                ),
                Expanded(
                  child: _BottomNavItem(
                    icon: Icons.class_rounded,
                    label: strings.navClasses,
                    isSelected: selectedTab == 1,
                    onTap: () => onTapTab(1),
                  ),
                ),
                const SizedBox(width: 72),
                Expanded(
                  child: _BottomNavItem(
                    icon: Icons.account_balance_wallet_rounded,
                    label: strings.navAccounts,
                    isSelected: selectedTab == 2,
                    onTap: () => onTapTab(2),
                  ),
                ),
                Expanded(
                  child: _BottomNavItem(
                    icon: Icons.person_outline_rounded,
                    label: strings.navAccount,
                    isSelected: selectedTab == 3,
                    onTap: () => onTapTab(3),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.brand : AppColors.textSecondary;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
