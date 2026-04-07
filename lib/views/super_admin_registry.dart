import 'package:flutter/material.dart';

void main() => runApp(const OrgRegistryApp());

class OrgRegistryApp extends StatelessWidget {
  const OrgRegistryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Organization Registry',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F6EF7)),
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
      ),
      home: const OrgRegistryScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 1: Organization Registry
// ─────────────────────────────────────────────
class OrgRegistryScreen extends StatefulWidget {
  const OrgRegistryScreen({super.key});

  @override
  State<OrgRegistryScreen> createState() => _OrgRegistryScreenState();
}

class _OrgRegistryScreenState extends State<OrgRegistryScreen> {
  int _tabIndex = 0;
  String _statusFilter = 'ALL';
  String _planFilter = 'ALL';

  final List<Map<String, dynamic>> orgs = [
    {
      'name': 'tech mahindra',
      'initials': 'TM',
      'color': Color(0xFF4F6EF7),
      'industry': 'TECHNOLOGY',
      'id': '#TEN-94EF2A',
      'plan': 'PREMIUM',
      'used': 4,
      'total': 50,
      'percent': 0.08,
      'status': 'ACTIVE',
    },
    {
      'name': 'ReatchAll',
      'initials': 'RA',
      'color': Color(0xFF34C759),
      'industry': 'LOGISTICS',
      'id': '#TEN-6B8DBE',
      'plan': 'ENTERPRISE',
      'used': 27,
      'total': 1000,
      'percent': 0.03,
      'status': 'ACTIVE',
      'hasLogo': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0F2F8),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Organization Registry',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 20,
                color: Color(0xFF1A1D2E),
              ),
            ),
            Text(
              'Global oversight of multi-tenant infrastructure',
              style: TextStyle(fontSize: 11, color: Color(0xFF8A8FA8)),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Builder(
              builder: (ctx) => ElevatedButton.icon(
              onPressed: () => _showProvisionSheet(ctx),
              icon: const Icon(Icons.add, size: 16, color: Colors.white),
              label: const Text(
                'Add',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F6EF7),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 0,
              ),
            ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),

            // ── Stats Grid ──
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.6,
              children: [
                _StatCard(
                  icon: Icons.business_outlined,
                  iconColor: const Color(0xFF4F6EF7),
                  label: 'TOTAL ORGANIZATIONS',
                  value: '2',
                ),
                _StatCard(
                  icon: Icons.shield_outlined,
                  iconColor: const Color(0xFF4F6EF7),
                  label: 'ACTIVE ORGANIZATIONS',
                  value: '2',
                ),
                _StatCard(
                  icon: Icons.people_outline,
                  iconColor: const Color(0xFF34C759),
                  label: 'GLOBAL WORKFORCE NODES',
                  value: '31',
                ),
                _StatCard(
                  icon: Icons.donut_small_outlined,
                  iconColor: const Color(0xFFFF9500),
                  label: 'AVG SYSTEM UTILIZATION',
                  value: '5.3%',
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ── Search + Filter Card ──
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 2)),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search Row
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F6FA),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: 'Search organizations...',
                              hintStyle: TextStyle(fontSize: 13, color: Color(0xFFB0B5C8)),
                              prefixIcon: Icon(Icons.search, size: 18, color: Color(0xFFB0B5C8)),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF1FF),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.tune, size: 16, color: Color(0xFF4F6EF7)),
                            SizedBox(width: 4),
                            Text('Filters', style: TextStyle(fontSize: 13, color: Color(0xFF4F6EF7), fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Tab Row: Organizations / Managers / Employees
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _TabChip(label: 'ORGANIZATIONS', icon: Icons.business, selected: _tabIndex == 0, onTap: () => setState(() => _tabIndex = 0)),
                        const SizedBox(width: 6),
                        _TabChip(label: 'MANAGERS', icon: Icons.shield_outlined, selected: _tabIndex == 1, onTap: () => setState(() => _tabIndex = 1)),
                        const SizedBox(width: 6),
                        _TabChip(label: 'EMPLOYEES', icon: Icons.person_outline, selected: _tabIndex == 2, onTap: () => setState(() => _tabIndex = 2)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Filter chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        const Text('FILTER BY:', style: TextStyle(fontSize: 10, color: Color(0xFF8A8FA8), fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                        const SizedBox(width: 8),
                        const Text('STATUS', style: TextStyle(fontSize: 10, color: Color(0xFF8A8FA8), fontWeight: FontWeight.w600)),
                        const SizedBox(width: 6),
                        _FilterPill(label: 'ACTIVE', selected: _statusFilter == 'ACTIVE', onTap: () => setState(() => _statusFilter = _statusFilter == 'ACTIVE' ? 'ALL' : 'ACTIVE')),
                        const SizedBox(width: 4),
                        _FilterPill(label: 'PENDING', selected: _statusFilter == 'PENDING', onTap: () => setState(() => _statusFilter = _statusFilter == 'PENDING' ? 'ALL' : 'PENDING')),
                        const SizedBox(width: 4),
                        _FilterPill(label: 'SUSPENDED', selected: _statusFilter == 'SUSPENDED', onTap: () => setState(() => _statusFilter = _statusFilter == 'SUSPENDED' ? 'ALL' : 'SUSPENDED')),
                        const SizedBox(width: 8),
                        const Text('PLAN', style: TextStyle(fontSize: 10, color: Color(0xFF8A8FA8), fontWeight: FontWeight.w600)),
                        const SizedBox(width: 6),
                        _FilterPill(label: 'PREMIUM', selected: _planFilter == 'PREMIUM', onTap: () => setState(() => _planFilter = _planFilter == 'PREMIUM' ? 'ALL' : 'PREMIUM')),
                        const SizedBox(width: 4),
                        _FilterPill(label: 'BASIC', selected: _planFilter == 'BASIC', onTap: () => setState(() => _planFilter = _planFilter == 'BASIC' ? 'ALL' : 'BASIC')),
                        const SizedBox(width: 4),
                        _FilterPill(label: 'ENTERPRISE', selected: _planFilter == 'ENTERPRISE', onTap: () => setState(() => _planFilter = _planFilter == 'ENTERPRISE' ? 'ALL' : 'ENTERPRISE')),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),
                  const Divider(height: 1, color: Color(0xFFF0F2F8)),
                  const SizedBox(height: 14),

                  // Org List
                  ...orgs.map((org) => _OrgCard(org: org)).toList(),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showProvisionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ProvisionOrgSheet(),
    );
  }
}

// ─────────────────────────────────────────────
// Stat Card
// ─────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatCard({required this.icon, required this.iconColor, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: iconColor, size: 15),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label, style: const TextStyle(fontSize: 7.5, color: Color(0xFF8A8FA8), fontWeight: FontWeight.w700, letterSpacing: 0.2), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 1),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF1A1D2E))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Tab Chip
// ─────────────────────────────────────────────
class _TabChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TabChip({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF4F6EF7).withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: selected ? const Color(0xFF4F6EF7).withOpacity(0.3) : Colors.transparent),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: selected ? const Color(0xFF4F6EF7) : const Color(0xFF8A8FA8)),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: selected ? const Color(0xFF4F6EF7) : const Color(0xFF8A8FA8), letterSpacing: 0.3),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Filter Pill
// ─────────────────────────────────────────────
class _FilterPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterPill({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF4F6EF7) : const Color(0xFFF0F2F8),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: selected ? Colors.white : const Color(0xFF8A8FA8), letterSpacing: 0.3),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Org Card
// ─────────────────────────────────────────────
class _OrgCard extends StatelessWidget {
  final Map<String, dynamic> org;
  const _OrgCard({required this.org});

