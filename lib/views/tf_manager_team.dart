import 'package:flutter/material.dart';

void main() => runApp(const TeamApp());

class TeamApp extends StatelessWidget {
  const TeamApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Team Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF0F4F8),
        useMaterial3: true,
      ),
      home: const TeamManagementScreen(),
    );
  }
}

// ── Model ─────────────────────────────────────────────────────────────────────

class Member {
  final String name;
  final String role;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final String avatarEmoji;
  final Color avatarBg;

  const Member({
    required this.name,
    required this.role,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    required this.avatarEmoji,
    required this.avatarBg,
  });
}

const _members = [
  Member(
    name: 'Rahul',
    role: 'Employee',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'R',
    avatarBg: Color(0xFF6366F1),
  ),
  Member(
    name: 'Nareshyadav',
    role: 'seniorrrrr',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'N',
    avatarBg: Color(0xFF0EA5E9),
  ),
  Member(
    name: 'Arjun Kumar',
    role: 'Field Executive',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'AK',
    avatarBg: Color(0xFF10B981),
  ),
  Member(
    name: 'Sneha Patel',
    role: 'Field Executive',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'SP',
    avatarBg: Color(0xFFF43F5E),
  ),
  Member(
    name: 'employee portal',
    role: 'Employee',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'EP',
    avatarBg: Color(0xFF8B5CF6),
  ),
  Member(
    name: 'Siddharth Gupta',
    role: 'Field Executive',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'SG',
    avatarBg: Color(0xFFF97316),
  ),
  Member(
    name: 'Neha Verma',
    role: 'Field Executive',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'NV',
    avatarBg: Color(0xFF0D9488),
  ),
  Member(
    name: 'Ravi Singh',
    role: 'Employee',
    status: 'INACTIVE',
    statusColor: Color(0xFF94A3B8),
    statusBg: Color(0xFFF1F5F9),
    avatarEmoji: 'RS',
    avatarBg: Color(0xFF334155),
  ),
  Member(
    name: 'Priya Menon',
    role: 'Field Executive',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'PM',
    avatarBg: Color(0xFFDB2777),
  ),
  Member(
    name: 'Karan Mehta',
    role: 'Senior Executive',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'KM',
    avatarBg: Color(0xFF2563EB),
  ),
  Member(
    name: 'Divya Shah',
    role: 'Field Executive',
    status: 'ACTIVE',
    statusColor: Color(0xFFF59E0B),
    statusBg: Color(0xFFFFFBEB),
    avatarEmoji: 'DS',
    avatarBg: Color(0xFF7C3AED),
  ),
];

// ── Screen ────────────────────────────────────────────────────────────────────

class TeamManagementScreen extends StatefulWidget {
  const TeamManagementScreen({super.key});
  @override
  State<TeamManagementScreen> createState() => _ScreenState();
}

