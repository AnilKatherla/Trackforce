import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:saas/views/Employee%20dashboard%20screen.dart';
import 'package:saas/views/Manager%20dashboard%20screen.dart';
import 'package:saas/views/login_screen.dart';
import 'package:saas/views/super_admin_dashboard.dart';
import 'package:saas/views/tanent_dashboard.dart';

abstract class _C {
  static const scaffold  = Color(0xFFF4F6FB);
  static const card      = Color(0xFFFFFFFF);
  static const border    = Color(0xFFE4E9F0);
  static const textHead  = Color(0xFF0F172A);
  static const textSub   = Color(0xFF64748B);
  static const shadowA   = Color(0x0A000000);
  static const shadowB   = Color(0x14000000);

  static const blue      = Color(0xFF3B82F6);
  static const blueSoft  = Color(0xFFEFF6FF);
  static const purple    = Color(0xFF6366F1);
  static const purpleSoft= Color(0xFFF0F0FF);
  static const amber     = Color(0xFFF59E0B);
  static const amberSoft = Color(0xFFFFFBEB);
  static const green     = Color(0xFF10B981);
  static const greenSoft = Color(0xFFECFDF5);
  static const red       = Color(0xFFEF4444);
  static const redSoft   = Color(0xFFFEE2E2);
}

// ════════════════════════════════════════════════════════
// DASHBOARD SCREEN
// ════════════════════════════════════════════════════════

class CommonDashboardScreen extends StatefulWidget {
  const CommonDashboardScreen({super.key});

