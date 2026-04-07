import 'package:flutter/material.dart';



// ─── Colors ───────────────────────────────────────────────────────────────────
const kBg       = Color(0xFFF2F4F7);
const kSurface  = Color(0xFFFFFFFF);
const kDark     = Color(0xFF111827);
const kMid      = Color(0xFF6B7280);
const kLight    = Color(0xFF9CA3AF);
const kBorder   = Color(0xFFE5E7EB);
const kPrimary  = Color(0xFF6366F1);
const kGreen    = Color(0xFF10B981);
const kBlue     = Color(0xFF3B82F6);

// ─── Screen ───────────────────────────────────────────────────────────────────
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _openEditProfile() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _EditProfileSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                child: Column(
                  children: [
                    _buildProfileHeroCard(),
                    const SizedBox(height: 16),
                    _buildPersonalInfoCard(),
                    const SizedBox(height: 16),
                    _buildProfessionalCard(),
                    const SizedBox(height: 16),
                    _buildWorkspaceCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Top bar ───────────────────────────────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Row(
        children: [
          _iconBtn(Icons.arrow_back_ios_new_rounded),
          const SizedBox(width: 12),
          const Expanded(
            child: Text('My Profile',
                style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: kDark,
                    letterSpacing: -0.4)),
          ),
          _iconBtn(Icons.more_horiz_rounded),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      width: 38, height: 38,
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: kBorder),
      ),
      child: Icon(icon, size: 16, color: kDark),
    );
  }

  // ── Profile Hero Card ─────────────────────────────────────────────────────
  Widget _buildProfileHeroCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/images/profile.png',
                      width: 72, height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 72, height: 72,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A2E),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: Colors.white, size: 34),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 2, right: 2,
                    child: Container(
                      width: 22, height: 22,
                      decoration: BoxDecoration(
                        color: kSurface,
                        shape: BoxShape.circle,
                        border: Border.all(color: kBorder, width: 1.5),
                      ),
                      child: const Icon(Icons.camera_alt_rounded,
                          size: 12, color: kMid),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              // Name + role
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ReatchAll',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: kDark,
                            letterSpacing: -0.5)),
                    const SizedBox(height: 3),
                    Text('TENANT ADMINS',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: kPrimary,
                            letterSpacing: 0.8)),
                  ],
                ),
              ),
              // Edit Profile button
              GestureDetector(
                onTap: _openEditProfile,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: kPrimary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: kPrimary.withOpacity(0.2)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.edit_outlined, size: 13, color: kPrimary),
                      SizedBox(width: 5),
                      Text('Edit',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: kPrimary)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Meta chips row
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _metaChip(Icons.business_outlined, 'ReatchAll', kMid),
              _metaChip(Icons.location_on_outlined, 'Hyderabad', kMid),
              _metaChip(Icons.verified_outlined, 'Active Account', kGreen,
                  textColor: kGreen,
                  bg: kGreen.withOpacity(0.08),
                  borderColor: kGreen.withOpacity(0.25)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metaChip(IconData icon, String label, Color iconColor,
      {Color? textColor,
      Color? bg,
      Color? borderColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg ?? kBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor ?? kBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: iconColor),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textColor ?? kMid)),
        ],
      ),
    );
  }

  // ── Personal Information ──────────────────────────────────────────────────
  Widget _buildPersonalInfoCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Personal Information'),
          const SizedBox(height: 16),
          // Row 1: Full Name + Email
          Row(
            children: [
              Expanded(
                child: _infoField(
                  label: 'FULL NAME',
                  value: 'ReatchAll',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoField(
                  label: 'EMAIL ADDRESS',
                  value: 'admin@reatchall...',
                  icon: Icons.mail_outline_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Row 2: Phone + Department
          Row(
            children: [
              Expanded(
                child: _infoField(
                  label: 'PHONE NUMBER',
                  value: '9898989888',
                  icon: Icons.phone_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoField(
                  label: 'DEPARTMENT',
                  value: 'admin',
                  icon: Icons.grid_view_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Professional Details ──────────────────────────────────────────────────
  Widget _buildProfessionalCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Professional Details'),
          const SizedBox(height: 16),
          // Row 1: Tenant ID + Join Date
          Row(
            children: [
              Expanded(
                child: _infoField(
                  label: 'TENANT ID',
                  value: '#TNT-90210-TF',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoField(
                  label: 'JOIN DATE',
                  value: 'Jan 15, 2026',
                  icon: Icons.calendar_today_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Workspace Region — full width
          _infoField(
            label: 'WORKSPACE REGION',
            value: 'US East (N. Virginia)',
            icon: Icons.location_on_outlined,
          ),
          const SizedBox(height: 12),
          // Row 2: Primary Access Node + License Key
          Row(
            children: [
              Expanded(
                child: _infoField(
                  label: 'PRIMARY ACCESS NODE',
                  value: 'Manhattan HQ Node',
                  icon: Icons.grid_view_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoField(
                  label: 'LICENSE KEY',
                  value: '****-****-X9Y2',
                  icon: Icons.key_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Compliance Standard — full width
          _infoField(
            label: 'COMPLIANCE STANDARD',
            value: 'SOC 2 Type II',
            icon: Icons.verified_outlined,
            iconColor: kGreen,
          ),
        ],
      ),
    );
  }

  // ── Tenant Workspace Information ──────────────────────────────────────────
  Widget _buildWorkspaceCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Tenant Workspace Information'),
          const SizedBox(height: 16),
          // Workspace Domain — full width, blue tint
          _infoField(
            label: 'WORKSPACE DOMAIN',
            value: 'trackforce.io',
            icon: Icons.language_rounded,
            iconColor: kBlue,
            valueTint: kBlue,
            bg: kBlue.withOpacity(0.05),
            borderColor: kBlue.withOpacity(0.18),
          ),
          const SizedBox(height: 12),
          // Subscription Tier + Total Licenses
          Row(
            children: [
              Expanded(
                child: _infoField(
                  label: 'SUBSCRIPTION TIER',
                  value: 'Enterprise Plus',
                  icon: Icons.verified_outlined,
                  iconColor: kGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoField(
                  label: 'TOTAL LICENSES',
                  value: '1,250 Active Users',
                  icon: Icons.people_outline_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Billing Cycle — full width
          _infoField(
            label: 'BILLING CYCLE',
            value: 'Renews Dec 31, 2026',
            icon: Icons.calendar_month_outlined,
          ),
        ],
      ),
    );
  }

  // ── Shared widgets ────────────────────────────────────────────────────────
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kBorder.withOpacity(0.7)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 12,
              offset: const Offset(0, 3)),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title,
        style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: kDark,
            letterSpacing: -0.2));
  }

  Widget _infoField({
    required String label,
    required String value,
    IconData? icon,
    Color? iconColor,
    Color? valueTint,
    Color? bg,
    Color? borderColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: bg ?? kBg,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: borderColor ?? kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: kLight,
                  letterSpacing: 0.8)),
          const SizedBox(height: 5),
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 13, color: iconColor ?? kMid),
                const SizedBox(width: 5),
              ],
              Expanded(
                child: Text(
                  value,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: valueTint ?? kDark),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Edit Profile Bottom Sheet ────────────────────────────────────────────────
class _EditProfileSheet extends StatefulWidget {
  const _EditProfileSheet();
  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  bool _obscurePw = true;

  final _nameCtrl    = TextEditingController(text: 'ReatchAll');
  final _companyCtrl = TextEditingController(text: 'ReatchAll');
  final _emailCtrl   = TextEditingController(text: 'admin@reatchall.com');
  final _pwCtrl      = TextEditingController();
  final _deptCtrl    = TextEditingController(text: 'admin');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _companyCtrl.dispose();
    _emailCtrl.dispose();
    _pwCtrl.dispose();
    _deptCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottom + 24),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            // Drag handle
            Center(
              child: Container(
                width: 38, height: 4,
                decoration: BoxDecoration(
                  color: kBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Header
            Row(
              children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    color: kPrimary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.edit_outlined,
                      color: kPrimary, size: 20),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Edit Profile',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: kDark,
                            letterSpacing: -0.3)),
                    Text('Update your personal details',
                        style: TextStyle(fontSize: 12, color: kLight)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Avatar row
            Center(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.asset(
                      'assets/images/profile.png',
                      width: 80, height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 80, height: 80,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A2E),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: Colors.white, size: 38),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 2, right: 2,
                    child: Container(
                      width: 26, height: 26,
                      decoration: BoxDecoration(
                        color: kPrimary,
                        shape: BoxShape.circle,
                        border: Border.all(color: kSurface, width: 2),
                      ),
                      child: const Icon(Icons.camera_alt_rounded,
                          size: 13, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            // Fields
            _sheetField(label: 'Full Name', ctrl: _nameCtrl,
                icon: Icons.person_outline_rounded),
            const SizedBox(height: 14),
            _sheetField(label: 'Company Name', ctrl: _companyCtrl,
                icon: Icons.business_outlined),
            const SizedBox(height: 14),
            _sheetField(label: 'Email Address', ctrl: _emailCtrl,
                icon: Icons.mail_outline_rounded,
                keyboard: TextInputType.emailAddress),
            const SizedBox(height: 14),
            _sheetField(
              label: 'Password',
              ctrl: _pwCtrl,
              icon: Icons.lock_outline_rounded,
              hint: 'Enter new password',
              obscure: _obscurePw,
              suffix: GestureDetector(
                onTap: () => setState(() => _obscurePw = !_obscurePw),
                child: Icon(
                  _obscurePw
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 18, color: kLight,
                ),
              ),
            ),
            const SizedBox(height: 14),
            _sheetField(label: 'Department', ctrl: _deptCtrl,
                icon: Icons.grid_view_rounded),
            const SizedBox(height: 28),
            // Buttons
            Row(
              children: [
                // Cancel
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: kBg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: kBorder),
                      ),
                      child: const Center(
                        child: Text('Cancel',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: kMid)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Save Changes
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: kPrimary.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_rounded,
                              color: Colors.white, size: 17),
                          SizedBox(width: 7),
                          Text('Save Changes',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sheetField({
    required String label,
    required TextEditingController ctrl,
    required IconData icon,
    String? hint,
    bool obscure = false,
    TextInputType? keyboard,
    Widget? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: kMid,
                letterSpacing: 0.2)),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          obscureText: obscure,
          keyboardType: keyboard,
          style: const TextStyle(
              fontSize: 13, color: kDark, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: kLight, fontSize: 13),
            filled: true,
            fillColor: kSurface,
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 12, right: 8),
              child: Icon(icon, size: 18, color: kLight),
            ),
            prefixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
            suffixIcon: suffix,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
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
              borderSide: const BorderSide(color: kPrimary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}