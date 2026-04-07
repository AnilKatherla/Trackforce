import 'package:flutter/material.dart';


// ── Data Models ──────────────────────────────────────────────────────────────

class VisitRecord {
  final String storeName;
  final String location;
  final String agentName;
  final String time;
  final VisitStatus status;
  final bool usePersonIcon;

  const VisitRecord({
    required this.storeName,
    required this.location,
    required this.agentName,
    required this.time,
    required this.status,
    this.usePersonIcon = false,
  });
}

enum VisitStatus { completed, inProgress, pending }

// ── Screen ────────────────────────────────────────────────────────────────────

class VisitManagementScreen extends StatelessWidget {
  const VisitManagementScreen({super.key});

  static const _visits = [
    VisitRecord(
      storeName: 'Reliance Digital',
      location: 'Brooklyn, NY',
      agentName: 'John Doe',
      time: '10:30 AM',
      status: VisitStatus.completed,
    ),
    VisitRecord(
      storeName: 'Global Tech Ltd',
      location: 'Queens, NY',
      agentName: 'Jane Smith',
      time: '12:45 PM',
      status: VisitStatus.inProgress,
      usePersonIcon: true,
    ),
    VisitRecord(
      storeName: 'Apple Store',
      location: 'Manhattan, NY',
      agentName: 'Mike Ross',
      time: '02:15 PM',
      status: VisitStatus.pending,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Page Header ──────────────────────────────────────────────
              const Text(
                'Visit Management',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Track and analyze field visits and outcomes.',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF94A3B8),
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 20),

              // ── Stats Row ────────────────────────────────────────────────
              // Stack vertically on mobile for a clean look
              _StatCard(
                label: 'TOTAL VISITS TODAY',
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Text(
                      '42',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF4F46E5),
                        height: 1,
                      ),
                    ),
                    SizedBox(width: 8),
                    _Badge(label: '+12%', color: Color(0xFF10B981)),
                    SizedBox(width: 6),
                    Icon(Icons.access_time_rounded,
                        size: 15, color: Color(0xFF10B981)),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: const [
                  Expanded(
                    child: _StatCard(
                      label: 'SUCCESS RATE',
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '88%',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                              height: 1,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            'EXCELLENT',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF10B981),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      label: 'AVG VISIT TIME',
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '24m',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                              height: 1,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'per store',
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── Recent Visit Activity ────────────────────────────────────
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section header
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined,
                              size: 16, color: Color(0xFF4F46E5)),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Recent Visit Activity',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: const Text(
                              'View All',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF4F46E5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Visit rows
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _visits.length,
                      separatorBuilder: (_, __) => const Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: Color(0xFFF1F5F9),
                      ),
                      itemBuilder: (context, index) =>
                          _VisitRow(visit: _visits[index]),
                    ),

                    const SizedBox(height: 4),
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

// ── Reusable Widgets ──────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String label;
  final Widget child;

  const _StatCard({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF94A3B8),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _VisitRow extends StatelessWidget {
  final VisitRecord visit;

  const _VisitRow({required this.visit});

  Color get _statusColor {
    switch (visit.status) {
      case VisitStatus.completed:
        return const Color(0xFF10B981);
      case VisitStatus.inProgress:
        return const Color(0xFFF59E0B);
      case VisitStatus.pending:
        return const Color(0xFF94A3B8);
    }
  }

  Color get _statusBg {
    switch (visit.status) {
      case VisitStatus.completed:
        return const Color(0xFFECFDF5);
      case VisitStatus.inProgress:
        return const Color(0xFFFFFBEB);
      case VisitStatus.pending:
        return const Color(0xFFF1F5F9);
    }
  }

  String get _statusLabel {
    switch (visit.status) {
      case VisitStatus.completed:
        return 'Completed';
      case VisitStatus.inProgress:
        return 'In Progress';
      case VisitStatus.pending:
        return 'Pending';
    }
  }

  Color get _iconBg {
    return visit.usePersonIcon
        ? const Color(0xFFECFDF5)
        : const Color(0xFFEEF2FF);
  }

  Color get _iconColor {
    return visit.usePersonIcon
        ? const Color(0xFF10B981)
        : const Color(0xFF6366F1);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        children: [
          // Icon
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _iconBg,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              visit.usePersonIcon
                  ? Icons.person_outline_rounded
                  : Icons.camera_alt_outlined,
              size: 20,
              color: _iconColor,
            ),
          ),

          const SizedBox(width: 12),

          // Store info
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visit.storeName,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 11, color: Color(0xFF94A3B8)),
                    const SizedBox(width: 2),
                    Flexible(
                      child: Text(
                        visit.location,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF94A3B8),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Agent + time
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visit.agentName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  visit.time,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Status chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: _statusBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _statusLabel,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: _statusColor,
              ),
            ),
          ),

          const SizedBox(width: 6),

          const Icon(Icons.chevron_right_rounded,
              size: 18, color: Color(0xFFCBD5E1)),
        ],
      ),
    );
  }
}