import 'package:flutter/material.dart';

void main() => runApp(const PlatformSettingsApp());

class PlatformSettingsApp extends StatelessWidget {
  const PlatformSettingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Platform Settings',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F6EF7)),
        useMaterial3: true,
      ),
      home: const GlobalPlatformSettingsScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────
class GlobalPlatformSettingsScreen extends StatefulWidget {
  const GlobalPlatformSettingsScreen({super.key});

  @override
  State<GlobalPlatformSettingsScreen> createState() =>
      _GlobalPlatformSettingsScreenState();
}

class _GlobalPlatformSettingsScreenState
    extends State<GlobalPlatformSettingsScreen> {
  int _tabIndex = 0;
  bool _maintenanceMode = false;
  bool _globalEmailNotifications = false;

  final List<_TabItem> _tabs = const [
    _TabItem(label: 'GENERAL CONFIGURATION', icon: Icons.language_outlined),
    _TabItem(label: 'API & INTEGRATIONS', icon: Icons.grid_view_outlined),
    _TabItem(label: 'MOBILE APP SETTINGS', icon: Icons.phone_iphone_outlined),
    _TabItem(label: 'DATABASE ANALYTICS', icon: Icons.bar_chart_outlined),
  ];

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
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4F6EF7),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: const Icon(Icons.settings_outlined,
                            color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Global Platform Settings',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1D2E),
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Padding(
                    padding: EdgeInsets.only(left: 52),
                    child: Text(
                      'Configure core platform behavior, API keys,\nand system-wide defaults.',
                      style: TextStyle(
                          fontSize: 11.5,
                          color: Color(0xFF8A8FA8),
                          height: 1.45),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Reset + Save buttons row ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.refresh_outlined,
                          size: 15, color: Color(0xFF6B7080)),
                      label: const Text(
                        'RESET DEFAULTS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF6B7080),
                          letterSpacing: 0.4,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFFDDE1EF)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.save_outlined,
                          size: 15, color: Colors.white),
                      label: const Text(
                        'SAVE CHANGES',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.4,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F6EF7),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11)),
                        elevation: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Tab Bar (horizontal scroll) ──
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                itemCount: _tabs.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final selected = _tabIndex == i;
                  return GestureDetector(
                    onTap: () => setState(() => _tabIndex = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 0),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF4F6EF7)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFF4F6EF7)
                              : const Color(0xFFEEF0F8),
                        ),
                        boxShadow: selected
                            ? [
                                BoxShadow(
                                  color: const Color(0xFF4F6EF7)
                                      .withOpacity(0.25),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                )
                              ]
                            : [],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _tabs[i].icon,
                            size: 14,
                            color: selected
                                ? Colors.white
                                : const Color(0xFF8A8FA8),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _tabs[i].label,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF8A8FA8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // ── Content ──
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
                children: [
                  // ── General Settings Card ──
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section title
                        Row(
                          children: const [
                            Icon(Icons.bolt_rounded,
                                color: Color(0xFFFF9500), size: 20),
                            SizedBox(width: 8),
                            Text(
                              'General Settings',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF1A1D2E),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // PLATFORM NAME — full width on mobile
                        _FieldLabel('PLATFORM NAME'),
                        const SizedBox(height: 6),
                        _InputBox(value: 'TrackForce SaaS'),

                        const SizedBox(height: 16),

                        // DEFAULT PLATFORM CURRENCY — full width on mobile
                        _FieldLabel('DEFAULT PLATFORM CURRENCY'),
                        const SizedBox(height: 6),
                        _DropdownBox(value: 'USD (\$)'),

                        const SizedBox(height: 20),

                        // Toggle rows
                        _ToggleRow(
                          icon: Icons.calendar_view_month_outlined,
                          iconColor: const Color(0xFF4F6EF7),
                          iconBg: const Color(0xFFEEF1FF),
                          title: 'MAINTENANCE MODE',
                          subtitle:
                              'Disables access for all non-admin users across the platform.',
                          value: _maintenanceMode,
                          onChanged: (v) =>
                              setState(() => _maintenanceMode = v),
                        ),

                        const SizedBox(height: 10),

                        _ToggleRow(
                          icon: Icons.email_outlined,
                          iconColor: const Color(0xFF34C759),
                          iconBg: const Color(0xFFE8FAF0),
                          title: 'ENABLE GLOBAL EMAIL NOTIFICATIONS',
                          subtitle:
                              'Allows platform to send welcome emails and daily reports automatically.',
                          value: _globalEmailNotifications,
                          onChanged: (v) =>
                              setState(() => _globalEmailNotifications = v),
                        ),
                      ],
                    ),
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
// HELPER WIDGETS
// ─────────────────────────────────────────────

class _TabItem {
  final String label;
  final IconData icon;
  const _TabItem({required this.label, required this.icon});
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w700,
        color: Color(0xFF8A8FA8),
        letterSpacing: 0.5,
      ),
    );
  }
}

class _InputBox extends StatelessWidget {
  final String value;
  const _InputBox({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEF0F8)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          value,
          style: const TextStyle(
            fontSize: 13.5,
            color: Color(0xFF1A1D2E),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _DropdownBox extends StatelessWidget {
  final String value;
  const _DropdownBox({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEF0F8)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13.5,
                color: Color(0xFF1A1D2E),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down,
              size: 18, color: Color(0xFFB0B5C8)),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEF0F8)),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 12),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1D2E),
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF8A8FA8),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Toggle
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFF4F6EF7),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: const Color(0xFFDDE1EF),
            ),
          ),
        ],
      ),
    );
  }
}