class _ScreenState extends State<TeamManagementScreen> {
  final _searchCtrl = TextEditingController();
  List<Member> _filtered = _members;
  int _page = 1;
  static const _perPage = 5;

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _searchCtrl.text.toLowerCase();
    setState(() {
      _page = 1;
      _filtered = q.isEmpty
          ? _members
          : _members
              .where((m) =>
                  m.name.toLowerCase().contains(q) ||
                  m.role.toLowerCase().contains(q))
              .toList();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Member> get _paginated {
    final start = (_page - 1) * _perPage;
    final end = (start + _perPage).clamp(0, _filtered.length);
    return _filtered.sublist(start, end);
  }

  int get _totalPages => (_filtered.length / _perPage).ceil().clamp(1, 999);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: double.infinity,
          height: 40,
          child: ElevatedButton.icon(
            onPressed: () => _showAddMemberSheet(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              elevation: 3,
            ),
            icon: const Icon(Icons.person_add_alt_1_rounded,
                color: Colors.white, size: 16),
            label: const Text('Add Member',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13)),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── App Bar ────────────────────────────────────────────────
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Team Management',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                  letterSpacing: -0.4,
                                )),
                            SizedBox(height: 2),
                            Text(
                                'Direct oversight of your assigned field personnel',
                                style: TextStyle(
                                    fontSize: 12, color: Color(0xFF94A3B8))),
                          ],
                        ),
                      ),
                      // Export button
                      OutlinedButton.icon(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE2E8F0)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 8),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9)),
                        ),
                        icon: const Icon(Icons.download_outlined,
                            size: 14, color: Color(0xFF64748B)),
                        label: const Text('Export',
                            style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Search
                  // Container(
                  //   height: 42,
                  //   decoration: BoxDecoration(
                  //     color: const Color(0xFFF8FAFC),
                  //     border: Border.all(color: const Color(0xFFE2E8F0)),
                  //     borderRadius: BorderRadius.circular(11),
                  //   ),
                  //   child: TextField(
                  //     controller: _searchCtrl,
                  //     style: const TextStyle(
                  //         fontSize: 13, color: Colors.white),
                  //     decoration: const InputDecoration(
                  //       hintText: 'Search by name or designation...',
                  //       hintStyle: TextStyle(
                  //           fontSize: 12.5, color: Colors.white,),
                  //       prefixIcon: Icon(Icons.search_rounded,
                  //           size: 18, color: Color(0xFFB0BEC5)),
                  //       border: InputBorder.none,
                  //       isDense: true,
                  //       contentPadding: EdgeInsets.symmetric(vertical: 12),
                  //     ),
                  //   ),
                  // ),
                  Container(
  height: 42,
  decoration: BoxDecoration(
    color: Colors.white, // ✅ white bg
    border: Border.all(color: const Color(0xFFE2E8F0)),
    borderRadius: BorderRadius.circular(11),
  ),
  child: TextField(
    controller: _searchCtrl,
    style: const TextStyle(
      fontSize: 13,
      color: Color(0xFF0F172A), // ✅ FIXED
    ),
    cursorColor: const Color(0xFF0F172A),
    decoration: const InputDecoration(
      hintText: 'Search by name or designation...',
      hintStyle: TextStyle(
        fontSize: 12.5,
        color: Color(0xFF94A3B8), // ✅ FIXED
      ),
      prefixIcon: Icon(
        Icons.search_rounded,
        size: 18,
        color: Color(0xFF94A3B8),
      ),
      border: InputBorder.none,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(vertical: 12),
    ),
  ),
)
                ],
              ),
            ),

            // ── Body ──────────────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 16, 14, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stat cards: 2x2 grid
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.groups_2_rounded,
                            iconColor: const Color(0xFF6366F1),
                            iconBg: const Color(0xFFEEF2FF),
                            value: '11/11',
                            label: 'Active Members',
                            sub: 'All online',
                            barColor: const Color(0xFF6366F1),
                            barValue: 1.0,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.track_changes_rounded,
                            iconColor: const Color(0xFF10B981),
                            iconBg: const Color(0xFFECFDF5),
                            value: '0%',
                            label: 'Target Achievement',
                            sub: 'Achieved',
                            barColor: const Color(0xFF10B981),
                            barValue: 0.0,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.store_mall_directory_outlined,
                            iconColor: const Color(0xFF0EA5E9),
                            iconBg: const Color(0xFFE0F2FE),
                            value: '0.0',
                            label: 'Avg. Visits / Person',
                            sub: 'Per employee',
                            barColor: const Color(0xFF0EA5E9),
                            barValue: 0.0,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.warning_amber_rounded,
                            iconColor: const Color(0xFFEF4444),
                            iconBg: const Color(0xFFFEF2F2),
                            value: '11',
                            label: 'Low Performers',
                            sub: 'Members flagged',
                            barColor: const Color(0xFFEF4444),
                            barValue: 1.0,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Registry header
                    Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Personnel Registry',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A))),
                              SizedBox(height: 2),
                              Text('TOTAL MEMBERS: 11',
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: Color(0xFF94A3B8),
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5)),
                            ],
                          ),
                        ),
                        Text('${_filtered.length} results',
                            style: const TextStyle(
                                fontSize: 11, color: Color(0xFF94A3B8))),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Member cards
                    ..._paginated
                        .map((m) => _MemberCard(
                              member: m,
                              onEdit: () => _showEditSheet(context, m),
                              onDelete: () => _confirmDelete(context, m),
                            ))
                        .toList(),

                    const SizedBox(height: 10),

                    // Pagination
                    if (_totalPages > 1) _Pagination(
                      page: _page,
                      total: _totalPages,
                      onPage: (p) => setState(() => _page = p),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddMemberSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _MemberFormSheet(title: 'Add New Member'),
    );
  }

  void _showEditSheet(BuildContext context, Member m) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _MemberFormSheet(title: 'Edit ${m.name}'),
    );
  }

  void _confirmDelete(BuildContext context, Member m) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Remove Member',
            style:
                TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
        content: Text('Remove ${m.name} from the team?',
            style: const TextStyle(color: Color(0xFF64748B))),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel',
                  style: TextStyle(color: Color(0xFF64748B)))),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8))),
            child: const Text('Remove',
                style: TextStyle(color: Colors.white, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

// ── Stat Card ─────────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg;
  final String value, label, sub;
  final Color barColor;
  final double barValue;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.label,
    required this.sub,
    required this.barColor,
    required this.barValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.white.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
                color: iconBg, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 10),
          Text(value,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                  height: 1)),
          const SizedBox(height: 2),
          Text(sub,
              style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF94A3B8),
                  fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: barValue,
              minHeight: 4,
              backgroundColor: const Color(0xFFF1F5F9),
              color: barColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF64748B),
                  letterSpacing: 0.3)),
        ],
      ),
    );
  }
}