  @override
  State<CommonDashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<CommonDashboardScreen>
    with TickerProviderStateMixin {
  late final AnimationController _headerCtrl;
  late final AnimationController _cardsCtrl;
  late final Animation<double>   _headerFade;
  late final Animation<Offset>   _headerSlide;
  late final Animation<double>   _cardsFade;
  late final Animation<double>   _cardsScale;

  @override
  void initState() {
    super.initState();

    _headerCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 550));
    _cardsCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 650));

    _headerFade  = CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOut);
    _headerSlide = Tween<Offset>(
            begin: const Offset(0, -0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOutCubic));
    _cardsFade  = CurvedAnimation(parent: _cardsCtrl, curve: Curves.easeOut);
    _cardsScale = Tween<double>(begin: 0.9, end: 1.0).animate(
        CurvedAnimation(parent: _cardsCtrl, curve: Curves.easeOutBack));

    Future.delayed(const Duration(milliseconds: 80),  () => _headerCtrl.forward());
    Future.delayed(const Duration(milliseconds: 260), () => _cardsCtrl.forward());
  }

  @override
  void dispose() {
    _headerCtrl.dispose();
    _cardsCtrl.dispose();
    super.dispose();
  }

  // ── Navigation helpers ─────────────────────────────────
  // Replace the body of each with your real screen navigation.

  void _goEmployee() {
    HapticFeedback.lightImpact();
     Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const EmployeeDashboardScreen(id: '',)),
    );
  }

  void _goManager() {
    HapticFeedback.lightImpact();
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ManagerDashboardScreen(id: '',)),
    );
  }

  void _goAdmin() {
    HapticFeedback.lightImpact();
     Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const TenantDashboardScreen(id:'')),
    );
  }

  void _goSuperAdmin() {
    HapticFeedback.lightImpact();
     Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SuperAdminDashboard(id:'')),
    );
  }

  void _logout() {
    HapticFeedback.mediumImpact();
     Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  // ──────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.scaffold,
      body: SafeArea(
        child: Column(
          children: [

            // ── Header ──────────────────────────────────
            SlideTransition(
              position: _headerSlide,
              child: FadeTransition(
                opacity: _headerFade,
                child: const _Header(),
              ),
            ),

            // ── Cards + Logout ───────────────────────────
            Expanded(
              child: FadeTransition(
                opacity: _cardsFade,
                child: ScaleTransition(
                  scale: _cardsScale,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                    child: Column(
                      children: [

                        // Row 1
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                child: _RoleCard(
                                  title: 'Employee',
                                  count: '154 Active',
                                  info: 'Activity (last 24h)',
                                  icon: Icons.badge_outlined,
                                  accent: _C.blue,
                                  accentSoft: _C.blueSoft,
                                  gradientColors: const [
                                    Color(0xFFEFF6FF),
                                    Color(0xFFDBEAFE),
                                  ],
                                  visual: _LineChart(color: _C.blue),
                                  onTap: _goEmployee,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _RoleCard(
                                  title: 'Manager',
                                  count: '12 Active',
                                  info: 'Pending Approvals',
                                  icon: Icons.groups_2_outlined,
                                  accent: _C.purple,
                                  accentSoft: _C.purpleSoft,
                                  gradientColors: const [
                                    Color(0xFFF0F0FF),
                                    Color(0xFFE0E7FF),
                                  ],
                                  visual: _DonutChart(color: _C.purple),
                                  onTap: _goManager,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Row 2
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                child: _RoleCard(
                                  title: 'Admin',
                                  count: '8 Registered',
                                  info: 'Subscription Status',
                                  icon: Icons.apartment_outlined,
                                  accent: _C.amber,
                                  accentSoft: _C.amberSoft,
                                  gradientColors: const [
                                    Color(0xFFFFFBEB),
                                    Color(0xFFFEF3C7),
                                  ],
                                  visual: _ProgressBar(color: _C.green),
                                  onTap: _goAdmin,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _RoleCard(
                                  title: 'Super Admin',
                                  count: '3 Registered',
                                  info: 'System Health',
                                  icon: Icons.verified_user_outlined,
                                  accent: _C.purple,
                                  accentSoft: const Color(0xFFF5F3FF),
                                  gradientColors: const [
                                    Color(0xFFF5F3FF),
                                    Color(0xFFEDE9FE),
                                  ],
                                  visual: _ProgressBar(color: _C.green),
                                  onTap: _goSuperAdmin,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // ── Logout Button ──────────────────
                        _LogoutButton(onTap: _logout),

                      ],
                    ),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// HEADER
// ════════════════════════════════════════════════════════

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: const BoxDecoration(
        color: _C.scaffold,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: _C.blue.withOpacity(0.32),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(Icons.verified_user_rounded,
                color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),

          // Title + subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dashboard',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: _C.textHead,
                    letterSpacing: -0.6,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'TrackForce SaaS  ·  Real-time Overview',
                  style: TextStyle(
                    fontSize: 11,
                    color: _C.textSub,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Live badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: _C.greenSoft,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _C.green.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                      color: _C.green, shape: BoxShape.circle),
                ),
                const SizedBox(width: 5),
                const Text(
                  'LIVE',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF065F46),
                    letterSpacing: 0.8,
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

// ════════════════════════════════════════════════════════
// ROLE CARD
// ════════════════════════════════════════════════════════

class _RoleCard extends StatefulWidget {
  final String title;
  final String count;
  final String info;
  final IconData icon;
  final Color accent;
  final Color accentSoft;
  final List<Color> gradientColors;
  final Widget visual;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.count,
    required this.info,
    required this.icon,
    required this.accent,
    required this.accentSoft,
    required this.gradientColors,
    required this.visual,
    required this.onTap,
  });

  @override
  State<_RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<_RoleCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _scale = Tween(begin: 1.0, end: 0.94)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => _ctrl.forward(),
      onTapCancel: () => _ctrl.reverse(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: widget.accent.withOpacity(0.14)),
            boxShadow: [
              BoxShadow(
                color: widget.accent.withOpacity(0.10),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
              const BoxShadow(
                color: _C.shadowA,
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [

              // Title + icon row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: _C.textHead,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          widget.count,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: widget.accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: widget.accent.withOpacity(0.2)),
                      boxShadow: [
                        BoxShadow(
                          color: widget.accent.withOpacity(0.10),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(widget.icon, color: widget.accent, size: 17),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Visual (chart / progress)
              SizedBox(height: 52, child: widget.visual),

              const SizedBox(height: 10),

              // Info row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.info,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: _C.textSub,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded,
                      size: 9, color: widget.accent.withOpacity(0.55)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// VISUAL WIDGETS
// ════════════════════════════════════════════════════════

class _LineChart extends StatelessWidget {
  final Color color;
  const _LineChart({required this.color});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _LinePainter(color), size: Size.infinite);
}

class _LinePainter extends CustomPainter {
  final Color color;
  const _LinePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    const pts = [0.65, 0.40, 0.60, 0.28, 0.52, 0.18, 0.48, 0.32, 0.55, 0.22];

    final stroke = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()
      ..shader = LinearGradient(
        colors: [color.withOpacity(0.20), color.withOpacity(0.0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path     = Path();
    final fillPath = Path();
    final step     = size.width / (pts.length - 1);

    for (int i = 0; i < pts.length; i++) {
      final x = i * step;
      final y = size.height * pts[i];
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, y);
      } else {
        final px = (i - 1) * step, py = size.height * pts[i - 1];
        final c1x = px + step * 0.4, c2x = x - step * 0.4;
        path.cubicTo(c1x, py, c2x, y, x, y);
        fillPath.cubicTo(c1x, py, c2x, y, x, y);
      }
    }
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(_LinePainter o) => o.color != color;
}

class _DonutChart extends StatelessWidget {
  final Color color;
  const _DonutChart({required this.color});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _DonutPainter(color), size: Size.infinite);
}

class _DonutPainter extends CustomPainter {
  final Color color;
  const _DonutPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r  = (size.height / 2) - 4;

    final bg = Paint()
      ..color = color.withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    final fg1 = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final fg2 = Paint()
      ..color = color.withOpacity(0.32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: Offset(cx, cy), radius: r);
    canvas.drawCircle(Offset(cx, cy), r, bg);
    canvas.drawArc(rect, -1.5708, 3.98, false, fg1);
    canvas.drawArc(rect, 2.47, 1.57, false, fg2);
  }

  @override
  bool shouldRepaint(_DonutPainter o) => o.color != color;
}

class _ProgressBar extends StatelessWidget {
  final Color color;
  const _ProgressBar({required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.check_circle_rounded, color: color, size: 13),
            const SizedBox(width: 4),
            Text(
              'All systems normal',
              style: TextStyle(
                  fontSize: 9, fontWeight: FontWeight.w700, color: color),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: 0.88,
            backgroundColor: color.withOpacity(0.12),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════
// LOGOUT BUTTON  (compact height)
// ════════════════════════════════════════════════════════

class _LogoutButton extends StatefulWidget {
  final VoidCallback onTap;
  const _LogoutButton({required this.onTap});

  @override
  State<_LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<_LogoutButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          height: 44,   // ← compact height
          decoration: BoxDecoration(
            color: _pressed ? const Color(0xFFDC2626) : _C.red,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: _C.red.withOpacity(_pressed ? 0.25 : 0.32),
                blurRadius: _pressed ? 10 : 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: Colors.white, size: 16),
              SizedBox(width: 8),
              Text(
                'Logout',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}