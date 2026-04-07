// ═══════════════════════════════════════════════════════════════
//  FILE: lib/views/employees_screen.dart
//  Mobile-first Organization Directory — card layout, no overflow
// ═══════════════════════════════════════════════════════════════

// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────
// PALETTE
// ─────────────────────────────────────────────────────────────
class _C {
  static const bg         = Color(0xFFF4F6FB);
  static const white      = Color(0xFFFFFFFF);
  static const border     = Color(0xFFE2E8F0);
  static const textDark   = Color(0xFF0F172A);
  static const textMid    = Color(0xFF64748B);
  static const textLight  = Color(0xFF94A3B8);
  static const blue       = Color(0xFF3F6DF6);
  static const blueBg     = Color(0xFFEEF2FF);
  static const green      = Color(0xFF16A34A);
  static const greenBg    = Color(0xFFDCFCE7);
  static const orange     = Color(0xFFEA580C);
  static const orangeBg   = Color(0xFFFFF7ED);
  static const red        = Color(0xFFDC2626);
  static const redBg      = Color(0xFFFEE2E2);
  static const shadow     = Color(0x08000000);
}

// ─────────────────────────────────────────────────────────────
// MOCK DATA
// ─────────────────────────────────────────────────────────────
class _Emp {
  final String name, role, zoneCode, zoneName, img;
  const _Emp(this.name, this.role, this.zoneCode, this.zoneName, this.img);
}

const _managers = [
  _Emp('ReatchAll Manager',   'Manager',           'N', 'N/A',     'https://i.pravatar.cc/150?img=3'),
  _Emp('Manager Portal 1',    'Regional Manager',  'N', 'N/A',     'https://i.pravatar.cc/150?img=5'),
  _Emp('ReatchAll Manager 2', 'Staff Manager',     'C', 'Central', 'https://i.pravatar.cc/150?img=8'),
  _Emp('ReatchAll Manager 3', 'Staff Manager',     'C', 'Central', 'https://i.pravatar.cc/150?img=10'),
  _Emp('ReatchAll Manager 4', 'Executive Officer', 'C', 'Central', 'https://i.pravatar.cc/150?img=12'),
  _Emp('ReatchAll',           'Staff Manager',     'C', 'Central', 'https://i.pravatar.cc/150?img=15'),
  _Emp('ReatchAll Manager 6', 'Staff Manager',     'C', 'Central', 'https://i.pravatar.cc/150?img=17'),
];

const _fieldStaff = [
  _Emp('Field Agent 1', 'Field Executive', 'N', 'North',   'https://i.pravatar.cc/150?img=20'),
  _Emp('Field Agent 2', 'Field Executive', 'S', 'South',   'https://i.pravatar.cc/150?img=22'),
  _Emp('Field Agent 3', 'Field Officer',   'E', 'East',    'https://i.pravatar.cc/150?img=25'),
  _Emp('Field Agent 4', 'Field Officer',   'W', 'West',    'https://i.pravatar.cc/150?img=27'),
  _Emp('Field Agent 5', 'Senior Field',    'C', 'Central', 'https://i.pravatar.cc/150?img=30'),
  _Emp('Field Agent 6', 'Field Officer',   'N', 'North',   'https://i.pravatar.cc/150?img=33'),
  _Emp('Field Agent 7', 'Field Executive', 'S', 'South',   'https://i.pravatar.cc/150?img=35'),
  _Emp('Field Agent 8', 'Senior Field',    'E', 'East',    'https://i.pravatar.cc/150?img=38'),
  _Emp('Field Agent 9', 'Field Officer',   'W', 'West',    'https://i.pravatar.cc/150?img=40'),
  _Emp('Field Agent 10','Field Executive', 'C', 'Central', 'https://i.pravatar.cc/150?img=42'),
  _Emp('Field Agent 11','Field Officer',   'N', 'North',   'https://i.pravatar.cc/150?img=44'),
];

