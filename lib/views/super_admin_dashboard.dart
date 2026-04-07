import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saas/views/common%20dashboard.dart';
import 'package:saas/views/login_screen.dart';
import 'package:saas/views/super_admin_profile.dart';
import 'package:saas/views/super_admin_registry.dart';
import 'package:saas/views/super_admin_roles.dart';
import 'package:saas/views/super_admin_settings.dart';
import 'package:saas/views/super_admin_support.dart';
import 'package:saas/views/super_admin_system_alert.dart';
import 'dart:math' as math;

import 'package:saas/views/superadmin_subscription.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//     ),
//   );
//   runApp(const SuperAdminDashboard());
// }

// // ════════════════════════════════════════════════════════════════════════════════
// THEME CONSTANTS  (exact colors from screenshot)
// ════════════════════════════════════════════════════════════════════════════════
const Color cPrimary      = Color(0xFFE8385A);   // red logo / active
const Color cAccent       = Color(0xFF6C63FF);   // purple / indigo line chart
const Color cGold         = Color(0xFFF5A623);   // orange donut segment
const Color cBlue         = Color(0xFF3B82F6);   // blue avatar TM
const Color cGreen        = Color(0xFF27AE60);   // ACTIVE badge / % up
const Color cPink         = Color(0xFFEC4899);   // 4th legend dot
const Color cSidebarBg    = Color(0xFFFFFFFF);   // white sidebar
const Color cSidebarItem  = Color(0xFF6B7280);   // inactive nav text (dark for white bg)
const Color cPageBg       = Color(0xFFF4F6FA);   // page background
const Color cCardBg       = Color(0xFFFFFFFF);   // card white
const Color cTextPrimary  = Color(0xFF1C1C2E);   // headings
const Color cTextSub      = Color(0xFF8A93A2);   // labels / sub
const Color cDivider      = Color(0xFFEEEFF3);   // dividers
const Color cProgressBg   = Color(0xFFEEEFF3);   // progress track

// ════════════════════════════════════════════════════════════════════════════════
// LOGO PAINTER  — double chevron »» (purple + blue) matching screenshot exactly
// ════════════════════════════════════════════════════════════════════════════════
class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w * 0.30; // thickness of each chevron arm
    final double gap = w * 0.38; // horizontal offset for 2nd chevron

    void drawChevron(double offsetX, Color color) {
      final Paint paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;

      // Left chevron shape: two parallelogram arms forming a »
      // Top arm: top-left → tip → top-right
      final Path top = Path();
      top.moveTo(offsetX,            h * 0.08);
      top.lineTo(offsetX + cx,       h * 0.08);
      top.lineTo(offsetX + cx + w * 0.28, h * 0.50);
      top.lineTo(offsetX + w * 0.28, h * 0.50);
      top.close();
      canvas.drawPath(top, paint);

      // Bottom arm
      final Path bot = Path();
      bot.moveTo(offsetX + w * 0.28, h * 0.50);
      bot.lineTo(offsetX + cx + w * 0.28, h * 0.50);
      bot.lineTo(offsetX + cx,       h * 0.92);
      bot.lineTo(offsetX,            h * 0.92);
      bot.close();
      canvas.drawPath(bot, paint);
    }

    // Back chevron — purple, slightly left
    drawChevron(0, const Color(0xFF8B5CF6));
    // Front chevron — blue, shifted right, semi-transparent overlay feel
    drawChevron(w * 0.32, const Color(0xFF3B82F6));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── Logo Widget (reusable) ────────────────────────────────────────────────────
class _TFLogo extends StatelessWidget {
  final double size;
  const _TFLogo({this.size = 30});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _LogoPainter()),
    );
  }
}

