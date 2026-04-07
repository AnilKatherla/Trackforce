import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'System Settings',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         scaffoldBackgroundColor: const Color(0xFFF2F4F7),
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B82F6)),
//         useMaterial3: true,
//       ),
//       home: const SystemSettingsScreen(),
//     );
//   }
// }

// ─── Colors ───────────────────────────────────────────────────────────────────

const kBg        = Color(0xFFF2F4F7);
const kSurface   = Color(0xFFFFFFFF);
const kTextDark  = Color(0xFF111827);
const kTextMid   = Color(0xFF6B7280);
const kTextLight = Color(0xFF9CA3AF);
const kBorder    = Color(0xFFE5E7EB);
const kPrimary   = Color(0xFF1F2937);
const kBlue      = Color(0xFF3B82F6);
const kRed       = Color(0xFFEF4444);
const kGreen     = Color(0xFF10B981);
const kPremium   = Color(0xFF6366F1);

// ─── Screen ───────────────────────────────────────────────────────────────────

class SystemSettingsScreen extends StatefulWidget {
  const SystemSettingsScreen({super.key});

  @override
  State<SystemSettingsScreen> createState() => _SystemSettingsScreenState();
}

class _SystemSettingsScreenState extends State<SystemSettingsScreen> {
  bool _showCurrent = false;
  bool _showNew     = false;
  bool _showConfirm = false;

  String _timezone = 'Central Standard Time (CST)';
  String _language = 'English (US)';

  final _companyCtrl   = TextEditingController(text: 'quarinom solutions');
  final _emailCtrl     = TextEditingController(text: 'nareshnareshyadav20@gmail.com');
  final _addressCtrl   = TextEditingController(text: 'hyderabad ,cyber towerr');
  final _currentPwCtrl = TextEditingController();
  final _newPwCtrl     = TextEditingController();
  final _confirmPwCtrl = TextEditingController();

  @override
  void dispose() {
    _companyCtrl.dispose();
    _emailCtrl.dispose();
    _addressCtrl.dispose();
    _currentPwCtrl.dispose();
    _newPwCtrl.dispose();
    _confirmPwCtrl.dispose();
    super.dispose();
  }

  // ── Open beautiful bottom-sheet dropdown ──────────────────────────────────

  void _openDropdown({
    required BuildContext ctx,
    required String title,
    required List<String> items,
    required String selected,
    required ValueChanged<String> onSelect,
  }) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _DropdownSheet(
        title: title,
        items: items,
        selected: selected,
        onSelect: (val) {
          onSelect(val);
          Navigator.pop(ctx);
        },
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                child: Column(
                  children: [
                    _buildGeneralInfo(),
                    const SizedBox(height: 16),
                    _buildSecurity(),
                    const SizedBox(height: 16),
                    _buildLocalization(context),
                    const SizedBox(height: 16),
                    _buildAccountSettings(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      color: kBg,
      child: Row(
        children: [
          _iconBtn(Icons.arrow_back_ios_new_rounded, () {}),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'System Settings',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: kTextDark,
                    letterSpacing: -0.4,
                  ),
                ),
                Text(
                  'Configure platform instances and workspace preferences.',
                  style: TextStyle(fontSize: 11, color: kTextLight),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          _iconBtn(Icons.more_horiz_rounded, () {}),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: kBorder),
        ),
        child: Icon(icon, size: 16, color: kTextDark),
      ),
    );
  }

