import 'package:flutter/material.dart';

void main() => runApp(const RolesApp());

class RolesApp extends StatelessWidget {
  const RolesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roles & Permissions',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F6EF7)),
        useMaterial3: true,
      ),
      home: const RolesScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────────
class RoleData {
  final String title;
  final String category;
  final Color categoryColor;
  final String description;
  final int totalActive;
  final Color accentColor;
  final Color topBarColor;
  final Color iconBgColor;
  final IconData icon;

  const RoleData({
    required this.title,
    required this.category,
    required this.categoryColor,
    required this.description,
    required this.totalActive,
    required this.accentColor,
    required this.topBarColor,
    required this.iconBgColor,
    required this.icon,
  });
}

const List<RoleData> roles = [
  RoleData(
    title: 'Tenant Admin',
    category: 'ORGANIZATION',
    categoryColor: Color(0xFF6B5CE7),
    description:
        'Organization administrator managing their own company, employees, and settings.',
    totalActive: 3,
    accentColor: Color(0xFF6B5CE7),
    topBarColor: Color(0xFFE8E4FF),
    iconBgColor: Color(0xFFF0EEFF),
    icon: Icons.shield_outlined,
  ),
  RoleData(
    title: 'Manager',
    category: 'TEAM',
    categoryColor: Color(0xFF34C759),
    description:
        'Team lead managing field executive performance, routes, and tasks.',
    totalActive: 17,
    accentColor: Color(0xFF34C759),
    topBarColor: Color(0xFFD6F5E0),
    iconBgColor: Color(0xFFE8FAF0),
    icon: Icons.people_outline,
  ),
  RoleData(
    title: 'Employee',
    category: 'INDIVIDUAL',
    categoryColor: Color(0xFFFF9500),
    description:
        'Field executive performing store visits, tracking movements, and collecting orders.',
    totalActive: 13,
    accentColor: Color(0xFFFF9500),
    topBarColor: Color(0xFFFFEDD5),
    iconBgColor: Color(0xFFFFF3E0),
    icon: Icons.key_outlined,
  ),
];

// ─────────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────────
class RolesScreen extends StatefulWidget {
  const RolesScreen({super.key});

  @override
  State<RolesScreen> createState() => _RolesScreenState();
}

class _RolesScreenState extends State<RolesScreen> {
  int _tabIndex = 0;
  final List<String> _tabs = ['ROLES', 'PERMISSIONS', 'AUDIT LOG'];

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
                children: const [
                  Text(
                    'Roles & Permissions',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1D2E),
                      letterSpacing: -0.3,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'MANAGE PLATFORM ACCESS & SECURITY LEVELS',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF8A8FA8),
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Tab Bar ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  children: List.generate(_tabs.length, (i) {
                    final selected = _tabIndex == i;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _tabIndex = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(9),
                            boxShadow: selected
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    )
                                  ]
                                : [],
                          ),
                          child: Text(
                            _tabs[i],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                              color: selected
                                  ? const Color(0xFF1A1D2E)
                                  : const Color(0xFFB0B5C8),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 18),

            // ── Role Cards List ──
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                itemCount: roles.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) =>
                    _RoleCard(role: roles[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ROLE CARD
// ─────────────────────────────────────────────
class _RoleCard extends StatelessWidget {
  final RoleData role;
  const _RoleCard({required this.role});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Colored top accent bar ──
          Container(height: 5, color: role.topBarColor),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Top row: TOTAL ACTIVE label + count + icon ──
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'TOTAL ACTIVE',
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFB0B5C8),
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${role.totalActive}',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1A1D2E),
                              height: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Icon badge
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: role.iconBgColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(role.icon, color: role.accentColor, size: 22),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // ── Role title + category ──
                Text(
                  role.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1D2E),
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  role.category,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: role.categoryColor,
                    letterSpacing: 0.8,
                  ),
                ),

                const SizedBox(height: 12),

                // ── Description ──
                Text(
                  role.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7080),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 16),

                // ── Personnel Preview avatars ──
                Row(
                  children: [
                    ..._buildAvatars(role.accentColor),
                    const SizedBox(width: 8),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F2F8),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE0E3EF)),
                      ),
                      child: const Icon(Icons.add, size: 14, color: Color(0xFFB0B5C8)),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'PERSONNEL PREVIEW',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFB0B5C8),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),

          // ── View Details Button ──
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: role.accentColor,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(18),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'VIEW DETAILS',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_ios, size: 12, color: Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildAvatars(Color color) {
    const labels = ['A', 'B', 'C', 'D'];
    return labels.map((l) {
      return Container(
        width: 28,
        height: 28,
        margin: const EdgeInsets.only(right: 4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.25), width: 1),
        ),
        child: Center(
          child: Text(
            l,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
      );
    }).toList();
  }
}