// ── TrackForce Logo + Name Row ────────────────────────────────────────────────
class _TFLogoWithName extends StatelessWidget {
  final double logoSize;
  final double fontSize;
  const _TFLogoWithName({this.logoSize = 28, this.fontSize = 15});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _TFLogo(size: logoSize),
        const SizedBox(width: 8),
        Text(
          'TrackForce',
          style: TextStyle(
            color: cTextPrimary,
            fontSize: fontSize,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// MOCK DATA
// ════════════════════════════════════════════════════════════════════════════════
const List<double> kGrowthData = [
  30, 18, 48, 35, 55, 58, 50, 65, 70, 78, 85, 95
];
const List<String> kMonths = [
  'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'
];

final List<Map<String, dynamic>> kOnboarding = [
  {
    'initials': 'TM',
    'name':     'tech mahindra',
    'industry': 'Technology',
    'status':   'ACTIVE',
    'usage':    50,
    'max':      200,
    'color':    cBlue,
  },
  {
    'initials': 'R',
    'name':     'ReatchAll',
    'industry': 'Logistics',
    'status':   'ACTIVE',
    'usage':    1000,
    'max':      1000,
    'color':    cAccent,
  },
];

final List<Map<String, dynamic>> kSubscriptions = [
  {'color': cAccent,  'label': 'PREMIUM PLAN',    'pct': '50%'},
  {'color': cGold,    'label': 'ENTERPRISE PLAN',  'pct': '50%'},
  {'color': cBlue,    'label': 'BASIC PLAN',        'pct': '0%'},
  {'color': cPink,    'label': 'ENTERPRISE PLAN',   'pct': '0%'},
];

// ════════════════════════════════════════════════════════════════════════════════
// APP ROOT
// ════════════════════════════════════════════════════════════════════════════════
class SuperAdminDashboard extends StatelessWidget {
  const SuperAdminDashboard({super.key, required String id});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrackForce Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cPageBg,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: cPrimary,
          brightness: Brightness.light,
        ),
        dividerColor: cDivider,
        appBarTheme: const AppBarTheme(
          backgroundColor: cCardBg,
          foregroundColor: cTextPrimary,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        drawerTheme: const DrawerThemeData(
          backgroundColor: cSidebarBg,
          scrimColor: Color(0x80000000),
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// DRAWER
// ════════════════════════════════════════════════════════════════════════════════
void navigateTo(BuildContext context, Widget screen) {
  Navigator.pop(context); // close drawer
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => screen),
  );
}
class TFDrawer extends StatelessWidget {
  const TFDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 268,
      backgroundColor: cSidebarBg,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // ── Logo + Title ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
              child: _TFLogoWithName(logoSize: 32, fontSize: 17),
            ),
            _DrawerDivider(),
            const SizedBox(height: 6),

            // ── Nav Items ─────────────────────────────────────────────────────
            _NavItem(icon: Icons.dashboard_rounded,          label: 'Dashboard',         active: true,  onTap: () => Navigator.pop(context)),
            _NavItem(icon: Icons.business_rounded,           label: 'Organizations',     onTap: () => navigateTo(context,OrgRegistryScreen())),
            _NavItem(icon: Icons.subscriptions_outlined,     label: 'Subscriptions',    onTap: () => navigateTo(context,SubscriptionsApp ())),
            _NavItem(icon: Icons.admin_panel_settings_outlined, label: 'Roles & Access', onTap: () => navigateTo(context,RolesScreen())),
            _NavItem(icon: Icons.notifications_none_rounded, label: 'System Alerts',     onTap: () => navigateTo(context,GlobalNotificationsScreen())),
            _NavItem(icon: Icons.settings_outlined,          label: 'Platform Settings', onTap: () => navigateTo(context,GlobalPlatformSettingsScreen())),
            _NavItem(icon: Icons.support_agent_rounded,      label: 'Support Issues',    onTap: () => navigateTo(context,IssuesManagementScreen())),
            _NavItem(icon: Icons.person_outline_rounded,     label: 'Profile',           onTap: () => navigateTo(context,ProfilePage())),

            const Spacer(),
            _DrawerDivider(),

            // ── User Footer ───────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 19,
                    backgroundColor: cAccent,
                    child: const Text('S',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('super admin',
                            style: TextStyle(
                                color: cTextPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                        Text('Superadmin',
                            style:
                                TextStyle(color: cSidebarItem, fontSize: 11)),
                      ],
                    ),
                  ),
                  InkWell(
  onTap: () {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => CommonDashboardScreen()),
      (route) => false,
    );
  },
  child: const Icon(
    Icons.logout_rounded,
    color: cSidebarItem,
    size: 18,
  ),
),
                      
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      const Divider(color: Color(0xFFE5E7EB), height: 1, thickness: 1);
}

