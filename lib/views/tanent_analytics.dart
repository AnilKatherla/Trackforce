import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const EnterpriseApp());
}

class EnterpriseApp extends StatelessWidget {
  const EnterpriseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Enterprise Analytics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF Pro Display',
        scaffoldBackgroundColor: const Color(0xFFF4F6FB),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
      ),
      home: const DashboardScreen(),
    );
  }
}

// ─── COLORS ───────────────────────────────────────────────
class AppColors {
  static const bg = Color(0xFFF4F6FB);
  static const card = Colors.white;
  static const primary = Color(0xFF4F46E5);
  static const primaryLight = Color(0xFFEEF2FF);
  static const accent = Color(0xFF10B981);
  static const orange = Color(0xFFF59E0B);
  static const violet = Color(0xFF8B5CF6);
  static const rose = Color(0xFFEC4899);
  static const cyan = Color(0xFF06B6D4);
  static const positive = Color(0xFF10B981);
  static const negative = Color(0xFFEF4444);
  static const textDark = Color(0xFF1E1E2E);
  static const textMuted = Color(0xFF8B8FA8);
  static const textLight = Color(0xFFB0B4CC);
  static const border = Color(0xFFE8EAF6);
}

// ─── DATA MODELS ──────────────────────────────────────────
class KpiData {
  final String label;
  final String value;
  final String change;
  final bool isPositive;
  final IconData icon;
  final Color accent;

  const KpiData({
    required this.label,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.icon,
    required this.accent,
  });
}

class ZoneData {
  final String name;
  final double pct;
  final String revenue;
  final Color color;

  const ZoneData({
    required this.name,
    required this.pct,
    required this.revenue,
    required this.color,
  });
}

class ManagerData {
  final String name;
  final String org;
  final String team;
  final String designation;
  final String initials;
  final Color avatarColor;

  const ManagerData({
    required this.name,
    required this.org,
    required this.team,
    required this.designation,
    required this.initials,
    required this.avatarColor,
  });
}

