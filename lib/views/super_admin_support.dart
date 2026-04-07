import 'package:flutter/material.dart';

void main() => runApp(const IssuesApp());

class IssuesApp extends StatelessWidget {
  const IssuesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Issues Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F6EF7)),
        useMaterial3: true,
      ),
      home: const IssuesManagementScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// DATA
// ─────────────────────────────────────────────
class IssueItem {
  final String title;
  final String tag;
  final Color tagColor;
  final Color tagBg;
  final String from;
  final String date;
  final String status;
  final Color statusColor;
  final String id;

  const IssueItem({
    required this.title,
    required this.tag,
    required this.tagColor,
    required this.tagBg,
    required this.from,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.id,
  });
}

const List<IssueItem> issues = [
  IssueItem(
    title: 'Server Latency',
    tag: 'CRITICAL',
    tagColor: Color(0xFFFF3B30),
    tagBg: Color(0xFFFFEEED),
    from: 'Global Tech',
    date: '13/3/2024',
    status: 'In Progress',
    statusColor: Color(0xFF4F6EF7),
    id: '#3',
  ),
  IssueItem(
    title: 'Login Failure on Mobile',
    tag: 'HIGH',
    tagColor: Color(0xFFFF9500),
    tagBg: Color(0xFFFFF3E0),
    from: 'ReatchAll',
    date: '12/3/2024',
    status: 'Open',
    statusColor: Color(0xFFFF9500),
    id: '#2',
  ),
  IssueItem(
    title: 'Invoice Export Bug',
    tag: 'MEDIUM',
    tagColor: Color(0xFF6B5CE7),
    tagBg: Color(0xFFEEEBFF),
    from: 'Tech Mahindra',
    date: '10/3/2024',
    status: 'Resolved',
    statusColor: Color(0xFF34C759),
    id: '#1',
  ),
];

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────
class IssuesManagementScreen extends StatefulWidget {
  const IssuesManagementScreen({super.key});

  @override
  State<IssuesManagementScreen> createState() =>
      _IssuesManagementScreenState();
}