class _LogoIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: cPrimary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.local_fire_department_rounded,
          color: Colors.white, size: 22),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: active ? cTextPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: active
              ? Border.all(color: cTextPrimary, width: 1)
              : null,
        ),
        child: Row(
          children: [
            Icon(icon,
                color: active ? Colors.white : cSidebarItem, size: 19),
            const SizedBox(width: 13),
            Text(label,
                style: TextStyle(
                    color: active ? Colors.white : cSidebarItem,
                    fontSize: 13.5,
                    fontWeight: active ? FontWeight.w600 : FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// DASHBOARD PAGE
// ════════════════════════════════════════════════════════════════════════════════
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cPageBg,
      drawer: const TFDrawer(),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: SafeArea(
          child: Column(
            children: [
              _AppBar(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _TitleRow(),
                      const SizedBox(height: 20),
                      _StatsGrid(),
                      const SizedBox(height: 18),
                      _GrowthCard(),
                      const SizedBox(height: 14),
                      _SubscriptionCard(),
                      const SizedBox(height: 18),
                      _OnboardingSection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── App Bar ───────────────────────────────────────────────────────────────────
class _AppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      color: cCardBg,
      child: Row(
        children: [
          Builder(
            builder: (ctx) => IconButton(
              icon: const Icon(Icons.menu_rounded, color: cTextPrimary, size: 24),
              onPressed: () => Scaffold.of(ctx).openDrawer(),
            ),
          ),
          const SizedBox(width: 2),
          const _TFLogoWithName(logoSize: 26, fontSize: 15),
          const Spacer(),
          // Notification bell
          Stack(
            alignment: Alignment.topRight,
            children: [
              Container(
                width: 34, height: 34,
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                  color: cPageBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.notifications_none_rounded,
                    color: cTextSub, size: 18),
              ),
            ],
          ),
          // User avatar
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundColor: cAccent,
                  child: const Text('S',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: cPrimary,
          borderRadius: BorderRadius.circular(7),
        ),
        child: const Icon(Icons.local_fire_department_rounded,
            color: Colors.white, size: 16),
      );
}

// ── Breadcrumb ────────────────────────────────────────────────────────────────
class _BreadcrumbRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: cPrimary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: cPrimary.withOpacity(0.25)),
          ),
          child: const Text('PLATFORM ADMIN',
              style: TextStyle(
                  color: cPrimary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2)),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: Icon(Icons.chevron_right, color: cTextSub, size: 16),
        ),
        const Text('TrackForce',
            style: TextStyle(color: cTextSub, fontSize: 12)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: Icon(Icons.chevron_right, color: cTextSub, size: 16),
        ),
        Text('OPERATIONS',
            style: TextStyle(
                color: cPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w700)),
      ],
    );
  }
}

// ── Title Row ─────────────────────────────────────────────────────────────────
class _TitleRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Platform Intelligence',
                  style: TextStyle(
                      color: cTextPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3)),
              SizedBox(height: 3),
              Text('Multi-tenant infrastructure & performance metrics',
                  style: TextStyle(color: cTextSub, fontSize: 11.5)),
            ],
          ),
        ),
        const SizedBox(width: 10),
        // Today button
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: cCardBg,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: cDivider),
          ),
          child: const Text('Today',
              style: TextStyle(
                  color: cTextPrimary, fontSize: 12.5, fontWeight: FontWeight.w500)),
        ),
        const SizedBox(width: 8),
        // Export button
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: cAccent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: const [
              Icon(Icons.file_download_outlined, color: Colors.white, size: 15),
              SizedBox(width: 5),
              Text('Export',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Stats Grid ────────────────────────────────────────────────────────────────
class _StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.55,
      children: const [
        _StatCard(
          label: 'TOTAL COMPANIES',
          value: '2',
          change: '+12% vs last month',
          icon: Icons.business_center_outlined,
          iconColor: cAccent,
          hasChange: true,
        ),
        _StatCard(
          label: 'PLATFORM USERS',
          value: '35',
          change: '+8% vs last month',
          icon: Icons.group_outlined,
          iconColor: Color(0xFF06B6D4),
          hasChange: true,
        ),
        _StatCard(
          label: 'GLOBAL VISITS',
          value: '0',
          change: '+5% vs last month',
          icon: Icons.public_rounded,
          iconColor: Color(0xFF10B981),
          hasChange: true,
        ),
        _StatCard(
          label: 'EST. REVENUE',
          value: '\$648',
          change: '',
          icon: Icons.show_chart_rounded,
          iconColor: cPrimary,
          hasChange: false,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String change;
  final IconData icon;
  final Color iconColor;
  final bool hasChange;

  const _StatCard({
    required this.label,
    required this.value,
    required this.change,
    required this.icon,
    required this.iconColor,
    required this.hasChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cCardBg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        color: cTextSub,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6)),
              ),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Icon(icon, color: iconColor, size: 16),
              ),
            ],
          ),
          Text(value,
              style: const TextStyle(
                  color: cTextPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  height: 1)),
          if (hasChange)
            Row(
              children: [
                const Icon(Icons.arrow_upward_rounded,
                    color: cGreen, size: 11),
                const SizedBox(width: 2),
                Flexible(
                  child: Text(change,
                      style: const TextStyle(color: cGreen, fontSize: 9.5)),
                ),
              ],
            )
          else
            const SizedBox(height: 12),
        ],
      ),
    );
  }
}