// ─── MAIN SCREEN ──────────────────────────────────────────
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  int _navIndex = 0;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  final List<KpiData> kpis = const [
    KpiData(label: 'Business Perf.', value: '94.2%', change: '▲ 6.2%', isPositive: true, icon: Icons.business_center_outlined, accent: AppColors.primary),
    KpiData(label: 'Manager Perf.', value: '4.8/5.0', change: '▲ 0.2%', isPositive: true, icon: Icons.person_outline, accent: AppColors.accent),
    KpiData(label: 'Workforce Eff.', value: '88.5%', change: '▲ 5.1%', isPositive: true, icon: Icons.groups_outlined, accent: AppColors.orange),
    KpiData(label: 'Territory Prof.', value: '+\$420k', change: '▲ 12.4%', isPositive: true, icon: Icons.map_outlined, accent: AppColors.violet),
    KpiData(label: 'Store Profit.', value: '\$12.4k', change: '▲ 2.1%', isPositive: true, icon: Icons.store_outlined, accent: AppColors.rose),
    KpiData(label: 'Growth Analysis', value: '+12.5%', change: '▲ 8.6%', isPositive: true, icon: Icons.trending_up, accent: AppColors.cyan),
  ];

  final List<ZoneData> zones = const [
    ZoneData(name: 'North Region', pct: 0.42, revenue: '\$1.7M', color: AppColors.primary),
    ZoneData(name: 'South Region', pct: 0.28, revenue: '\$1.3M', color: AppColors.accent),
    ZoneData(name: 'West Coast', pct: 0.18, revenue: '\$0.8M', color: AppColors.orange),
    ZoneData(name: 'East Coast', pct: 0.12, revenue: '\$0.5M', color: AppColors.violet),
  ];

  final List<ManagerData> managers = const [
    ManagerData(name: 'ReachAll Manager', org: 'ReachAll', team: 'N/A', designation: 'N/A', initials: 'R', avatarColor: Color(0xFF4F46E5)),
    ManagerData(name: 'Manager Portal 1', org: 'ReachAll', team: 'N/A', designation: 'Regional Manager', initials: 'M', avatarColor: Color(0xFF0D9488)),
    ManagerData(name: 'ReachAll Manager 2', org: 'ReachAll', team: 'Management Team 2', designation: 'Staff Manager', initials: 'R', avatarColor: Color(0xFF7C3AED)),
    ManagerData(name: 'ReachAll Manager 3', org: 'ReachAll', team: 'Management Team 3', designation: 'Staff Manager', initials: 'R', avatarColor: Color(0xFFE11D48)),
    ManagerData(name: 'ReachAll Manager 4', org: 'ReachAll', team: 'Management Team 4', designation: 'Executive Officer', initials: 'R', avatarColor: Color(0xFFD97706)),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionLabel('Key Metrics'),
                      const SizedBox(height: 10),
                      _buildKpiScrollRow(),
                      const SizedBox(height: 16),
                      _buildPerformanceTrendsCard(),
                      const SizedBox(height: 14),
                      _buildZoneCard(),
                      const SizedBox(height: 14),
                      _buildManagerTable(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─── HEADER ─────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(20, 14, 16, 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Enterprise Analytics',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textDark, letterSpacing: -0.3)),
                const SizedBox(height: 2),
                const Text('Performance metrics & insights',
                    style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: const [
                Icon(Icons.calendar_today_outlined, size: 12, color: AppColors.primary),
                SizedBox(width: 5),
                Text('Last Quarter', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primary)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.download_outlined, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  // ─── SECTION LABEL ──────────────────────────────────────
  Widget _sectionLabel(String text) {
    return Text(text.toUpperCase(),
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 0.8));
  }

  // ─── KPI SCROLL ROW ─────────────────────────────────────
  Widget _buildKpiScrollRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: kpis.asMap().entries.map((e) {
          return Padding(
            padding: EdgeInsets.only(right: e.key < kpis.length - 1 ? 10 : 0),
            child: _KpiCard(data: e.value),
          );
        }).toList(),
      ),
    );
  }

  // ─── PERFORMANCE TRENDS ─────────────────────────────────
  Widget _buildPerformanceTrendsCard() {
    return _CardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Performance Trends',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                    SizedBox(height: 3),
                    Text('Interactive key metrics visualization',
                        style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _legendDot(AppColors.primary, 'Revenue'),
              const SizedBox(width: 12),
              _legendDot(AppColors.accent, 'Visits'),
              const SizedBox(width: 12),
              _legendDot(AppColors.orange, 'Orders'),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(height: 150, child: const _LineChart()),
          const Divider(color: AppColors.border, height: 24),
          Row(
            children: [
              _chartStat('+24%', 'Growth'),
              const SizedBox(width: 20),
              _chartStat('98.2%', 'Efficiency'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      children: [
        Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: AppColors.textMuted)),
      ],
    );
  }

  Widget _chartStat(String val, String lbl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(val, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: -0.5)),
        Text(lbl.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5)),
      ],
    );
  }

  // ─── ZONE CARD ──────────────────────────────────────────
  Widget _buildZoneCard() {
    return _CardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Zone & Revenue Analysis',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark)),
          const SizedBox(height: 3),
          const Text('Geographic revenue distribution',
              style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
          const SizedBox(height: 14),
          ...zones.map((z) => _ZoneBar(data: z)).toList(),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFEEF2FF), Color(0xFFE0E7FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: const Color(0xFFC7D2FE)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('TOP ZONE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 0.8)),
                      SizedBox(height: 3),
                      Text('North Region', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                      SizedBox(height: 2),
                      Text('Outperforming targets by 12%', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                    ],
                  ),
                ),
                Container(
                  width: 28, height: 28,
                  decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.arrow_outward, size: 14, color: AppColors.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── MANAGER TABLE ──────────────────────────────────────
  Widget _buildManagerTable() {
    return _CardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Manager Performance Analysis',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                    SizedBox(height: 3),
                    Text('Leadership efficiency metrics', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
                child: const Text('15 Total', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.3)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...managers.asMap().entries.map((e) {
            final isLast = e.key == managers.length - 1;
            return _ManagerRow(data: e.value, isLast: isLast);
          }).toList(),
          const SizedBox(height: 14),
          _buildPagination(),
        ],
      ),
    );
  }

  Widget _buildPagination() {
    return Row(
      children: [
        const Text('Showing 1 to 5 of 15', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
        const Spacer(),
        Row(
          children: [
            _pageBtn('‹', isNav: true),
            const SizedBox(width: 6),
            _pageBtn('1', isActive: true),
            const SizedBox(width: 6),
            _pageBtn('2'),
            const SizedBox(width: 6),
            _pageBtn('3'),
            const SizedBox(width: 6),
            _pageBtn('›', isNav: true),
          ],
        ),
      ],
    );
  }

  Widget _pageBtn(String label, {bool isActive = false, bool isNav = false}) {
    return Container(
      width: 28, height: 28,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : isNav ? AppColors.primaryLight : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isActive ? AppColors.primary : isNav ? AppColors.primaryLight : AppColors.border),
      ),
      alignment: Alignment.center,
      child: Text(label,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.white : isNav ? AppColors.primary : AppColors.textMuted)),
    );
  }

  // ─── BOTTOM NAV ─────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      (Icons.grid_view_rounded, 'Dashboard'),
      (Icons.bar_chart_rounded, 'Analytics'),
      (Icons.people_outline, 'Teams'),
      (Icons.settings_outlined, 'Settings'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.asMap().entries.map((e) {
              final isActive = e.key == _navIndex;
              return GestureDetector(
                onTap: () => setState(() => _navIndex = e.key),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(e.value.$1,
                        size: 22,
                        color: isActive ? AppColors.primary : AppColors.textLight),
                    const SizedBox(height: 3),
                    Text(e.value.$2,
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: isActive ? AppColors.primary : AppColors.textLight)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// ─── REUSABLE CARD WRAPPER ────────────────────────────────
class _CardWrapper extends StatelessWidget {
  final Widget child;
  const _CardWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.07), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: child,
    );
  }
}

// ─── KPI CARD ─────────────────────────────────────────────
class _KpiCard extends StatelessWidget {
  final KpiData data;
  const _KpiCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 148,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.07), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon + Name on same row
          Row(
            children: [
              Container(
                width: 26, height: 26,
                decoration: BoxDecoration(
                  color: data.accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Icon(data.icon, size: 13, color: data.accent),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(data.label,
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textMuted),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(data.value,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.textDark, letterSpacing: -0.5)),
          const SizedBox(height: 5),
          Row(
            children: [
              Text(data.change,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: data.isPositive ? AppColors.positive : AppColors.negative)),
              const SizedBox(width: 3),
              const Flexible(
                child: Text('vs last mo.', style: TextStyle(fontSize: 9, color: AppColors.textMuted), overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── ZONE BAR ─────────────────────────────────────────────
class _ZoneBar extends StatelessWidget {
  final ZoneData data;
  const _ZoneBar({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(data.name.toUpperCase(),
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textDark, letterSpacing: 0.4)),
              ),
              Text('${(data.pct * 100).toInt()}%',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: data.color, fontFeatures: const [FontFeature.tabularFigures()])),
              const SizedBox(width: 10),
              Text(data.revenue,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textDark)),
            ],
          ),
          const SizedBox(height: 5),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: data.pct,
              minHeight: 5,
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(data.color),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── MANAGER ROW ──────────────────────────────────────────
class _ManagerRow extends StatelessWidget {
  final ManagerData data;
  final bool isLast;
  const _ManagerRow({required this.data, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: data.avatarColor, borderRadius: BorderRadius.circular(10)),
            alignment: Alignment.center,
            child: Text(data.initials,
                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.name,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(data.org,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.primary)),
                if (data.team != 'N/A')
                  Text(data.team,
                      style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
                      overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFD1FAE5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('ACTIVE',
                    style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF065F46), letterSpacing: 0.5)),
              ),
              const SizedBox(height: 4),
              if (data.designation != 'N/A')
                SizedBox(
                  width: 100,
                  child: Text(data.designation,
                      style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
                      textAlign: TextAlign.right,
                      overflow: TextOverflow.ellipsis),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── LINE CHART (Custom Painter) ──────────────────────────
class _LineChart extends StatelessWidget {
  const _LineChart();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LineChartPainter(),
      child: Container(),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> revenueData = const [40, 55, 48, 65, 60, 72, 68, 80, 75, 88, 82, 95];
  final List<double> visitsData  = const [30, 40, 35, 50, 45, 58, 52, 65, 60, 70, 68, 78];
  final List<double> ordersData  = const [20, 28, 24, 35, 30, 42, 38, 50, 45, 55, 50, 62];
  final List<String> months = const ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];

  @override
  void paint(Canvas canvas, Size size) {
    const topPad = 10.0, botPad = 24.0, leftPad = 6.0, rightPad = 6.0;
    final chartH = size.height - topPad - botPad;
    final chartW = size.width - leftPad - rightPad;

    // Grid lines
    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    for (int i = 0; i <= 4; i++) {
      final y = topPad + (chartH / 4) * i;
      canvas.drawLine(Offset(leftPad, y), Offset(leftPad + chartW, y), gridPaint);
    }

    _drawSeries(canvas, size, revenueData, const Color(0xFF6366F1), topPad, botPad, leftPad, chartH, chartW);
    _drawSeries(canvas, size, visitsData, AppColors.accent, topPad, botPad, leftPad, chartH, chartW);
    _drawSeries(canvas, size, ordersData, AppColors.orange, topPad, botPad, leftPad, chartH, chartW);

    // Month labels (every 2nd)
    final tpStyle = const TextStyle(color: AppColors.textLight, fontSize: 8, fontWeight: FontWeight.w500);
    for (int i = 0; i < months.length; i += 2) {
      final x = leftPad + (chartW / (months.length - 1)) * i;
      final tp = TextPainter(text: TextSpan(text: months[i], style: tpStyle), textDirection: TextDirection.ltr)..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, size.height - botPad + 6));
    }
  }

  void _drawSeries(Canvas canvas, Size size, List<double> data, Color color,
      double topPad, double botPad, double leftPad, double chartH, double chartW) {
    final minV = data.reduce(math.min);
    final maxV = data.reduce(math.max);
    final range = maxV - minV;

    List<Offset> pts = [];
    for (int i = 0; i < data.length; i++) {
      final x = leftPad + (chartW / (data.length - 1)) * i;
      final y = topPad + chartH * (1 - (data[i] - minV) / range);
      pts.add(Offset(x, y));
    }

    // Fill gradient
    final fillPath = Path()..moveTo(pts.first.dx, topPad + chartH);
    for (int i = 0; i < pts.length - 1; i++) {
      final cp1 = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i].dy);
      final cp2 = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i + 1].dy);
      fillPath.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, pts[i + 1].dx, pts[i + 1].dy);
    }
    fillPath.lineTo(pts.last.dx, topPad + chartH);
    fillPath.close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [color.withOpacity(0.18), color.withOpacity(0.02)],
        ).createShader(Rect.fromLTWH(0, topPad, size.width, chartH)),
    );

    // Line
    final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (int i = 0; i < pts.length - 1; i++) {
      final cp1 = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i].dy);
      final cp2 = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i + 1].dy);
      linePath.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, pts[i + 1].dx, pts[i + 1].dy);
    }
    canvas.drawPath(linePath, Paint()..color = color..strokeWidth = 2..style = PaintingStyle.stroke..strokeCap = StrokeCap.round);

    // Last point dot
    canvas.drawCircle(pts.last, 4, Paint()..color = color);
    canvas.drawCircle(pts.last, 2.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}