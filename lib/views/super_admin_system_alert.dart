import 'package:flutter/material.dart';

void main() => runApp(const NotificationsApp());

class NotificationsApp extends StatelessWidget {
  const NotificationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Notifications',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F6EF7)),
        useMaterial3: true,
      ),
      home: const GlobalNotificationsScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// DATA
// ─────────────────────────────────────────────
class BroadcastItem {
  final String title;
  final String tag;
  final Color tagColor;
  final Color tagBg;
  final String description;
  final String to;
  final String status;
  final Color statusColor;
  final String date;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const BroadcastItem({
    required this.title,
    required this.tag,
    required this.tagColor,
    required this.tagBg,
    required this.description,
    required this.to,
    required this.status,
    required this.statusColor,
    required this.date,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });
}

const List<BroadcastItem> broadcasts = [
  BroadcastItem(
    title: 'System Performance Degradation',
    tag: 'CRITICAL',
    tagColor: Color(0xFFFF3B30),
    tagBg: Color(0xFFFFEEED),
    description:
        'We are currently investigating reports of increased latency across the tracking APIs. Engineering teams are actively working to resolve the incident and restore normal performance levels.',
    to: 'GLOBAL',
    status: 'INVESTIGATING',
    statusColor: Color(0xFF34C759),
    date: '1/4/2026',
    icon: Icons.warning_amber_rounded,
    iconColor: Color(0xFFFF3B30),
    iconBg: Color(0xFFFFEEED),
  ),
  BroadcastItem(
    title: 'Scheduled Database Upgrade',
    tag: 'MAINTENANCE',
    tagColor: Color(0xFFFF9500),
    tagBg: Color(0xFFFFF3E0),
    description:
        'Routine maintenance and database indexing optimization will be performed this weekend to improve overall query response times. Brief service interruptions (less than 5 minutes) may occur.',
    to: 'ALL REGIONS',
    status: 'SCHEDULED',
    statusColor: Color(0xFF34C759),
    date: '30/3/2026',
    icon: Icons.access_time_rounded,
    iconColor: Color(0xFFFF9500),
    iconBg: Color(0xFFFFF3E0),
  ),
  BroadcastItem(
    title: 'Introducing Advanced Geofencing V2',
    tag: 'ANNOUNCEMENT',
    tagColor: Color(0xFF4F6EF7),
    tagBg: Color(0xFFEEF1FF),
    description:
        'We are excited to roll out the highly requested Advanced Geofencing V2! This update brings polygon mapping, tighter integration with the mobile app, and real-time alerts.',
    to: 'PREMIUM TIERS',
    status: 'DELIVERED',
    statusColor: Color(0xFF34C759),
    date: '27/3/2026',
    icon: Icons.bolt_rounded,
    iconColor: Color(0xFF4F6EF7),
    iconBg: Color(0xFFEEF1FF),
  ),
];

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────
class GlobalNotificationsScreen extends StatefulWidget {
  const GlobalNotificationsScreen({super.key});

  @override
  State<GlobalNotificationsScreen> createState() =>
      _GlobalNotificationsScreenState();
}