// ── Member Card ───────────────────────────────────────────────────────────────

class _MemberCard extends StatelessWidget {
  final Member member;
  final VoidCallback onEdit, onDelete;

  const _MemberCard({
    required this.member,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: member.avatarBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(member.avatarEmoji,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13)),
            ),
          ),
          const SizedBox(width: 12),

          // Name + role
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A))),
                const SizedBox(height: 3),
                Text(member.role,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFF94A3B8))),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Status badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: member.statusBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(member.status,
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: member.statusColor)),
          ),

          const SizedBox(width: 10),

          // Action icons
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _ActionIcon(
                icon: Icons.edit_outlined,
                color: const Color(0xFF6366F1),
                bg: const Color(0xFFEEF2FF),
                onTap: onEdit,
              ),
              const SizedBox(width: 6),
              _ActionIcon(
                icon: Icons.delete_outline_rounded,
                color: const Color(0xFFEF4444),
                bg: const Color(0xFFFEF2F2),
                onTap: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final Color color, bg;
  final VoidCallback onTap;

  const _ActionIcon({
    required this.icon,
    required this.color,
    required this.bg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
}

// ── Pagination ────────────────────────────────────────────────────────────────

class _Pagination extends StatelessWidget {
  final int page, total;
  final ValueChanged<int> onPage;
  const _Pagination(
      {required this.page, required this.total, required this.onPage});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _PBtn(
            label: '← Prev',
            enabled: page > 1,
            onTap: () => onPage(page - 1)),
        const SizedBox(width: 8),
        ...List.generate(total, (i) {
          final p = i + 1;
          final active = p == page;
          return GestureDetector(
            onTap: () => onPage(p),
            child: Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: active
                    ? const Color(0xFF2563EB)
                    : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text('$p',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: active
                            ? Colors.white
                            : const Color(0xFF64748B))),
              ),
            ),
          );
        }),
        const SizedBox(width: 8),
        _PBtn(
            label: 'Next →',
            enabled: page < total,
            onTap: () => onPage(page + 1)),
      ],
    );
  }
}

class _PBtn extends StatelessWidget {
  final String label;
  final bool enabled;
  final VoidCallback onTap;
  const _PBtn(
      {required this.label,
      required this.enabled,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: enabled
              ? const Color(0xFFF1F5F9)
              : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(label,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: enabled
                    ? const Color(0xFF334155)
                    : const Color(0xFFCBD5E1))),
      ),
    );
  }
}

// ── Bottom Sheet Form ─────────────────────────────────────────────────────────

class _MemberFormSheet extends StatelessWidget {
  final String title;
  const _MemberFormSheet({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(4)),
              ),
            ),
            const SizedBox(height: 16),
            Text(title,
                style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A))),
            const SizedBox(height: 16),
            _Field(label: 'Full Name', hint: 'e.g. Rahul Sharma'),
            const SizedBox(height: 12),
            _Field(label: 'Role / Designation', hint: 'e.g. Field Executive'),
            const SizedBox(height: 12),
            _Field(label: 'Zone', hint: 'e.g. North'),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Save Member',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label, hint;
  const _Field({required this.label, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF334155))),
        const SizedBox(height: 6),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
                const TextStyle(fontSize: 13, color: Color(0xFFB0BEC5)),
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 12),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                  color: Color(0xFF6366F1), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}