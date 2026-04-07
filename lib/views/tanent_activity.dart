import 'package:flutter/material.dart';

void main() => runApp(const ActivityTimelineApp());

class ActivityTimelineApp extends StatelessWidget {
  const ActivityTimelineApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity Timeline',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF0F4F8),
        useMaterial3: true,
      ),
      home: const ActivityTimelineScreen(),
    );
  }
}

// ── Model ─────────────────────────────────────────────────────────────────────

class _Activity {
  final String actor;
  final String badge;
  final Color badgeColor;
  final String time;
  final String target;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const _Activity({
    required this.actor,
    required this.badge,
    required this.badgeColor,
    required this.time,
    required this.target,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });
}

const _kData = [
  _Activity(
    actor: 'John Doel',
    badge: 'Logged In',
    badgeColor: Color(0xFF6366F1),
    time: '2 MINUTES AGO',
    target: 'Mobile App',
    icon: Icons.login_rounded,
    iconColor: Color(0xFF6366F1),
    iconBg: Color(0xFFEEF2FF),
  ),
  _Activity(
    actor: 'Jane Smith',
    badge: 'Completed Visit',
    badgeColor: Color(0xFF10B981),
    time: '15 MINUTES AGO',
    target: 'Apple Store NYC',
    icon: Icons.check_circle_outline_rounded,
    iconColor: Color(0xFF10B981),
    iconBg: Color(0xFFECFDF5),
  ),
  _Activity(
    actor: 'Mike Ross',
    badge: 'Tracking Started',
    badgeColor: Color(0xFF3B82F6),
    time: '45 MINUTES AGO',
    target: 'Brooklyn Sector',
    icon: Icons.location_on_outlined,
    iconColor: Color(0xFF3B82F6),
    iconBg: Color(0xFFEFF6FF),
  ),
  _Activity(
    actor: 'Sarah Connor',
    badge: 'Failed Login',
    badgeColor: Color(0xFFEF4444),
    time: '1 HOUR AGO',
    target: 'Unidentified Device',
    icon: Icons.warning_amber_rounded,
    iconColor: Color(0xFFEF4444),
    iconBg: Color(0xFFFEF2F2),
  ),
  _Activity(
    actor: 'System',
    badge: 'Report Generated',
    badgeColor: Color(0xFF8B5CF6),
    time: '3 HOURS AGO',
    target: 'Monthly Revenue',
    icon: Icons.description_outlined,
    iconColor: Color(0xFF8B5CF6),
    iconBg: Color(0xFFF5F3FF),
  ),
];

const _kMore = [
  _Activity(
    actor: 'Alex Turner',
    badge: 'Completed Visit',
    badgeColor: Color(0xFF10B981),
    time: '4 HOURS AGO',
    target: 'Tech Hub Queens',
    icon: Icons.check_circle_outline_rounded,
    iconColor: Color(0xFF10B981),
    iconBg: Color(0xFFECFDF5),
  ),
  _Activity(
    actor: 'System',
    badge: 'Report Generated',
    badgeColor: Color(0xFF8B5CF6),
    time: '5 HOURS AGO',
    target: 'Weekly Summary',
    icon: Icons.description_outlined,
    iconColor: Color(0xFF8B5CF6),
    iconBg: Color(0xFFF5F3FF),
  ),
];

// ── Screen ────────────────────────────────────────────────────────────────────

class ActivityTimelineScreen extends StatefulWidget {
  const ActivityTimelineScreen({super.key});
  @override
  State<ActivityTimelineScreen> createState() => _ScreenState();
}

class _ScreenState extends State<ActivityTimelineScreen> {
  late List<_Activity> _items;
  bool _allLoaded = false;

  @override
  void initState() {
    super.initState();
    _items = List.from(_kData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 28, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page header
              const Text(
                'Activity Timeline',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Real-time audit log of all system and field activities.',
                style: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
              ),

              const SizedBox(height: 20),

              // White card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Live Stream row
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                      child: Row(
                        children: [
                          const Icon(Icons.access_time_outlined,
                              size: 16, color: Color(0xFF6366F1)),
                          const SizedBox(width: 7),
                          const Text(
                            'Live Stream',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Color(0xFF10B981),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Timeline items
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: List.generate(_items.length, (i) {
                          return _TimelineTile(
                            activity: _items[i],
                            isLast: i == _items.length - 1,
                          );
                        }),
                      ),
                    ),

                    const Divider(
                        height: 1, color: Color(0xFFF1F5F9), thickness: 1),

                    // Load More / All loaded
                    InkWell(
                      onTap: _allLoaded
                          ? null
                          : () => setState(() {
                                _items.addAll(_kMore);
                                _allLoaded = true;
                              }),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            _allLoaded
                                ? 'All activity loaded'
                                : 'Load More Activity',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: _allLoaded
                                  ? const Color(0xFFCBD5E1)
                                  : const Color(0xFF64748B),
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
        ),
      ),
    );
  }
}

// ── Single timeline tile ──────────────────────────────────────────────────────

class _TimelineTile extends StatelessWidget {
  final _Activity activity;
  final bool isLast;

  const _TimelineTile({required this.activity, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left — icon + vertical connector
          SizedBox(
            width: 40,
            child: Column(
              children: [
                const SizedBox(height: 2),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: activity.iconBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(activity.icon,
                      size: 17, color: activity.iconColor),
                ),
                if (!isLast)
                  Expanded(
                    child: Center(
                      child: Container(
                        width: 1.5,
                        margin: const EdgeInsets.only(top: 3),
                        color: const Color(0xFFE2E8F0),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Right — text
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 2, bottom: isLast ? 14 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    activity.actor,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 5),

                  // Badge + time — Wrap prevents overflow on small screens
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 3),
                        decoration: BoxDecoration(
                          color: activity.badgeColor.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          activity.badge,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: activity.badgeColor,
                          ),
                        ),
                      ),
                      Text(
                        activity.time,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFB0BEC5),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  // Target line
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF64748B),
                          height: 1.4),
                      children: [
                        const TextSpan(text: 'Target: '),
                        TextSpan(
                          text: activity.target,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF334155),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}