// ─────────────────────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────────────────────
class EmployeesScreen extends StatefulWidget {
  const EmployeesScreen({super.key});

  @override
  State<EmployeesScreen> createState() => _EmployeesScreenState();
}

class _EmployeesScreenState extends State<EmployeesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _searchCtrl = TextEditingController();
  int _page = 1;
  static const _perPage = 5;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this)
      ..addListener(() => setState(() => _page = 1));
  }

  @override
  void dispose() {
    _tab.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  List<_Emp> get _source => _tab.index == 0 ? _managers : _fieldStaff;

  List<_Emp> get _filtered {
    final q = _searchCtrl.text.toLowerCase();
    return q.isEmpty
        ? _source
        : _source.where((e) =>
            e.name.toLowerCase().contains(q) ||
            e.role.toLowerCase().contains(q)).toList();
  }

  List<_Emp> get _paged {
    final all = _filtered;
    final s = (_page - 1) * _perPage;
    final e = (s + _perPage).clamp(0, all.length);
    return s < all.length ? all.sublist(s, e) : [];
  }

  int get _pages => (_filtered.length / _perPage).ceil().clamp(1, 999);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Stat cards
                    Row(
                      children: [
                        Expanded(child: _StatCard(
                          title: 'MANAGEMENT OVERSIGHT',
                          icon: Icons.manage_accounts_outlined,
                          items: const [
                            _SI('15', 'Management', _C.blue),
                            _SI('15', 'Active',     _C.green),
                            _SI('0',  'Inactive',   _C.red),
                          ],
                        )),
                        const SizedBox(width: 10),
                        Expanded(child: _StatCard(
                          title: 'FIELD OPERATIONS',
                          icon: Icons.groups_2_outlined,
                          items: const [
                            _SI('11', 'Field Staff', _C.blue),
                            _SI('11', 'Active',      _C.green),
                            _SI('0',  'Inactive',    _C.red),
                          ],
                        )),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // ── Tab + search
                    _buildControls(),
                    const SizedBox(height: 14),

                    // ── Count label
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Text(
                            '${_filtered.length} ${_tab.index == 0 ? "Managers" : "Field Staff"}',
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: _C.textDark),
                          ),
                          const Spacer(),
                          Text(
                            'Page $_page of $_pages',
                            style: const TextStyle(
                                fontSize: 11, color: _C.textLight),
                          ),
                        ],
                      ),
                    ),

                    // ── Cards
                    ..._paged.asMap().entries.map(
                      (entry) => _EmpCard(emp: entry.value, index: entry.key),
                    ),

                    if (_paged.isEmpty)
                      Container(
                        margin: const EdgeInsets.only(top: 32),
                        child: const Center(
                          child: Column(
                            children: [
                              Icon(Icons.search_off_rounded,
                                  size: 40, color: _C.textLight),
                              SizedBox(height: 8),
                              Text('No results found',
                                  style: TextStyle(
                                      color: _C.textLight, fontSize: 13)),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 16),
                    // ── Pagination
                    _Pagination(
                        current: _page,
                        total: _pages,
                        onPage: (p) => setState(() => _page = p)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControls() {
    return Column(
      children: [
        // Tabs
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: _C.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _C.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _TabPill('MANAGERS',   0, _tab, () => setState(() { _tab.index = 0; _page = 1; })),
                  _TabPill('FIELD STAFF',1, _tab, () => setState(() { _tab.index = 1; _page = 1; })),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Search + filters
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (_) => setState(() => _page = 1),
                  style: const TextStyle(fontSize: 13, color: _C.textDark),
                  decoration: InputDecoration(
                    hintText: _tab.index == 0
                        ? 'Search managers...'
                        : 'Search field staff...',
                    hintStyle: const TextStyle(
                        color: _C.textLight, fontSize: 12),
                    prefixIcon: const Icon(Icons.search,
                        size: 17, color: _C.textLight),
                    filled: true,
                    fillColor: _C.white,
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: _C.border)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: _C.border)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: _C.blue, width: 1.5)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            _FChip(Icons.location_on_outlined, '3 ZONES'),
            const SizedBox(width: 6),
            _FChip(Icons.tune_rounded, 'All Status'),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// TOP BAR
// ─────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    return Container(
      color: _C.white,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Row(
        children: [
//           GestureDetector(
//             onTap: () => Scaffold.of(context).openDrawer(),
//             child: Container(
//              width: 34,
//                height: 34,
//                 decoration: BoxDecoration(
//                color: _C.bg,
//                 borderRadius: BorderRadius.circular(9),
//                   border: Border.all(color: _C.border),
//     ),
//     // child: const Icon(
//     //   Icons.menu,
//     //   size: 16,
//     //   color: _C.textMid,
//     // ),
//   ),
// ),
const SizedBox(width: 10),
          // Icon
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
                color: _C.blueBg,
                borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.people_alt_outlined,
                size: 22, color: _C.blue),
          ),
          const SizedBox(width: 10),
          // Title
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Organization Directory',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: _C.textDark,
                        letterSpacing: -0.3)),
                Text('Manage and monitor your team',
                    style: TextStyle(fontSize: 10.5, color: _C.textMid)),
              ],
            ),
          ),
          // Export
          _HeaderBtn(
            label: 'Export',
            icon: Icons.file_download_outlined,
            fg: _C.textMid,
            bg: _C.bg,
            borderColor: _C.border,
          ),
          const SizedBox(width: 7),
          // Add Member
          _HeaderBtn(
            label: 'Add Member',
            icon: Icons.person_add_outlined,
            fg: _C.white,
            bg: _C.green,
          ),
        ],
      ),
    );
  }
}

