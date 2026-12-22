import 'package:material_ui/material_ui.dart';

import '../models/app_strings.dart';
import '../models/dashboard_data.dart';
import '../theme/app_theme.dart';

class AttendanceChartCard extends StatefulWidget {
  const AttendanceChartCard({
    super.key,
    required this.strings,
    required this.days,
  });

  final AppStrings strings;
  final List<AttendanceDay> days;

  @override
  State<AttendanceChartCard> createState() => _AttendanceChartCardState();
}

class _AttendanceChartCardState extends State<AttendanceChartCard> {
  int _selectedIndex = 3; // Tuesday (Today)

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final days = widget.days;
    final selected = days[_selectedIndex.clamp(0, days.length - 1)];
    final avg =
        days.fold<double>(0, (sum, d) => sum + d.percent) / days.length;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.sectionAttendanceTrend,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      s.sectionAttendanceSubtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.emeraldSoft,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  '${s.avgLabel}: ${s.digits(avg.toStringAsFixed(1))}%',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.emerald,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primaryBright.withValues(alpha: 0.16),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.insights_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    s.isBn
                        ? '${selected.label(s)}: ${s.digits(selected.percent.toStringAsFixed(1))}% উপস্থিত (${s.digits('${selected.presentCount}')} / ${s.digits('${selected.totalCount}')} জন)'
                        : '${selected.label(s)}: ${selected.percent.toStringAsFixed(1)}% present (${selected.presentCount} / ${selected.totalCount} students)',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                Text(
                  s.targetLabel,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 170,
            child: Stack(
              children: [
                Positioned.fill(
                  bottom: 28,
                  child: CustomPaint(
                    painter: _TargetLinePainter(targetRatio: (92 - 80) / 20),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(days.length, (i) {
                    final day = days[i];
                    final isSelected = i == _selectedIndex;
                    // Scale 80%–100% range to visually clear bar heights
                    final normalized =
                        ((day.percent - 80) / 20).clamp(0.18, 1.0);
                    final meetsTarget = day.percent >= 92;

                    return Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => setState(() => _selectedIndex = i),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '${s.digits(day.percent.toStringAsFixed(1))}%',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Expanded(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: FractionallySizedBox(
                                  heightFactor: normalized,
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 220),
                                    curve: Curves.easeOutCubic,
                                    width: isSelected ? 34 : 26,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: isSelected
                                            ? [
                                                AppColors.primaryBright,
                                                AppColors.primary,
                                              ]
                                            : meetsTarget
                                                ? [
                                                    const Color(0xFF93C5FD),
                                                    const Color(0xFFBFDBFE),
                                                  ]
                                                : [
                                                    const Color(0xFFFCD34D),
                                                    const Color(0xFFFDE68A),
                                                  ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              day.label(s),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? AppColors.textPrimary
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TargetLinePainter extends CustomPainter {
  const _TargetLinePainter({required this.targetRatio});

  final double targetRatio;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height * (1 - targetRatio.clamp(0.0, 1.0));
    final paint = Paint()
      ..color = AppColors.emerald.withValues(alpha: 0.45)
      ..strokeWidth = 1.2;

    const dashWidth = 6.0;
    const dashSpace = 5.0;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, y), Offset(x + dashWidth, y), paint);
      x += dashWidth + dashSpace;
    }

    final gridPaint = Paint()
      ..color = AppColors.borderSubtle
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, size.height),
      gridPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _TargetLinePainter oldDelegate) {
    return oldDelegate.targetRatio != targetRatio;
  }
}