  @override
  Widget build(BuildContext context) {
    final Color planColor = org['plan'] == 'PREMIUM' ? const Color(0xFF4F6EF7) : const Color(0xFF6B4FE8);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFBFF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEF0F8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: Avatar + Name + Status + Actions
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: org['color'] as Color,
                child: Text(org['initials'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(org['name'], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF1A1D2E))),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: const Color(0xFFF0F2F8), borderRadius: BorderRadius.circular(4)),
                          child: Text(org['industry'], style: const TextStyle(fontSize: 9, color: Color(0xFF8A8FA8), fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 6),
                        Text('ID: ${org['id']}', style: const TextStyle(fontSize: 9.5, color: Color(0xFFB0B5C8))),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFE8F9EE), borderRadius: BorderRadius.circular(6)),
                child: Text(
                  org['status'],
                  style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: Color(0xFF34C759), letterSpacing: 0.3),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFEEF0F8)),
          const SizedBox(height: 12),

          // Row 2: Plan + Scale
          Row(
            children: [
              // Plan
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('PLAN', style: TextStyle(fontSize: 9, color: Color(0xFFB0B5C8), fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: planColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                    child: Text(org['plan'], style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: planColor, letterSpacing: 0.3)),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              // Scale
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('SCALE', style: TextStyle(fontSize: 9, color: Color(0xFFB0B5C8), fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '${org['used']}',
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFF1A1D2E)),
                        ),
                        Text(' / ${org['total']}', style: const TextStyle(fontSize: 11, color: Color(0xFFB0B5C8))),
                        const Spacer(),
                        Text(
                          '${((org['percent'] as double) * 100).toInt()}%',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: planColor),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: org['percent'] as double,
                        minHeight: 5,
                        backgroundColor: const Color(0xFFEEF0F8),
                        valueColor: AlwaysStoppedAnimation<Color>(planColor),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Row 3: Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _ActionIcon(icon: Icons.open_in_new, tooltip: 'Open'),
              const SizedBox(width: 8),
              _ActionIcon(icon: Icons.refresh, tooltip: 'Refresh'),
              const SizedBox(width: 8),
              _ActionIcon(icon: Icons.shield_outlined, tooltip: 'Security'),
              const SizedBox(width: 8),
              _ActionIcon(icon: Icons.close, tooltip: 'Remove', color: const Color(0xFFFF3B30)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;

  const _ActionIcon({required this.icon, required this.tooltip, this.color = const Color(0xFFB0B5C8)});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(color: const Color(0xFFF0F2F8), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, size: 15, color: color),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 2: Provision Organization Bottom Sheet
// ─────────────────────────────────────────────
class ProvisionOrgSheet extends StatefulWidget {
  const ProvisionOrgSheet({super.key});

  @override
  State<ProvisionOrgSheet> createState() => _ProvisionOrgSheetState();
}

class _ProvisionOrgSheetState extends State<ProvisionOrgSheet> {
  int _step = 0; // 0=Organization, 1=Manager, 2=Employee
  String _selectedPlan = 'PREMIUM';
  bool _mgmtExpanded = false;
  bool _fieldExpanded = false;

  final plans = [
    {'key': 'PREMIUM', 'users': '50 USERS'},
    {'key': 'BASIC', 'users': '10 USERS'},
    {'key': 'ENTERPRISE', 'users': '1,000 USERS'},
  ];

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.92,
      minChildSize: 0.5,
      maxChildSize: 0.97,
      builder: (_, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // Handle
              const SizedBox(height: 12),
              Container(width: 40, height: 4, decoration: BoxDecoration(color: const Color(0xFFDDE1EF), borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 16),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Provision Organization', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: Color(0xFF1A1D2E))),
                        Text('INFRASTRUCTURE WORKFLOW', style: TextStyle(fontSize: 10, color: Color(0xFF8A8FA8), fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                      ],
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(color: const Color(0xFFF0F2F8), borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.close, size: 16, color: Color(0xFF8A8FA8)),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Step Tabs
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    _StepTab(label: 'ORGANIZATION', icon: Icons.business, selected: _step == 0, onTap: () => setState(() => _step = 0)),
                    const SizedBox(width: 8),
                    _StepTab(label: 'MANAGER', icon: Icons.shield_outlined, selected: _step == 1, onTap: () => setState(() => _step = 1)),
                    const SizedBox(width: 8),
                    _StepTab(label: 'EMPLOYEE', icon: Icons.person_outline, selected: _step == 2, onTap: () => setState(() => _step = 2)),
                  ],
                ),
              ),

              const SizedBox(height: 4),
              const Divider(height: 1, color: Color(0xFFF0F2F8)),

              // Scrollable Form
              Expanded(
                child: ListView(
                  controller: controller,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  children: [
                    // COMPANY NAME
                    _FieldLabel('COMPANY NAME'),
                    const SizedBox(height: 6),
                    _InputField(hint: 'e.g. Acme Corp Logistics', prefixIcon: Icons.business_center_outlined),

                    const SizedBox(height: 16),

                    // PRIMARY DOMAIN (full width on mobile)
                    _FieldLabel('PRIMARY DOMAIN'),
                    const SizedBox(height: 6),
                    _InputField(hint: 'acme.com', prefixIcon: Icons.link),

                    const SizedBox(height: 16),

                    // INDUSTRY (full width on mobile)
                    _FieldLabel('INDUSTRY'),
                    const SizedBox(height: 6),
                    Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F6FA),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFEEF0F8)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: null,
                          hint: const Text('Select Industry', style: TextStyle(fontSize: 13, color: Color(0xFFB0B5C8))),
                          isExpanded: true,
                          icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFFB0B5C8)),
                          items: ['Technology', 'Logistics', 'Finance', 'Healthcare', 'Retail']
                              .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 13))))
                              .toList(),
                          onChanged: (_) {},
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ADMIN EMAIL (full width on mobile)
                    _FieldLabel('ADMIN EMAIL'),
                    const SizedBox(height: 6),
                    _InputField(hint: 'admin@acme.com', prefixIcon: Icons.email_outlined),

                    const SizedBox(height: 16),

                    // ADMIN PASSWORD (full width on mobile)
                    _FieldLabel('ADMIN PASSWORD'),
                    const SizedBox(height: 6),
                    _InputField(hint: 'Min 6 characters', prefixIcon: Icons.lock_outline, obscure: true),

                    const SizedBox(height: 20),

                    // SUBSCRIPTION PLAN
                    _FieldLabel('SUBSCRIPTION PLAN'),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: plans.map((p) {
                          final bool sel = _selectedPlan == p['key'];
                          return GestureDetector(
                            onTap: () => setState(() => _selectedPlan = p['key']!),
                            child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              decoration: BoxDecoration(
                                color: sel ? const Color(0xFF4F6EF7) : const Color(0xFFF5F6FA),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: sel ? const Color(0xFF4F6EF7) : const Color(0xFFEEF0F8), width: 1.5),
                              ),
                              child: Column(
                                children: [
                                  Text(p['key']!, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: sel ? Colors.white : const Color(0xFF1A1D2E))),
                                  const SizedBox(height: 2),
                                  Text(p['users']!, style: TextStyle(fontSize: 10, color: sel ? Colors.white70 : const Color(0xFF8A8FA8), fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // INITIAL MANAGEMENT expandable
                    _ExpandableSection(
                      title: 'INITIAL MANAGEMENT',
                      subtitle: 'Managers who will oversee operations',
                      expanded: _mgmtExpanded,
                      onTap: () => setState(() => _mgmtExpanded = !_mgmtExpanded),
                    ),

                    if (_mgmtExpanded) ...[
                      const SizedBox(height: 12),
                      _InputField(hint: 'Manager name', prefixIcon: Icons.person_outline),
                      const SizedBox(height: 10),
                      _InputField(hint: 'Manager email', prefixIcon: Icons.email_outlined),
                    ],

                    const SizedBox(height: 12),

                    // FIELD FORCE expandable
                    _ExpandableSection(
                      title: 'FIELD FORCE',
                      subtitle: 'Add initial agents and employees',
                      expanded: _fieldExpanded,
                      onTap: () => setState(() => _fieldExpanded = !_fieldExpanded),
                    ),

                    if (_fieldExpanded) ...[
                      const SizedBox(height: 12),
                      _InputField(hint: 'Employee name', prefixIcon: Icons.badge_outlined),
                      const SizedBox(height: 10),
                      _InputField(hint: 'Employee email', prefixIcon: Icons.email_outlined),
                    ],

                    const SizedBox(height: 24),
                  ],
                ),
              ),

              // Bottom CTA
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Color(0x10000000), blurRadius: 12, offset: Offset(0, -4))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(color: Color(0xFFDDE1EF)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('CANCEL', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF8A8FA8), fontSize: 13)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4F6EF7),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add, size: 16, color: Colors.white),
                            SizedBox(width: 6),
                            Text('ADD ORGANIZATION', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white, fontSize: 12, letterSpacing: 0.5)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// Reusable Widgets