// ── Platform Growth Chart ─────────────────────────────────────────────────────
class _GrowthCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Platform Growth',
                  style: TextStyle(
                      color: cTextPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: cDivider),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Row(
                  children: const [
                    Text('New Tenants',
                        style: TextStyle(color: cTextSub, fontSize: 12)),
                    SizedBox(width: 4),
                    Icon(Icons.keyboard_arrow_down_rounded,
                        color: cTextSub, size: 16),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),

          // Y-axis labels + chart
          SizedBox(
            height: 190,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Y labels
                Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text('100', style: TextStyle(color: cTextSub, fontSize: 9)),
                      Text('75',  style: TextStyle(color: cTextSub, fontSize: 9)),
                      Text('50',  style: TextStyle(color: cTextSub, fontSize: 9)),
                      Text('25',  style: TextStyle(color: cTextSub, fontSize: 9)),
                      Text('0',   style: TextStyle(color: cTextSub, fontSize: 9)),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                // Chart area
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: CustomPaint(
                          painter: _LineChartPainter(
                            data: kGrowthData,
                            lineColor: cAccent,
                            fillColor: cAccent.withOpacity(0.13),
                            gridColor: cDivider,
                          ),
                          size: const Size(double.infinity, double.infinity),
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Month labels
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: kMonths
                            .map((m) => Text(m,
                                style: const TextStyle(
                                    color: cTextSub, fontSize: 8.5)))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Subscription Distribution Card ───────────────────────────────────────────
class _SubscriptionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width: 22, height: 22,
                decoration: BoxDecoration(
                  color: cGreen.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.refresh_rounded,
                    color: cGreen, size: 14),
              ),
              const SizedBox(width: 8),
              const Text('Subscription Distribution',
                  style: TextStyle(
                      color: cTextPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              // Donut chart
              SizedBox(
                width: 130,
                height: 130,
                child: CustomPaint(painter: _DonutPainter()),
              ),
              const SizedBox(width: 20),
              // Legend
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: kSubscriptions
                      .map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _LegendRow(
                              color: s['color'] as Color,
                              label: s['label'] as String,
                              value: s['pct'] as String,
                            ),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _LegendRow(
      {required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    color: cTextPrimary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600)),
            Text(value,
                style: const TextStyle(color: cTextSub, fontSize: 11)),
          ],
        ),
      ],
    );
  }
}