class _IssuesManagementScreenState extends State<IssuesManagementScreen> {
  int _filterIndex = 0;
  int? _expandedIndex;
  final List<String> _filters = ['ALL', 'OPEN', 'IN PROGRESS', 'RESOLVED'];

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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Issues Management',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1D2E),
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Track and resolve concerns raised by your tenants',
                    style: TextStyle(fontSize: 12, color: Color(0xFF8A8FA8)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Report New Issue button ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add_circle_outline,
                      size: 17, color: Colors.white),
                  label: const Text(
                    'REPORT NEW ISSUE',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      letterSpacing: 0.6,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F6EF7),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13)),
                    elevation: 0,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Stats Grid 2x2 ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.5,
                children: const [
                  _StatCard(
                    label: 'OPEN ISSUES',
                    value: '0',
                    valueColor: Color(0xFFFF9500),
                    accentColor: Color(0xFFFF9500),
                    icon: Icons.error_outline,
                  ),
                  _StatCard(
                    label: 'IN PROGRESS',
                    value: '1',
                    valueColor: Color(0xFF4F6EF7),
                    accentColor: Color(0xFF4F6EF7),
                    icon: Icons.show_chart_outlined,
                  ),
                  _StatCard(
                    label: 'RESOLVED TODAY',
                    value: '0',
                    valueColor: Color(0xFF34C759),
                    accentColor: Color(0xFF34C759),
                    icon: Icons.check_circle_outline,
                  ),
                  _StatCard(
                    label: 'ESCALATED CASES',
                    value: '0',
                    valueColor: Color(0xFF6B5CE7),
                    accentColor: Color(0xFF6B5CE7),
                    icon: Icons.info_outline,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Filter chips + Search ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [
                  // Filter row
                  Row(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(_filters.length, (i) {
                              final sel = _filterIndex == i;
                              return GestureDetector(
                                onTap: () =>
                                    setState(() => _filterIndex = i),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 160),
                                  margin: const EdgeInsets.only(right: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: sel
                                        ? const Color(0xFF4F6EF7)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(9),
                                    border: Border.all(
                                      color: sel
                                          ? const Color(0xFF4F6EF7)
                                          : const Color(0xFFDDE1EF),
                                    ),
                                  ),
                                  child: Text(
                                    _filters[i],
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                      color: sel
                                          ? Colors.white
                                          : const Color(0xFF8A8FA8),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Filter icon
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(color: const Color(0xFFDDE1EF)),
                        ),
                        child: const Icon(Icons.tune,
                            size: 17, color: Color(0xFF8A8FA8)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Search bar
                  Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFEEF0F8)),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Search issues...',
                        hintStyle: TextStyle(
                            fontSize: 13, color: Color(0xFFB0B5C8)),
                        prefixIcon: Icon(Icons.search,
                            size: 18, color: Color(0xFFB0B5C8)),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Issues List ──
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
                itemCount: issues.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final issue = issues[index];
                  final isExpanded = _expandedIndex == index;
                  return _IssueCard(
                    issue: issue,
                    expanded: isExpanded,
                    onTap: () => setState(() =>
                        _expandedIndex = isExpanded ? null : index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// STAT CARD
// ─────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final Color accentColor;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.accentColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 15, color: accentColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF8A8FA8),
                    letterSpacing: 0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: valueColor,
                    height: 1.1,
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

// ─────────────────────────────────────────────
// ISSUE CARD (expandable)
// ─────────────────────────────────────────────
class _IssueCard extends StatelessWidget {
  final IssueItem issue;
  final bool expanded;
  final VoidCallback onTap;

  const _IssueCard({
    required this.issue,
    required this.expanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(
            color: expanded
                ? issue.statusColor.withOpacity(0.3)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Main row ──
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon badge
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF1FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.chat_bubble_outline,
                      size: 18, color: Color(0xFF4F6EF7)),
                ),
                const SizedBox(width: 12),

                // Title + tag + meta
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title + CRITICAL tag in Wrap
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          Text(
                            issue.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1D2E),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(
                              color: issue.tagBg,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              issue.tag,
                              style: TextStyle(
                                fontSize: 8.5,
                                fontWeight: FontWeight.w800,
                                color: issue.tagColor,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      // From + Date — Wrap prevents overflow on narrow cards
                      Wrap(
                        spacing: 8,
                        runSpacing: 2,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Row(mainAxisSize: MainAxisSize.min, children: [
                            const Icon(Icons.person_outline, size: 12, color: Color(0xFFB0B5C8)),
                            const SizedBox(width: 3),
                            const Text('From: ', style: TextStyle(fontSize: 11, color: Color(0xFFB0B5C8))),
                            Text(issue.from, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: issue.statusColor)),
                          ]),
                          Row(mainAxisSize: MainAxisSize.min, children: [
                            const Icon(Icons.access_time, size: 12, color: Color(0xFFB0B5C8)),
                            const SizedBox(width: 3),
                            Text(issue.date, style: const TextStyle(fontSize: 11, color: Color(0xFFB0B5C8))),
                          ]),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Status + ID + chevron — fixed width prevents competing with Expanded
                SizedBox(
                  width: 86,
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.access_time,
                            size: 12, color: issue.statusColor),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                          issue.status,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: issue.statusColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ID: ${issue.id}',
                      style: const TextStyle(
                          fontSize: 10, color: Color(0xFFB0B5C8)),
                    ),
                    const SizedBox(height: 4),
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(Icons.keyboard_arrow_down,
                          size: 18, color: Color(0xFFB0B5C8)),
                    ),
                  ],
                ),
                ),
              ],
            ),

            // ── Expanded detail panel ──
            if (expanded) ...[
              const SizedBox(height: 14),
              const Divider(height: 1, color: Color(0xFFF0F2F8)),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _DetailRow(label: 'Issue ID', value: issue.id),
                    const SizedBox(height: 8),
                    _DetailRow(label: 'Reported by', value: issue.from),
                    const SizedBox(height: 8),
                    _DetailRow(label: 'Date', value: issue.date),
                    const SizedBox(height: 8),
                    _DetailRow(label: 'Priority', value: issue.tag),
                    const SizedBox(height: 8),
                    _DetailRow(label: 'Status', value: issue.status),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        side: const BorderSide(color: Color(0xFFDDE1EF)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9)),
                      ),
                      child: const Text(
                        'VIEW DETAILS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF6B7080),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: issue.statusColor,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'RESOLVE',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFFB0B5C8),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 11.5,
            color: Color(0xFF1A1D2E),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}