// ─────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF8A8FA8), letterSpacing: 0.5));
  }
}

class _InputField extends StatelessWidget {
  final String hint;
  final IconData prefixIcon;
  final bool obscure;

  const _InputField({required this.hint, required this.prefixIcon, this.obscure = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEF0F8)),
      ),
      child: TextField(
        obscureText: obscure,
        style: const TextStyle(fontSize: 13),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 13, color: Color(0xFFB0B5C8)),
          prefixIcon: Icon(prefixIcon, size: 16, color: const Color(0xFFB0B5C8)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}

class _StepTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _StepTab({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF4F6EF7) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: selected ? Colors.white : const Color(0xFF8A8FA8)),
            const SizedBox(width: 5),
            Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: selected ? Colors.white : const Color(0xFF8A8FA8), letterSpacing: 0.3)),
          ],
        ),
      ),
    );
  }
}

class _ExpandableSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool expanded;
  final VoidCallback onTap;

  const _ExpandableSection({required this.title, required this.subtitle, required this.expanded, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEEF0F8)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: Color(0xFF1A1D2E), letterSpacing: 0.3)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: const TextStyle(fontSize: 11, color: Color(0xFF8A8FA8))),
                ],
              ),
            ),
            Container(
              width: 28, height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFF4F6EF7).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(expanded ? Icons.remove : Icons.add, size: 16, color: const Color(0xFF4F6EF7)),
            ),
          ],
        ),
      ),
    );
  }
}