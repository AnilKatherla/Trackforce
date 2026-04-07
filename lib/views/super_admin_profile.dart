import 'package:flutter/material.dart';

void main() {
  runApp(const TrackforceApp());
}

class TrackforceApp extends StatelessWidget {
  const TrackforceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trackforce Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
      ),
      home: const ProfilePage(),
    );
  }
}

// ─────────────────────────────────────────────
//  PROFILE PAGE
// ─────────────────────────────────────────────
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Editable fields
  String fullName = '';
  String email = '';
  String phone = '';
  String department = '';

  // Password visibility
  bool _showCurrent = false;
  bool _showNew = false;
  bool _showConfirm = false;

  final _currentPwCtrl = TextEditingController();
  final _newPwCtrl = TextEditingController();
  final _confirmPwCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  // ── Edit Profile Bottom Sheet ──────────────────
  void _openEditProfile() {
    final nameCtrl = TextEditingController(text: fullName);
    final emailCtrl = TextEditingController(text: email);
    final phoneCtrl = TextEditingController(text: phone);
    final deptCtrl = TextEditingController(text: department);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _EditProfileSheet(
        nameCtrl: nameCtrl,
        emailCtrl: emailCtrl,
        phoneCtrl: phoneCtrl,
        deptCtrl: deptCtrl,
        onSave: () {
          setState(() {
            fullName = nameCtrl.text;
            email = emailCtrl.text;
            phone = phoneCtrl.text;
            department = deptCtrl.text;
          });
          Navigator.pop(context);
          _showSnack('Profile updated successfully');
        },
      ),
    );
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFF6C63FF),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Header ──────────────────────────────
              _HeaderCard(onEditTap: _openEditProfile),
              const SizedBox(height: 16),

              // ── Personal Information ─────────────────
              _SectionCard(
                title: 'Personal Information',
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _InfoField(
                            label: 'FULL NAME',
                            value: fullName,
                            icon: Icons.person_outline,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _InfoField(
                            label: 'EMAIL ADDRESS',
                            value: email,
                            icon: Icons.mail_outline,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _InfoField(
                            label: 'PHONE NUMBER',
                            value: phone,
                            icon: Icons.phone_outlined,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _InfoField(
                            label: 'DEPARTMENT',
                            value: department,
                            icon: Icons.business_outlined,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── Platform Privileges ──────────────────
              _SectionCard(
                title: 'Platform Privileges & Details',
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _InfoField(
                            label: 'SUPERADMIN UID',
                            value: 'SYS-ROOT-001',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _InfoField(
                            label: 'JOIN DATE',
                            value: 'Jan 15, 2026',
                            icon: Icons.calendar_today_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _InfoField(
                      label: 'DEPLOYMENT HUB',
                      value: 'US East (N. Virginia)',
                      icon: Icons.location_on_outlined,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _InfoField(
                            label: 'GLOBAL CONTROL NODE',
                            value: 'Manhattan HQ Node',
                            icon: Icons.router_outlined,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _InfoField(
                            label: 'MASTER ACCESS KEY',
                            value: '****-****-X9Y2',
                            icon: Icons.key_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _InfoField(
                      label: 'COMPLIANCE STANDARD',
                      value: 'SOC 2 Type II & ISO 27001',
                      icon: Icons.verified_outlined,
                      iconColor: const Color(0xFF22C55E),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── Platform Management Configuration ────
              _SectionCard(
                title: 'Platform Management Configuration',
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _InfoField(
                            label: 'DEPLOYMENT DOMAIN',
                            value: 'admin.trackforce.io',
                            icon: Icons.language,
                            valueColor: const Color(0xFF6C63FF),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _InfoField(
                            label: 'ACCESS LEVEL',
                            value: 'System Administrator',
                            icon: Icons.shield_outlined,
                            iconColor: const Color(0xFF22C55E),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _InfoField(
                            label: 'SYSTEM NODES',
                            value: 'Global Infrastructure',
                            icon: Icons.hub_outlined,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _InfoField(
                            label: 'NEXT AUDIT',
                            value: 'Dec 31, 2026',
                            icon: Icons.event_outlined,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── Secure Credentials Management ────────
              _SectionCard(
                title: 'Secure Credentials Management',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _CredLabel(
                      icon: Icons.mail_outline,
                      label: 'Update Email',
                      iconColor: const Color(0xFF6C63FF),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _emailCtrl,
                      decoration: _inputDeco('Enter new email'),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CredLabel(
                                icon: Icons.key_outlined,
                                label: 'Current Password',
                                iconColor: const Color(0xFFF59E0B),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                controller: _currentPwCtrl,
                                obscureText: !_showCurrent,
                                decoration: _inputDeco(
                                  'Enter current password',
                                  suffix: IconButton(
                                    icon: Icon(
                                      _showCurrent
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 18,
                                      color: Colors.grey,
                                    ),
                                    onPressed: () => setState(
                                        () => _showCurrent = !_showCurrent),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CredLabel(
                                icon: Icons.shield_outlined,
                                label: 'New Password',
                                iconColor: const Color(0xFF22C55E),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                controller: _newPwCtrl,
                                obscureText: !_showNew,
                                decoration: _inputDeco(
                                  'Enter new password',
                                  suffix: IconButton(
                                    icon: Icon(
                                      _showNew
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 18,
                                      color: Colors.grey,
                                    ),
                                    onPressed: () =>
                                        setState(() => _showNew = !_showNew),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CredLabel(
                                icon: Icons.shield_outlined,
                                label: 'Confirm Password',
                                iconColor: const Color(0xFF22C55E),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                controller: _confirmPwCtrl,
                                obscureText: !_showConfirm,
                                decoration: _inputDeco(
                                  'Confirm new password',
                                  suffix: IconButton(
                                    icon: Icon(
                                      _showConfirm
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 18,
                                      color: Colors.grey,
                                    ),
                                    onPressed: () => setState(
                                        () => _showConfirm = !_showConfirm),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () => _showSnack('Credentials updated!'),
                        icon: const Icon(Icons.save_outlined,
                            size: 18, color: Colors.white),
                        label: const Text(
                          'Update Credentials',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6C63FF),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String hint, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFADB5BD), fontSize: 13),
      filled: true,
      fillColor: const Color(0xFFF8F9FB),
      suffixIcon: suffix,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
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
        borderSide:
            const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  HEADER CARD
// ─────────────────────────────────────────────
class _HeaderCard extends StatelessWidget {
  final VoidCallback onEditTap;
  const _HeaderCard({required this.onEditTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top row: avatar + edit button
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F2F8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.person_outline,
                        size: 30, color: Color(0xFF94A3B8)),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: const Color(0xFFF0F2F8), width: 2),
                      ),
                      child: const Icon(Icons.camera_alt_outlined,
                          size: 10, color: Color(0xFF64748B)),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              GestureDetector(
                onTap: onEditTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F2F8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.edit_outlined,
                          size: 14, color: Color(0xFF64748B)),
                      SizedBox(width: 4),
                      Text(
                        'Edit Profile',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // ── Role title
          const Text(
            'SUPER ADMINISTRATOR',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF6C63FF),
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 8),
          // ── Icons + badge row
          Row(
            children: [
              const Icon(Icons.work_outline,
                  size: 15, color: Color(0xFF94A3B8)),
              const SizedBox(width: 6),
              const Icon(Icons.location_on_outlined,
                  size: 15, color: Color(0xFF94A3B8)),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.verified_user_outlined,
                        size: 11, color: Color(0xFF22C55E)),
                    SizedBox(width: 3),
                    Text(
                      'Active Account',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF22C55E),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  SECTION CARD
// ─────────────────────────────────────────────
class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4))
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  INFO FIELD
// ─────────────────────────────────────────────
class _InfoField extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final Color? valueColor;

  const _InfoField({
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w700,
            color: Color(0xFF94A3B8),
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FB),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(icon,
                    size: 14,
                    color: iconColor ?? const Color(0xFF94A3B8)),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  value.isEmpty ? '—' : value,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: valueColor ?? const Color(0xFF374151),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  CREDENTIAL LABEL
// ─────────────────────────────────────────────
class _CredLabel extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  const _CredLabel(
      {required this.icon,
      required this.label,
      required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  EDIT PROFILE BOTTOM SHEET (POP-UP)
// ─────────────────────────────────────────────
class _EditProfileSheet extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController phoneCtrl;
  final TextEditingController deptCtrl;
  final VoidCallback onSave;

  const _EditProfileSheet({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.phoneCtrl,
    required this.deptCtrl,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.88,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, scrollCtrl) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              // ── Drag handle
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 4),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // ── Header
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F2F8),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.edit_outlined,
                          size: 18, color: Color(0xFF6C63FF)),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F2F8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.close,
                            size: 16, color: Color(0xFF64748B)),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFF0F2F8)),
              // ── Form
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollCtrl,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar
                      Center(
                        child: Stack(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0F2F8),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: const Icon(Icons.person_outline,
                                  size: 40, color: Color(0xFF94A3B8)),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6C63FF),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white, width: 2),
                                ),
                                child: const Icon(
                                    Icons.camera_alt_outlined,
                                    size: 14,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      _SheetField(
                          ctrl: nameCtrl,
                          label: 'Full Name',
                          hint: 'Enter your full name',
                          icon: Icons.person_outline),
                      const SizedBox(height: 16),
                      _SheetField(
                          ctrl: emailCtrl,
                          label: 'Email Address',
                          hint: 'Enter email address',
                          icon: Icons.mail_outline,
                          keyboardType: TextInputType.emailAddress),
                      const SizedBox(height: 16),
                      _SheetField(
                          ctrl: phoneCtrl,
                          label: 'Phone Number',
                          hint: 'Enter phone number',
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone),
                      const SizedBox(height: 16),
                      _SheetField(
                          ctrl: deptCtrl,
                          label: 'Department',
                          hint: 'Enter department',
                          icon: Icons.business_outlined),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: Color(0xFFE2E8F0)),
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(12)),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14),
                              ),
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                    color: Color(0xFF64748B),
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: onSave,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6C63FF),
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(12)),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Save Changes',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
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
//  SHEET FIELD HELPER
// ─────────────────────────────────────────────
class _SheetField extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;

  const _SheetField({
    required this.ctrl,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
                color: Color(0xFFADB5BD), fontSize: 13),
            prefixIcon:
                Icon(icon, size: 18, color: const Color(0xFF94A3B8)),
            filled: true,
            fillColor: const Color(0xFFF8F9FB),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}