class _HeaderBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color fg, bg;
  final Color? borderColor;
  const _HeaderBtn({
    required this.label, required this.icon,
    required this.fg, required this.bg, this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 4),
          Text(label,
              style: TextStyle(
                  fontSize: 11.5, color: fg, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// STAT CARD
// ─────────────────────────────────────────────────────────────
class _SI {
  final String value, label;
  final Color color;
  const _SI(this.value, this.label, this.color);
}

class _StatCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<_SI> items;
  const _StatCard(
      {required this.title, required this.icon, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _C.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
        boxShadow: const [
          BoxShadow(color: _C.shadow, blurRadius: 6, offset: Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: _C.textLight,
                        letterSpacing: 0.5)),
              ),
              Icon(icon, size: 14, color: _C.blue.withOpacity(0.45)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: items.map((s) => Expanded(
              child: Column(
                children: [
                  Text(s.value,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: s.color,
                          height: 1)),
                  const SizedBox(height: 2),
                  Text(s.label,
                      style: const TextStyle(
                          fontSize: 8.5, color: _C.textLight),
                      textAlign: TextAlign.center,
                      maxLines: 1),
                ],
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// TAB PILL
// ─────────────────────────────────────────────────────────────
class _TabPill extends StatelessWidget {
  final String label;
  final int index;
  final TabController ctrl;
  final VoidCallback onTap;
  const _TabPill(this.label, this.index, this.ctrl, this.onTap);

  @override
  Widget build(BuildContext context) {
    final active = ctrl.index == index;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? _C.blueBg : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(label,
            style: TextStyle(
                fontSize: 11.5,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? _C.blue : _C.textMid)),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// FILTER CHIP
// ─────────────────────────────────────────────────────────────
class _FChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FChip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
      decoration: BoxDecoration(
        color: _C.blueBg,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: _C.blue),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 10,
                  color: _C.blue,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// EMPLOYEE CARD  — mobile-optimised, no overflow
// ─────────────────────────────────────────────────────────────
class _EmpCard extends StatelessWidget {
  final _Emp emp;
  final int index;
  const _EmpCard({required this.emp, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: _C.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
        boxShadow: const [
          BoxShadow(color: _C.shadow, blurRadius: 6, offset: Offset(0, 2))
        ],
      ),
      child: Column(
        children: [
          // ── ROW 1: avatar + name + status
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
            child: Row(
              children: [
                // Avatar + online dot
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage(emp.img),
                      backgroundColor: _C.blueBg,
                      onBackgroundImageError: (_, __) {},
                    ),
                    Positioned(
                      bottom: 1, right: 1,
                      child: Container(
                        width: 10, height: 10,
                        decoration: BoxDecoration(
                          color: _C.green,
                          shape: BoxShape.circle,
                          border: Border.all(color: _C.white, width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                // Name + role
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(emp.name,
                          style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: _C.textDark),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(emp.role,
                          style: const TextStyle(
                              fontSize: 11, color: _C.textMid),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                // ACTIVE badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _C.orangeBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: _C.orange.withOpacity(0.4)),
                  ),
                  child: const Text('ACTIVE',
                      style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: _C.orange,
                          letterSpacing: 0.3)),
                ),
              ],
            ),
          ),

          // Divider
          const Divider(height: 1, color: _C.border),

          // ── ROW 2: zone + security + actions
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 9, 12, 10),
            child: Row(
              children: [
                // Zone
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 26, height: 26,
                      decoration: BoxDecoration(
                        color: _C.blueBg,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text(emp.zoneCode,
                            style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: _C.blue)),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(emp.zoneName,
                        style: const TextStyle(
                            fontSize: 11,
                            color: _C.textMid,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
                const SizedBox(width: 10),
                // Encrypted badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _C.greenBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: _C.green.withOpacity(0.3)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.lock_outline_rounded,
                          size: 10, color: _C.green),
                      SizedBox(width: 3),
                      Text('Encrypted',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: _C.green)),
                    ],
                  ),
                ),
                const Spacer(),
                // Action buttons
                _ActBtn(Icons.edit_outlined,
                    const Color(0xFFF97316), const Color(0xFFFFF7ED)),
                const SizedBox(width: 6),
                _ActBtn(Icons.block_outlined, _C.orange, _C.orangeBg),
                const SizedBox(width: 6),
                _ActBtn(Icons.delete_outline_rounded, _C.red, _C.redBg),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActBtn extends StatelessWidget {
  final IconData icon;
  final Color color, bg;
  const _ActBtn(this.icon, this.color, this.bg);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30, height: 30,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, size: 15, color: color),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// PAGINATION
// ─────────────────────────────────────────────────────────────
class _Pagination extends StatelessWidget {
  final int current, total;
  final ValueChanged<int> onPage;
  const _Pagination(
      {required this.current, required this.total, required this.onPage});

  @override
  Widget build(BuildContext context) {
    // Show max 3 page numbers to avoid overflow
    List<int> pageNums;
    if (total <= 3) {
      pageNums = List.generate(total, (i) => i + 1);
    } else if (current <= 2) {
      pageNums = [1, 2, 3];
    } else if (current >= total - 1) {
      pageNums = [total - 2, total - 1, total];
    } else {
      pageNums = [current - 1, current, current + 1];
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _PBtn('PREV', current > 1, false,
            current > 1 ? () => onPage(current - 1) : null),
        ...pageNums.map((p) => _PBtn(
            '$p', true, p == current, () => onPage(p))),
        _PBtn('NEXT', current < total, false,
            current < total ? () => onPage(current + 1) : null),
      ],
    );
  }
}

class _PBtn extends StatelessWidget {
  final String label;
  final bool enabled, active;
  final VoidCallback? onTap;
  const _PBtn(this.label, this.enabled, this.active, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: active ? _C.blue : _C.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: active ? _C.blue : _C.border),
        ),
        child: Text(label,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: active
                    ? Colors.white
                    : enabled
                        ? _C.textMid
                        : _C.textLight)),
      ),
    );
  }
}