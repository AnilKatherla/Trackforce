import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const SubscriptionsApp());
}

// ════════════════════════════════════════════════════════════════════════════════
// THEME — same as dashboard
// ════════════════════════════════════════════════════════════════════════════════
const Color cAccent      = Color(0xFF6C63FF);
const Color cBlue        = Color(0xFF3B82F6);
const Color cGreen       = Color(0xFF27AE60);
const Color cTeal        = Color(0xFF0D9488);
const Color cPageBg      = Color(0xFFF4F6FA);
const Color cCardBg      = Color(0xFFFFFFFF);
const Color cTextPrimary = Color(0xFF1C1C2E);
const Color cTextSub     = Color(0xFF8A93A2);
const Color cDivider     = Color(0xFFEEEFF3);
const Color cSidebarBg   = Color(0xFFFFFFFF);
const Color cSidebarItem = Color(0xFF6B7280);
const Color cPrimary     = Color(0xFFE8385A);

// ════════════════════════════════════════════════════════════════════════════════
// LOGO PAINTER — double chevron »» purple + blue
// ════════════════════════════════════════════════════════════════════════════════
class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w * 0.30;

    void drawChevron(double offsetX, Color color) {
      final paint = Paint()..color = color..style = PaintingStyle.fill;
      final top = Path();
      top.moveTo(offsetX, h * 0.08);
      top.lineTo(offsetX + cx, h * 0.08);
      top.lineTo(offsetX + cx + w * 0.28, h * 0.50);
      top.lineTo(offsetX + w * 0.28, h * 0.50);
      top.close();
      canvas.drawPath(top, paint);
      final bot = Path();
      bot.moveTo(offsetX + w * 0.28, h * 0.50);
      bot.lineTo(offsetX + cx + w * 0.28, h * 0.50);
      bot.lineTo(offsetX + cx, h * 0.92);
      bot.lineTo(offsetX, h * 0.92);
      bot.close();
      canvas.drawPath(bot, paint);
    }

    drawChevron(0, const Color(0xFF8B5CF6));
    drawChevron(w * 0.32, const Color(0xFF3B82F6));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => false;
}

class _TFLogoWithName extends StatelessWidget {
  final double logoSize;
  final double fontSize;
  const _TFLogoWithName({this.logoSize = 28, this.fontSize = 15});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: logoSize,
          height: logoSize,
          child: CustomPaint(painter: _LogoPainter()),
        ),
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
// APP
// ════════════════════════════════════════════════════════════════════════════════
class SubscriptionsApp extends StatelessWidget {
  const SubscriptionsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Subscriptions',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cPageBg,
        fontFamily: 'Roboto',
      ),
      home: const SubscriptionsScreen(),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// MOCK DATA
// ════════════════════════════════════════════════════════════════════════════════
const _kStats = [
  {'label': 'TOTAL MRR',      'value': '\$648',  'change': '+12%',  'icon': Icons.credit_card_outlined,    'iconColor': Color(0xFF6C63FF)},
  {'label': 'TOTAL TENANTS',  'value': '2',      'change': '',      'icon': Icons.business_center_outlined,'iconColor': Color(0xFF6C63FF)},
  {'label': 'ACTIVE SUBS',    'value': '2',      'change': '',      'icon': Icons.people_outline_rounded,  'iconColor': Color(0xFFEC4899)},
  {'label': 'AVG. RETENTION', 'value': '98.5%',  'change': '+0.4%', 'icon': Icons.settings_outlined,      'iconColor': Color(0xFF0D9488)},
];

final _kPlans = [
  {
    'name':        'Premium',
    'desc':        'Best for growing businesses with multiple teams.',
    'price':       '\$149',
    'period':      '/month',
    'icon':        Icons.shield_outlined,
    'iconBg':      const Color(0xFFEEEDFF),
    'iconColor':   cAccent,
    'popular':     true,
    'accentColor': cAccent,
    'features': [
      'Up to 50 Employees',
      'Real-time Tracking',
      'Advanced Analytics',
      'Priority Support',
      'Geo-fencing',
    ],
  },
  {
    'name':        'Basic',
    'desc':        'Ideal for small startups or local agencies.',
    'price':       '\$49',
    'period':      '/month',
    'icon':        Icons.bolt_outlined,
    'iconBg':      const Color(0xFFEEEDFF),
    'iconColor':   cAccent,
    'popular':     false,
    'accentColor': cAccent,
    'features': [
      'Up to 10 Employees',
      'Basic GPS Tracking',
      'Daily Reports',
      'Email Support',
    ],
  },
  {
    'name':        'Enterprise',
    'desc':        'Full-featured solution for large organizations.',
    'price':       '\$499',
    'period':      '/month',
    'icon':        Icons.workspace_premium_outlined,
    'iconBg':      const Color(0xFFEEEDFF),
    'iconColor':   cAccent,
    'popular':     false,
    'accentColor': cAccent,
    'features': [
      'Unlimited Employees',
      'White-labeling',
      'API Access',
      'Dedicated Manager',
      'Custom Integration',
    ],
  },
];