class _GlobalNotificationsScreenState
    extends State<GlobalNotificationsScreen> {
  int _filterIndex = 0;
  final List<String> _filters = ['ALL', 'CRITICAL', 'ALERTS'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.notifications_outlined,
                                size: 22, color: Color(0xFF4F6EF7)),
                            SizedBox(width: 8),
                            Text(
                              'Global Notifications',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1A1D2E),
                                letterSpacing: -0.3,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Broadcast platform alerts, announcements,\nand maintenance logs to all organizations.',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF8A8FA8),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Broadcast Alert Button (full width) ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.send_outlined,
                      size: 16, color: Colors.white),
                  label: const Text(
                    'Broadcast Alert',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F6EF7),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Stats Row (horizontal scroll) ──
            SizedBox(
              height: 76,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                children: const [
                  _StatTile(
                    icon: Icons.send_outlined,
                    iconColor: Color(0xFF4F6EF7),
                    label: 'TOTAL BROADCASTS',
                    value: '42',
                  ),
                  SizedBox(width: 10),
                  _StatTile(
                    icon: Icons.people_outline,
                    iconColor: Color(0xFF4F6EF7),
                    label: 'TOTAL RECIPIENTS',
                    value: '14.2k',
                  ),
                  SizedBox(width: 10),
                  _StatTile(
                    icon: Icons.check_circle_outline,
                    iconColor: Color(0xFF34C759),
                    label: 'DELIVERY RATE',
                    value: '99.8%',
                  ),
                  SizedBox(width: 10),
                  _StatTile(
                    icon: Icons.calendar_today_outlined,
                    iconColor: Color(0xFFFF9500),
                    label: 'SCHEDULED',
                    value: '3',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Filter Row + Search ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // BROADCAST HISTORY label + filter chips
                  Row(
                    children: [
                      const Text(
                        'BROADCAST HISTORY',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1D2E),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(width: 10),
                      ...List.generate(_filters.length, (i) {
                        final sel = _filterIndex == i;
                        return GestureDetector(
                          onTap: () => setState(() => _filterIndex = i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: sel
                                  ? const Color(0xFF1A1D2E)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: sel
                                    ? const Color(0xFF1A1D2E)
                                    : const Color(0xFFDDE1EF),
                              ),
                            ),
                            child: Text(
                              _filters[i],
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: sel
                                    ? Colors.white
                                    : const Color(0xFF8A8FA8),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Search bar
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFEEF0F8)),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Search broadcasts...',
                        hintStyle: TextStyle(
                            fontSize: 12.5, color: Color(0xFFB0B5C8)),
                        prefixIcon: Icon(Icons.search,
                            size: 17, color: Color(0xFFB0B5C8)),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 11),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Broadcast List ──
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                children: [
                  ...broadcasts.map((b) => _BroadcastCard(item: b)).toList(),

                  const SizedBox(height: 20),

                  // ── Footer info ──
                  Column(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFDDE1EF)),
                        ),
                        child: const Icon(Icons.info_outline,
                            size: 16, color: Color(0xFFB0B5C8)),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'VIEWING LAST 10 BROADCASTS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1D2E),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Only the most recent alerts are shown in quick view.\nVisit logs for more details.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF8A8FA8),
                            height: 1.5),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 28, vertical: 12),
                          side: const BorderSide(color: Color(0xFFDDE1EF)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text(
                          'LOAD MORE LOGS',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1D2E),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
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

// ─────────────────────────────────────────────
// STAT TILE (horizontal scroll cards)
// ─────────────────────────────────────────────
class _StatTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 15, color: iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 7.5,
                        color: Color(0xFF8A8FA8),
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1D2E))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// BROADCAST CARD
// ─────────────────────────────────────────────
class _BroadcastCard extends StatelessWidget {
  final BroadcastItem item;
  const _BroadcastCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 3)),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Row 1: Icon + Title + Tag + Date + Actions ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: item.iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.icon, color: item.iconColor, size: 19),
              ),
              const SizedBox(width: 10),

              // Title + tag
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title + tag in a Wrap to avoid overflow
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1D2E),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: item.tagBg,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            item.tag,
                            style: TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w800,
                              color: item.tagColor,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Actions column
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item.date,
                    style: const TextStyle(
                        fontSize: 10.5, color: Color(0xFFB0B5C8)),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _IconBtn(icon: Icons.open_in_new, size: 14),
                      const SizedBox(width: 6),
                      _IconBtn(icon: Icons.delete_outline, size: 14),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Description ──
          Text(
            item.description,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7080),
              height: 1.5,
            ),
          ),

          const SizedBox(height: 10),

          // ── Footer: TO + Status ──
          Row(
            children: [
              const Icon(Icons.person_outline,
                  size: 13, color: Color(0xFFB0B5C8)),
              const SizedBox(width: 4),
              Text(
                'TO: ${item.to}',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFB0B5C8),
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 14),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: item.statusColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                item.status,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: item.statusColor,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final double size;
  const _IconBtn({required this.icon, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F8),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Icon(icon, size: size, color: const Color(0xFFB0B5C8)),
    );
  }
}