  // ── Shared helpers ────────────────────────────────────────────────────────

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kBorder.withOpacity(0.6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionHeader({
    required String title,
    required String subtitle,
    required Color iconBg,
    required IconData icon,
    required Color iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: kTextDark,
                      letterSpacing: -0.2)),
              const SizedBox(height: 2),
              Text(subtitle,
                  style: const TextStyle(fontSize: 12, color: kTextMid)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 7),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: kTextLight,
            letterSpacing: 0.9,
          ),
        ),
      );

  // White input field
  Widget _field({
    required TextEditingController controller,
    String? hint,
    int maxLines = 1,
    bool obscure = false,
    bool showToggle = false,
    VoidCallback? onToggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      maxLines: maxLines,
      style: const TextStyle(
          fontSize: 13, color: kTextDark, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: kTextLight, fontSize: 13),
        filled: true,
        fillColor: kSurface, // WHITE — overrides any theme dark fill
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: kBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: kBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: kBlue, width: 1.5),
        ),
        suffixIcon: showToggle
            ? GestureDetector(
                onTap: onToggle,
                child: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 18,
                  color: kTextLight,
                ),
              )
            : null,
      ),
    );
  }

  // White dropdown trigger tile (tappable, no Flutter default dropdown)
  Widget _dropdownTile({
    required String value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: kSurface, // WHITE background
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kBorder),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                    fontSize: 13,
                    color: kTextDark,
                    fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.keyboard_arrow_down_rounded,
                  size: 16, color: kTextMid),
            ),
          ],
        ),
      ),
    );
  }

  Widget _saveBtn({
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.28),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.save_outlined,
                  color: Colors.white, size: 15),
              const SizedBox(width: 7),
              Text(label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }

  // ── 1  General Information ────────────────────────────────────────────────

  Widget _buildGeneralInfo() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            title: 'General Information',
            subtitle:
                'Configure your company profile and basic information.',
            iconBg: const Color(0xFFEEF2FF),
            icon: Icons.domain_rounded,
            iconColor: kPremium,
          ),
          const SizedBox(height: 18),

          // Company identity tile — uses your asset image
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kSurface, // WHITE
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kBorder),
            ),
            child: Row(
              children: [
                // Asset image — add assets/images/company_logo.png to pubspec
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/company_logo.png',
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    // Fallback if asset not yet registered
                    errorBuilder: (_, __, ___) => Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F4FF),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: kBorder),
                      ),
                      child: const Icon(
                        Icons.business_rounded,
                        size: 28,
                        color: kPremium,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'quarinom solutions',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: kTextDark,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: kPremium.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Premium Account',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: kPremium,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),
          _label('COMPANY NAME'),
          _field(controller: _companyCtrl),
          const SizedBox(height: 14),
          _label('OFFICIAL EMAIL'),
          _field(controller: _emailCtrl),
          const SizedBox(height: 14),
          _label('HQ ADDRESS'),
          _field(controller: _addressCtrl, maxLines: 3),
          const SizedBox(height: 20),
          _saveBtn(
              label: 'Save General Info',
              color: kPrimary,
              onTap: () {}),
        ],
      ),
    );
  }

  // ── 2  Security & Passwords ───────────────────────────────────────────────

  Widget _buildSecurity() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            title: 'Security & Passwords',
            subtitle:
                'Manage passwords, 2FA, and authentication policies.',
            iconBg: const Color(0xFFFEE2E2),
            icon: Icons.lock_outline_rounded,
            iconColor: kRed,
          ),
          const SizedBox(height: 18),
          _label('CURRENT PASSWORD'),
          _field(
            controller: _currentPwCtrl,
            hint: 'Enter current password',
            obscure: !_showCurrent,
            showToggle: true,
            onToggle: () =>
                setState(() => _showCurrent = !_showCurrent),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('NEW PASSWORD'),
                    _field(
                      controller: _newPwCtrl,
                      hint: 'Create new password',
                      obscure: !_showNew,
                      showToggle: true,
                      onToggle: () =>
                          setState(() => _showNew = !_showNew),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('CONFIRM PASSWORD'),
                    _field(
                      controller: _confirmPwCtrl,
                      hint: 'Confirm new password',
                      obscure: !_showConfirm,
                      showToggle: true,
                      onToggle: () =>
                          setState(() => _showConfirm = !_showConfirm),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _saveBtn(
              label: 'Update Password', color: kRed, onTap: () {}),
        ],
      ),
    );
  }

  // ── 3  Localization & Region ──────────────────────────────────────────────

  Widget _buildLocalization(BuildContext ctx) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            title: 'Localization & Region',
            subtitle:
                'Set regional preferences, language, and timezone.',
            iconBg: const Color(0xFFEFF6FF),
            icon: Icons.language_rounded,
            iconColor: kBlue,
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              // Timezone dropdown
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('TIMEZONE'),
                    _dropdownTile(
                      value: _timezone,
                      onTap: () => _openDropdown(
                        ctx: ctx,
                        title: 'Select Timezone',
                        items: const [
                          'Central Standard Time (CST)',
                          'Eastern Standard Time (EST)',
                          'Pacific Standard Time (PST)',
                          'India Standard Time (IST)',
                          'Greenwich Mean Time (GMT)',
                        ],
                        selected: _timezone,
                        onSelect: (v) =>
                            setState(() => _timezone = v),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Language dropdown
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('LANGUAGE'),
                    _dropdownTile(
                      value: _language,
                      onTap: () => _openDropdown(
                        ctx: ctx,
                        title: 'Select Language',
                        items: const [
                          'English (US)',
                          'English (UK)',
                          'Spanish',
                          'French',
                          'Hindi',
                          'Telugu',
                        ],
                        selected: _language,
                        onSelect: (v) =>
                            setState(() => _language = v),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _saveBtn(
              label: 'Save Localization',
              color: kBlue,
              onTap: () {}),
        ],
      ),
    );
  }

  // ── 4  Account Settings ───────────────────────────────────────────────────

  Widget _buildAccountSettings() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            title: 'Account Settings',
            subtitle:
                'Manage account status, feature flags, and data exports.',
            iconBg: const Color(0xFFECFDF5),
            icon: Icons.manage_accounts_outlined,
            iconColor: kGreen,
          ),
          const SizedBox(height: 18),

          // Action tiles
          Row(
            children: [
              Expanded(
                child: _actionTile(
                  icon: Icons.show_chart_rounded,
                  iconBg: const Color(0xFFEEF2FF),
                  iconColor: kPremium,
                  title: 'Active Sessions',
                  subtitle:
                      'Manage devices logged into your account.',
                  btnLabel: 'Sign Out All Managers',
                  btnColor: kPremium,
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _actionTile(
                  icon: Icons.download_outlined,
                  iconBg: const Color(0xFFECFDF5),
                  iconColor: kGreen,
                  title: 'Data Export',
                  subtitle:
                      'Download a complete backup of workspace data.',
                  btnLabel: 'Request Data Export',
                  btnColor: kGreen,
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Account Status
          _label('ACCOUNT STATUS'),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: kSurface, // WHITE
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kBorder),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: kRed, shape: BoxShape.circle),
                ),
                const SizedBox(width: 10),
                const Text('Suspended',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: kTextDark)),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Feature Flags
          _label('AVAILABLE FEATURE FLAGS'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _chip('API Access'),
              _chip('Beta Features'),
              _chip('Premium Support'),
              _chip('Multi-region'),
            ],
          ),
          const SizedBox(height: 20),
          _saveBtn(
              label: 'Save Account Preferences',
              color: kGreen,
              onTap: () {}),
        ],
      ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String btnLabel,
    required Color btnColor,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kSurface, // WHITE
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 10),
          Text(title,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: kTextDark)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(
                  fontSize: 10, color: kTextMid, height: 1.4),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: btnColor),
              ),
              child: Center(
                child: Text(
                  btnLabel,
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: btnColor),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: kGreen,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Colors.white)),
    );
  }
}

// ─── Bottom-sheet Dropdown ────────────────────────────────────────────────────

class _DropdownSheet extends StatelessWidget {
  final String title;
  final List<String> items;
  final String selected;
  final ValueChanged<String> onSelect;

  const _DropdownSheet({
    required this.title,
    required this.items,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 28,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: kBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(title,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: kTextDark)),
          const SizedBox(height: 14),
          ...items.map((item) {
            final isSel = item == selected;
            return GestureDetector(
              onTap: () => onSelect(item),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 13),
                decoration: BoxDecoration(
                  color: isSel
                      ? kBlue.withOpacity(0.07)
                      : kSurface, // WHITE
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSel ? kBlue : kBorder,
                    width: isSel ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSel
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isSel ? kBlue : kTextDark,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isSel)
                      const Icon(Icons.check_circle_rounded,
                          size: 18, color: kBlue),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}