// ignore: unused_element
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavItem({required this.icon, required this.label, required this.onTap, required this.active});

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
          border: active ? Border.all(color: cTextPrimary) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: active ? Colors.white : cSidebarItem, size: 19),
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
// SUBSCRIPTIONS SCREEN
// ════════════════════════════════════════════════════════════════════════════════
class SubscriptionsScreen extends StatelessWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cPageBg,
      // drawer: const _AppDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Stats Row ─────────────────────────────────────────────
                    _StatsRow(),
                    const SizedBox(height: 22),

                    // ── Page Header ───────────────────────────────────────────
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Subscription Plans',
                                  style: TextStyle(
                                      color: cTextPrimary,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -0.4)),
                              SizedBox(height: 4),
                              Text(
                                'Manage platform pricing, feature limits, and subscription tiers.',
                                style: TextStyle(color: cTextSub, fontSize: 12.5),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Create New Plan button
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: cBlue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.add, color: Colors.white, size: 16),
                                SizedBox(width: 5),
                                Text('Create New Plan',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // ── Plan Cards ────────────────────────────────────────────
                    ..._kPlans.map((plan) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _PlanCard(plan: plan),
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Top App Bar ───────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      color: cCardBg,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          // Builder(
          //   // builder: (ctx) => IconButton(
          //   //   // icon: const Icon(Icons.menu_rounded, color: cTextPrimary, size: 24),
          //   //   onPressed: () => Scaffold.of(ctx).openDrawer(),
          //   // ),
          // ),
          const SizedBox(width: 2),
          _TFLogoWithName(logoSize: 26, fontSize: 15),
          const Spacer(),
          // Notification bell
          Stack(
            clipBehavior: Clip.none,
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
          // Avatar
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: CircleAvatar(
              radius: 15,
              backgroundColor: cAccent,
              child: const Text('S',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Stats Row ─────────────────────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: _kStats.map((s) {
          final bool hasChange = (s['change'] as String).isNotEmpty;
          return Container(
            width: 155,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: cCardBg,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2)),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Icon box
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: (s['iconColor'] as Color).withOpacity(0.10),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(s['icon'] as IconData,
                      color: s['iconColor'] as Color, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(s['label'] as String,
                                style: const TextStyle(
                                    color: cTextSub,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5)),
                          ),
                          if (hasChange)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 2),
                              decoration: BoxDecoration(
                                color: cGreen.withOpacity(0.10),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(s['change'] as String,
                                  style: const TextStyle(
                                      color: cGreen,
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w700)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(s['value'] as String,
                          style: const TextStyle(
                              color: cTextPrimary,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              height: 1.1)),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Plan Card ─────────────────────────────────────────────────────────────────
class _PlanCard extends StatelessWidget {
  final Map<String, dynamic> plan;
  const _PlanCard({required this.plan});

  @override
  Widget build(BuildContext context) {
    final bool isPopular   = plan['popular'] as bool;
    final Color accent     = plan['accentColor'] as Color;
    final List<String> features = List<String>.from(plan['features'] as List);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ── Card Body ──────────────────────────────────────────────────────
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cCardBg,
            borderRadius: BorderRadius.circular(18),
            border: isPopular
                ? Border.all(color: accent, width: 1.8)
                : Border.all(color: cDivider, width: 1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(isPopular ? 0.07 : 0.03),
                  blurRadius: isPopular ? 16 : 8,
                  offset: const Offset(0, 3)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Space for "MOST POPULAR" badge if popular
              if (isPopular) const SizedBox(height: 8),

              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: plan['iconBg'] as Color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(plan['icon'] as IconData,
                    color: plan['iconColor'] as Color, size: 24),
              ),
              const SizedBox(height: 14),

              // Plan name
              Text(plan['name'] as String,
                  style: const TextStyle(
                      color: cTextPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 5),

              // Description
              Text(plan['desc'] as String,
                  style: const TextStyle(color: cTextSub, fontSize: 12.5, height: 1.4)),
              const SizedBox(height: 16),

              // Price
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(plan['price'] as String,
                      style: TextStyle(
                          color: cTextPrimary,
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1)),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6, left: 3),
                    child: Text(plan['period'] as String,
                        style: const TextStyle(
                            color: cTextSub,
                            fontSize: 13,
                            fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Features list
              ...features.map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: cGreen.withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check_rounded,
                              color: cGreen, size: 13),
                        ),
                        const SizedBox(width: 10),
                        Text(f,
                            style: const TextStyle(
                                color: cTextPrimary,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  )),
              const SizedBox(height: 20),

              // Manage Tier button
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: isPopular ? accent : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: isPopular
                        ? null
                        : Border.all(color: cDivider, width: 1.2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'MANAGE TIER',
                        style: TextStyle(
                          color: isPopular ? Colors.white : cTextSub,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(Icons.arrow_forward_rounded,
                          color: isPopular ? Colors.white : cTextSub, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── MOST POPULAR badge ─────────────────────────────────────────────
        if (isPopular)
          Positioned(
            top: -13,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                        color: accent.withOpacity(0.35),
                        blurRadius: 8,
                        offset: const Offset(0, 3)),
                  ],
                ),
                child: const Text(
                  'MOST POPULAR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// helper color for green badge