// ── Recent Onboarding ─────────────────────────────────────────────────────────
class _OnboardingSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Section header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Recent Onboarding',
                style: TextStyle(
                    color: cTextPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700)),
            GestureDetector(
              onTap: () {},
              child: const Text('View All Partners',
                  style: TextStyle(
                      color: cAccent,
                      fontSize: 13,
                      fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 12),

        Container(
          decoration: _cardDecoration(),
          child: Column(
            children: [
              // Table header
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 11),
                child: Row(
                  children: const [
                    Expanded(
                        flex: 34,
                        child: Text('COMPANY',
                            style: TextStyle(
                                color: cTextSub,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0))),
                    Expanded(
                        flex: 26,
                        child: Text('INDUSTRY',
                            style: TextStyle(
                                color: cTextSub,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0))),
                    Expanded(
                        flex: 20,
                        child: Text('STATUS',
                            style: TextStyle(
                                color: cTextSub,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0))),
                    Expanded(
                        flex: 20,
                        child: Text('USAGE',
                            style: TextStyle(
                                color: cTextSub,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0))),
                  ],
                ),
              ),
              const Divider(height: 1, color: cDivider),

              // Rows
              ...kOnboarding.asMap().entries.map((e) {
                final isLast = e.key == kOnboarding.length - 1;
                return _OnboardingRow(data: e.value, isLast: isLast);
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }
}

class _OnboardingRow extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isLast;

  const _OnboardingRow({required this.data, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final int usage = data['usage'] as int;
    final int max   = data['max']   as int;
    final double pct = (usage / max).clamp(0.0, 1.0);
    final Color clr = data['color'] as Color;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Company col
              Expanded(
                flex: 34,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: clr,
                      child: Text(data['initials'] as String,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10)),
                    ),
                    const SizedBox(width: 7),
                    Flexible(
                      child: Text(data['name'] as String,
                          style: const TextStyle(
                              color: cTextPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
              // Industry col
              Expanded(
                flex: 26,
                child: Text(data['industry'] as String,
                    style: const TextStyle(
                        color: cTextSub, fontSize: 11.5),
                    overflow: TextOverflow.ellipsis),
              ),
              // Status col
              Expanded(
                flex: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 7, vertical: 4),
                  decoration: BoxDecoration(
                    color: cGreen.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(data['status'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: cGreen,
                          fontSize: 8.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4)),
                ),
              ),
              // Usage col
              Expanded(
                flex: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: pct,
                        minHeight: 5,
                        backgroundColor: cProgressBg,
                        valueColor: AlwaysStoppedAnimation<Color>(clr),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text('$usage',
                        style: const TextStyle(
                            color: cTextSub, fontSize: 9.5)),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast) const Divider(height: 1, color: cDivider),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// CUSTOM PAINTERS
// ════════════════════════════════════════════════════════════════════════════════

// ── Line Chart ────────────────────────────────────────────────────────────────
class _LineChartPainter extends CustomPainter {
  final List<double> data;
  final Color lineColor;
  final Color fillColor;
  final Color gridColor;

  _LineChartPainter({
    required this.data,
    required this.lineColor,
    required this.fillColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double minVal = 0;
    const double maxVal = 100;
    const double range  = maxVal - minVal;
    final int n = data.length;

    // Grid lines (horizontal)
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 0.8;
    for (int i = 0; i <= 4; i++) {
      final double y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Build points
    List<Offset> pts = [];
    for (int i = 0; i < n; i++) {
      final double x = i * size.width / (n - 1);
      final double y = size.height - ((data[i] - minVal) / range) * size.height;
      pts.add(Offset(x, y.clamp(0.0, size.height)));
    }

    // Fill path
    final fillPath = Path()..moveTo(pts.first.dx, size.height);
    for (int i = 0; i < pts.length - 1; i++) {
      final mid = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i].dy);
      final mid2 = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i + 1].dy);
      fillPath.cubicTo(mid.dx, mid.dy, mid2.dx, mid2.dy,
          pts[i + 1].dx, pts[i + 1].dy);
    }
    fillPath.lineTo(pts.last.dx, size.height);
    fillPath.close();
    canvas.drawPath(fillPath, Paint()..color = fillColor);

    // Line path
    final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (int i = 0; i < pts.length - 1; i++) {
      final mid  = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i].dy);
      final mid2 = Offset((pts[i].dx + pts[i + 1].dx) / 2, pts[i + 1].dy);
      linePath.cubicTo(mid.dx, mid.dy, mid2.dx, mid2.dy,
          pts[i + 1].dx, pts[i + 1].dy);
    }
    canvas.drawPath(
      linePath,
      Paint()
        ..color = lineColor
        ..strokeWidth = 2.2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Dots
    final dotFill   = Paint()..color = Colors.white ..style = PaintingStyle.fill;
    final dotStroke = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;
    for (final p in pts) {
      canvas.drawCircle(p, 3.2, dotFill);
      canvas.drawCircle(p, 3.2, dotStroke);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => false;
}

// ── Donut Chart ───────────────────────────────────────────────────────────────
class _DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 12;
    const sw = 24.0;
    const gap = 0.03; // radians gap between segments

    // Background ring
    canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = cDivider
          ..strokeWidth = sw
          ..style = PaintingStyle.stroke);

    final segments = [
      (cAccent, 0.50),
      (cGold,   0.50),
    ];

    double start = -math.pi / 2;
    for (final seg in segments) {
      final sweep = seg.$2 * 2 * math.pi - gap;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        false,
        Paint()
          ..color = seg.$1
          ..strokeWidth = sw
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.butt,
      );
      start += seg.$2 * 2 * math.pi;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => false;
}

// ════════════════════════════════════════════════════════════════════════════════
// HELPERS
// ════════════════════════════════════════════════════════════════════════════════
BoxDecoration _cardDecoration() => BoxDecoration(
      color: cCardBg,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
            color: Colors.black.withOpacity(0.045),
            blurRadius: 12,
            offset: const Offset(0, 3)),
      ],
    );