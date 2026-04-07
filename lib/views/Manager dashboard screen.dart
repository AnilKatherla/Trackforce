

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import 'package:saas/viewmodels/Manager%20viewmodel.dart';
// import 'package:saas/views/Manager%20screens.dart';
// import 'package:saas/views/Performance%20report%20screen.dart';
// import 'package:saas/views/Team%20dashboard%20screen.dart';
// import 'login_screen.dart';

// // ── Import all 4 Manager Portal screens ───────────────────────────────────────
//  // PerformanceReportScreen

// class ManagerDashboardScreen extends StatefulWidget {
//   const ManagerDashboardScreen({super.key});

//   @override
//   State<ManagerDashboardScreen> createState() => _ManagerDashboardScreenState();
// }

// class _ManagerDashboardScreenState extends State<ManagerDashboardScreen>
//     with SingleTickerProviderStateMixin {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   int _selectedIndex = 0;
//   late AnimationController _fadeCtrl;
//   late Animation<double> _fadeAnim;

//   static const Color kBg       = Color(0xFFF4F6FA);
//   static const Color kPrimary  = Color(0xFF6366F1);
//   static const Color kText     = Color(0xFF1E293B);
//   static const Color kGreen    = Color(0xFF10B981);
//   static const Color kBlue     = Color(0xFF3B82F6);
//   static const Color kAmber    = Color(0xFFF59E0B);
//   static const Color kRed      = Color(0xFFEF4444);

//   @override
//   void initState() {
//     super.initState();
//     _fadeCtrl = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 600));
//     _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);

//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//     ));

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ManagerViewModel>(context, listen: false)
//           .fetchTeamData()
//           .then((_) {
//         Provider.of<ManagerViewModel>(context, listen: false).fetchTasks();
//         _fadeCtrl.forward();
//       });
//     });
//   }

//   @override
//   void dispose() {
//     SystemChrome.setSystemUIOverlayStyle(
//         const SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light));
//     _fadeCtrl.dispose();
//     super.dispose();
//   }

//   // ── NAVIGATION ─────────────────────────────────────────────────────────────
//   void _navigate(int index) {
//     setState(() => _selectedIndex = index);
//     Navigator.pop(context); // close drawer if open

//     switch (index) {
//       case 5: // Team Dashboard
//         Navigator.push(context,
//             MaterialPageRoute(builder: (_) => const TeamDashboardScreen()));
//         break;
//       case 6: // Live Employee Map
//         Navigator.push(context,
//             MaterialPageRoute(builder: (_) => const LiveMapScreen()));
//         break;
//       case 7: // Task Assignment
//         Navigator.push(context,
//             MaterialPageRoute(builder: (_) => const TaskAssignmentScreen()));
//         break;
//       case 8: // Performance Reports
//         Navigator.push(context,
//             MaterialPageRoute(builder: (_) => const PerformanceReportScreen()));
//         break;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<ManagerViewModel>(context);

//     return Scaffold(
//       key: _scaffoldKey,
//       backgroundColor: kBg,
//       drawer: _LightDrawer(
//         selectedIndex: _selectedIndex,
//         onSelect: _navigate,
//       ),
//       body: vm.isLoading
//           ? const Center(
//               child: CircularProgressIndicator(
//                   color: kPrimary, strokeWidth: 2))
//           : FadeTransition(
//               opacity: _fadeAnim,
//               child: SafeArea(
//                 child: Column(
//                   children: [
//                     _LightTopBar(
//                       vm: vm,
//                       onMenuTap: () =>
//                           _scaffoldKey.currentState?.openDrawer(),
//                     ),
//                     Expanded(
//                       child: RefreshIndicator(
//                         color: kPrimary,
//                         onRefresh: () async {
//                           await vm.fetchTeamData();
//                           await vm.fetchTasks();
//                         },
//                         child: SingleChildScrollView(
//                           physics: const AlwaysScrollableScrollPhysics(),
//                           padding:
//                               const EdgeInsets.fromLTRB(16, 16, 16, 24),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _WelcomeBanner(vm: vm),
//                               const SizedBox(height: 20),

//                               _sectionLabel('Overview'),
//                               const SizedBox(height: 10),
//                               _KPIGrid(vm: vm),
//                               const SizedBox(height: 20),

//                               // ── MANAGER PORTAL MODULES ──────────
//                               _sectionLabel('Manager Portal'),
//                               const SizedBox(height: 10),
//                               _ManagerModuleGrid(onNavigate: _navigate),
//                               const SizedBox(height: 20),

//                               _sectionLabel('Live Team Status'),
//                               const SizedBox(height: 10),
//                               _LiveTeamList(vm: vm, onNavigate: _navigate),
//                               const SizedBox(height: 20),

//                               _sectionLabel('Recent Tasks'),
//                               const SizedBox(height: 10),
//                               _RecentTasks(
//                                   vm: vm, onNavigate: _navigate),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }

//   Widget _sectionLabel(String text) => Text(text,
//       style: const TextStyle(
//           color: kText, fontSize: 15, fontWeight: FontWeight.w700));
// }

// // ── MANAGER MODULE GRID ────────────────────────────────────────────────────────
// // 4 large cards — one per EPIC 14 module with navigate on tap

// class _ManagerModuleGrid extends StatelessWidget {
//   final ValueChanged<int> onNavigate;
//   const _ManagerModuleGrid({required this.onNavigate});

//   @override
//   Widget build(BuildContext context) {
//     final modules = [
//       _Module(
//         index: 5,
//         title: 'Team Dashboard',
//         subtitle: 'Live overview of all agents',
//         icon: Icons.people_outline_rounded,
//         color: const Color(0xFF6366F1),
//         bg: const Color(0xFFEEF2FF),
//       ),
//       _Module(
//         index: 6,
//         title: 'Live Employee Map',
//         subtitle: 'Real-time GPS locations',
//         icon: Icons.map_outlined,
//         color: const Color(0xFF3B82F6),
//         bg: const Color(0xFFEFF6FF),
//       ),
//       _Module(
//         index: 7,
//         title: 'Task Assignment',
//         subtitle: 'Assign & track tasks',
//         icon: Icons.assignment_outlined,
//         color: const Color(0xFF10B981),
//         bg: const Color(0xFFECFDF5),
//       ),
//       _Module(
//         index: 8,
//         title: 'Performance Reports',
//         subtitle: 'Analytics & insights',
//         icon: Icons.analytics_outlined,
//         color: const Color(0xFFF59E0B),
//         bg: const Color(0xFFFFFBEB),
//       ),
//     ];

//     return GridView.count(
//       crossAxisCount: 2,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       crossAxisSpacing: 10,
//       mainAxisSpacing: 10,
//       childAspectRatio: 1.35,
//       children: modules.map((m) {
//         return GestureDetector(
//           onTap: () => onNavigate(m.index),
//           child: Container(
//             padding: const EdgeInsets.all(14),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: m.color.withOpacity(0.2)),
//               boxShadow: [
//                 BoxShadow(
//                   color: m.color.withOpacity(0.08),
//                   blurRadius: 10,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: 40, height: 40,
//                   decoration: BoxDecoration(
//                       color: m.bg,
//                       borderRadius: BorderRadius.circular(12)),
//                   child: Icon(m.icon, color: m.color, size: 20),
//                 ),
//                 const Spacer(),
//                 Text(m.title,
//                     style: TextStyle(
//                         color: m.color,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700)),
//                 const SizedBox(height: 2),
//                 Text(m.subtitle,
//                     style: const TextStyle(
//                         color: Color(0xFF94A3B8), fontSize: 9),
//                     overflow: TextOverflow.ellipsis),
//               ],
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }

// class _Module {
//   final int index;
//   final String title, subtitle;
//   final IconData icon;
//   final Color color, bg;
//   const _Module({
//     required this.index,
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.color,
//     required this.bg,
//   });
// }

// // ── LIGHT TOP BAR ──────────────────────────────────────────────────────────────
// class _LightTopBar extends StatelessWidget {
//   final ManagerViewModel vm;
//   final VoidCallback onMenuTap;
//   const _LightTopBar({required this.vm, required this.onMenuTap});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
//       color: Colors.white,
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: onMenuTap,
//             child: Container(
//               width: 38, height: 38,
//               decoration: BoxDecoration(
//                 color: const Color(0xFFEEF2FF),
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(color: const Color(0xFFE0E7FF)),
//               ),
//               child: const Icon(Icons.menu_rounded,
//                   color: Color(0xFF6366F1), size: 20),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Row(
//             children: [
//               Container(
//                 width: 32, height: 32,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   gradient: const LinearGradient(
//                       colors: [Color(0xFF6366F1), Color(0xFF818CF8)]),
//                 ),
//                 alignment: Alignment.center,
//                 child: const Text('TF',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w800,
//                         fontSize: 12)),
//               ),
//               const SizedBox(width: 8),
//               const Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('TrackForce',
//                       style: TextStyle(
//                           color: Color(0xFF1E293B),
//                           fontSize: 15,
//                           fontWeight: FontWeight.w700)),
//                   Text('Manager Portal',
//                       style: TextStyle(
//                           color: Color(0xFF64748B), fontSize: 10)),
//                 ],
//               ),
//             ],
//           ),
//           const Spacer(),
//           Stack(
//             children: [
//               Container(
//                 width: 38, height: 38,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFF8FAFC),
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: const Color(0xFFE2E8F0)),
//                 ),
//                 child: const Icon(Icons.notifications_outlined,
//                     color: Color(0xFF64748B), size: 19),
//               ),
//               Positioned(
//                 top: 7, right: 7,
//                 child: Container(
//                     width: 8, height: 8,
//                     decoration: const BoxDecoration(
//                         color: Color(0xFFEF4444),
//                         shape: BoxShape.circle)),
//               ),
//             ],
//           ),
//           const SizedBox(width: 8),
//           Container(
//             width: 38, height: 38,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               gradient: const LinearGradient(
//                   colors: [Color(0xFF6366F1), Color(0xFF818CF8)]),
//             ),
//             alignment: Alignment.center,
//             child: const Text('M',
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w800,
//                     fontSize: 15)),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── WELCOME BANNER ─────────────────────────────────────────────────────────────
// class _WelcomeBanner extends StatelessWidget {
//   final ManagerViewModel vm;
//   const _WelcomeBanner({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF6366F1), Color(0xFF818CF8)],
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(_greeting(),
//                     style: const TextStyle(
//                         color: Colors.white70, fontSize: 13)),
//                 const SizedBox(height: 4),
//                 const Text('Manager',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 22,
//                         fontWeight: FontWeight.w800)),
//                 const SizedBox(height: 8),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 10, vertical: 5),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Container(
//                           width: 6, height: 6,
//                           decoration: const BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Color(0xFF4ADE80))),
//                       const SizedBox(width: 5),
//                       Text('${vm.activeEmployees} Active Now',
//                           style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 11,
//                               fontWeight: FontWeight.w600)),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               const Text("Today's Revenue",
//                   style: TextStyle(
//                       color: Colors.white60, fontSize: 10)),
//               Text('₹${vm.totalRevenue.toStringAsFixed(0)}',
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 22,
//                       fontWeight: FontWeight.w800)),
//               const SizedBox(height: 4),
//               const Text('↑ 15% vs yesterday',
//                   style: TextStyle(
//                       color: Color(0xFF4ADE80),
//                       fontSize: 10,
//                       fontWeight: FontWeight.w600)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   String _greeting() {
//     final h = DateTime.now().hour;
//     if (h < 12) return 'Good morning,';
//     if (h < 17) return 'Good afternoon,';
//     return 'Good evening,';
//   }
// }

// // ── KPI GRID ───────────────────────────────────────────────────────────────────
// class _KPIGrid extends StatelessWidget {
//   final ManagerViewModel vm;
//   const _KPIGrid({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     final items = [
//       _KPI('Team Size', '${vm.totalEmployees}',
//           Icons.people_outline_rounded,
//           const Color(0xFF6366F1), const Color(0xFFEEF2FF)),
//       _KPI('Active Now', '${vm.activeEmployees}',
//           Icons.cell_tower_rounded,
//           const Color(0xFF10B981), const Color(0xFFECFDF5)),
//       _KPI('Total Visits', '${vm.totalVisitsToday}',
//           Icons.store_mall_directory_outlined,
//           const Color(0xFF3B82F6), const Color(0xFFEFF6FF)),
//       _KPI('Total Orders', '${vm.totalOrdersToday}',
//           Icons.receipt_long_outlined,
//           const Color(0xFFF59E0B), const Color(0xFFFFFBEB)),
//     ];

//     return GridView.count(
//       crossAxisCount: 2,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       crossAxisSpacing: 10,
//       mainAxisSpacing: 10,
//       childAspectRatio: 2.0,
//       children: items.map((k) => Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: const Color(0xFFE2E8F0)),
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.04),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2)),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               width: 32, height: 32,
//               decoration: BoxDecoration(
//                   color: k.bgColor,
//                   borderRadius: BorderRadius.circular(9)),
//               child: Icon(k.icon, color: k.color, size: 16),
//             ),
//             const Spacer(),
//             Text(k.value,
//                 style: TextStyle(
//                     color: k.color,
//                     fontSize: 20,
//                     fontWeight: FontWeight.w800)),
//             Text(k.label,
//                 style: const TextStyle(
//                     color: Color(0xFF64748B), fontSize: 9),
//                 overflow: TextOverflow.ellipsis),
//           ],
//         ),
//       )).toList(),
//     );
//   }
// }

// class _KPI {
//   final String label, value;
//   final IconData icon;
//   final Color color, bgColor;
//   const _KPI(this.label, this.value, this.icon, this.color, this.bgColor);
// }

// // ── LIVE TEAM LIST ─────────────────────────────────────────────────────────────
// class _LiveTeamList extends StatelessWidget {
//   final ManagerViewModel vm;
//   final ValueChanged<int> onNavigate;
//   const _LiveTeamList({required this.vm, required this.onNavigate});

//   @override
//   Widget build(BuildContext context) {
//     if (vm.teamMembers.isEmpty) return const SizedBox();

//     return GestureDetector(
//       onTap: () => onNavigate(5), // tap card → go to Team Dashboard
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: const Color(0xFFE2E8F0)),
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.04),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2)),
//           ],
//         ),
//         child: Column(children: _buildRows()),
//       ),
//     );
//   }

//   List<Widget> _buildRows() {
//     final display = vm.teamMembers.take(3).toList();
//     final rows = <Widget>[];

//     for (int i = 0; i < display.length; i++) {
//       final m = display[i];
//       final isLast = i == display.length - 1;
//       final isActive = m.isActive;

//       rows.add(Padding(
//         padding:
//             const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
//         child: Row(
//           children: [
//             Stack(
//               children: [
//                 Container(
//                   width: 38, height: 38,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: isActive
//                         ? const Color(0xFF6366F1)
//                         : const Color(0xFFCBD5E1),
//                   ),
//                   alignment: Alignment.center,
//                   child: Text(m.name[0],
//                       style: const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w700,
//                           fontSize: 15)),
//                 ),
//                 Positioned(
//                   bottom: 0, right: 0,
//                   child: Container(
//                     width: 10, height: 10,
//                     decoration: BoxDecoration(
//                       color: isActive
//                           ? const Color(0xFF10B981)
//                           : const Color(0xFF94A3B8),
//                       shape: BoxShape.circle,
//                       border:
//                           Border.all(color: Colors.white, width: 1.5),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(m.name,
//                       style: const TextStyle(
//                           color: Color(0xFF1E293B),
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600)),
//                   Row(
//                     children: [
//                       const Icon(Icons.location_on_outlined,
//                           size: 10, color: Color(0xFF94A3B8)),
//                       const SizedBox(width: 2),
//                       Text(m.currentLocation,
//                           style: const TextStyle(
//                               color: Color(0xFF94A3B8), fontSize: 9)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Row(
//                   children: [
//                     _badge('${m.visitsToday}V',
//                         const Color(0xFF3B82F6),
//                         const Color(0xFFEFF6FF)),
//                     const SizedBox(width: 4),
//                     _badge('${m.ordersToday}O',
//                         const Color(0xFF6366F1),
//                         const Color(0xFFEEF2FF)),
//                   ],
//                 ),
//                 const SizedBox(height: 3),
//                 Text(m.lastSeen,
//                     style: TextStyle(
//                         color: isActive
//                             ? const Color(0xFF10B981)
//                             : const Color(0xFF94A3B8),
//                         fontSize: 9,
//                         fontWeight: FontWeight.w500)),
//               ],
//             ),
//           ],
//         ),
//       ));

//       if (!isLast) {
//         rows.add(
//             const Divider(height: 1, color: Color(0xFFE2E8F0)));
//       }
//     }

//     // "View all" footer
//     if (vm.teamMembers.length > 3) {
//       rows.add(const Divider(height: 1, color: Color(0xFFE2E8F0)));
//       rows.add(Padding(
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         child: Center(
//           child: Text(
//             'View all ${vm.teamMembers.length} members →',
//             style: const TextStyle(
//                 color: Color(0xFF6366F1),
//                 fontSize: 12,
//                 fontWeight: FontWeight.w600),
//           ),
//         ),
//       ));
//     }

//     return rows;
//   }

//   Widget _badge(String text, Color color, Color bg) => Container(
//         padding:
//             const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//         decoration: BoxDecoration(
//             color: bg, borderRadius: BorderRadius.circular(5)),
//         child: Text(text,
//             style: TextStyle(
//                 color: color,
//                 fontSize: 9,
//                 fontWeight: FontWeight.w700)),
//       );
// }

// // ── RECENT TASKS ───────────────────────────────────────────────────────────────
// class _RecentTasks extends StatelessWidget {
//   final ManagerViewModel vm;
//   final ValueChanged<int> onNavigate;
//   const _RecentTasks({required this.vm, required this.onNavigate});

//   @override
//   Widget build(BuildContext context) {
//     if (vm.tasks.isEmpty) return const SizedBox();
//     final recent = vm.tasks.take(3).toList();

//     return GestureDetector(
//       onTap: () => onNavigate(7), // tap → Task Assignment screen
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: const Color(0xFFE2E8F0)),
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.04),
//                 blurRadius: 8,
//                 offset: const Offset(0, 2)),
//           ],
//         ),
//         child: Column(children: _buildTaskRows(recent)),
//       ),
//     );
//   }

//   List<Widget> _buildTaskRows(List tasks) {
//     final rows = <Widget>[];
//     for (int i = 0; i < tasks.length; i++) {
//       final t = tasks[i];
//       final isLast = i == tasks.length - 1;

//       final priorityColor = t.priority == 'high'
//           ? const Color(0xFFEF4444)
//           : t.priority == 'medium'
//               ? const Color(0xFFF59E0B)
//               : const Color(0xFF10B981);

//       final statusColor = t.status == 'completed'
//           ? const Color(0xFF10B981)
//           : t.status == 'inProgress'
//               ? const Color(0xFF3B82F6)
//               : const Color(0xFF94A3B8);

//       final statusLabel = t.status == 'completed'
//           ? 'Done'
//           : t.status == 'inProgress'
//               ? 'Active'
//               : 'Pending';

//       rows.add(Padding(
//         padding:
//             const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
//         child: Row(
//           children: [
//             Container(
//                 width: 3, height: 38,
//                 decoration: BoxDecoration(
//                     color: priorityColor,
//                     borderRadius: BorderRadius.circular(2))),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(t.title,
//                       style: const TextStyle(
//                           color: Color(0xFF1E293B),
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis),
//                   const SizedBox(height: 3),
//                   Row(
//                     children: [
//                       const Icon(Icons.person_outline_rounded,
//                           size: 10, color: Color(0xFF94A3B8)),
//                       const SizedBox(width: 3),
//                       Text(t.assignedTo,
//                           style: const TextStyle(
//                               color: Color(0xFF94A3B8), fontSize: 10)),
//                       const SizedBox(width: 6),
//                       const Icon(Icons.schedule_outlined,
//                           size: 10, color: Color(0xFF94A3B8)),
//                       const SizedBox(width: 3),
//                       Expanded(
//                         child: Text(t.dueDate,
//                             style: const TextStyle(
//                                 color: Color(0xFF94A3B8),
//                                 fontSize: 10),
//                             overflow: TextOverflow.ellipsis),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 8),
//             Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 8, vertical: 4),
//               decoration: BoxDecoration(
//                 color: statusColor.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Text(statusLabel,
//                   style: TextStyle(
//                       color: statusColor,
//                       fontSize: 9,
//                       fontWeight: FontWeight.w700)),
//             ),
//           ],
//         ),
//       ));
//       if (!isLast) {
//         rows.add(
//             const Divider(height: 1, color: Color(0xFFE2E8F0)));
//       }
//     }

//     // View all footer
//     rows.add(const Divider(height: 1, color: Color(0xFFE2E8F0)));
//     rows.add(Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Center(
//         child: Text(
//           'View all tasks →',
//           style: const TextStyle(
//               color: Color(0xFF6366F1),
//               fontSize: 12,
//               fontWeight: FontWeight.w600),
//         ),
//       ),
//     ));

//     return rows;
//   }
// }

// // ── LIGHT DRAWER ───────────────────────────────────────────────────────────────
// class _LightDrawer extends StatelessWidget {
//   final int selectedIndex;
//   final ValueChanged<int> onSelect;

//   const _LightDrawer(
//       {required this.selectedIndex, required this.onSelect});

//   final List<_LightMenuItem> _mainItems = const [
//     _LightMenuItem(Icons.dashboard_outlined, 'Dashboard', 0),
//     _LightMenuItem(
//         Icons.people_outline_rounded, 'Team Dashboard', 5),
//     _LightMenuItem(Icons.map_outlined, 'Live Employee Map', 6),
//     _LightMenuItem(
//         Icons.assignment_outlined, 'Task Assignment', 7),
//     _LightMenuItem(
//         Icons.analytics_outlined, 'Performance Reports', 8),
//   ];

//   final List<_LightMenuItem> _accountItems = const [
//     _LightMenuItem(Icons.settings_outlined, 'Settings', 99),
//     _LightMenuItem(
//         Icons.help_outline_rounded, 'Help & Support', 98),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       width: 272,
//       backgroundColor: Colors.white,
//       child: Column(
//         children: [
//           // Header
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(20, 52, 20, 24),
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//                 colors: [Color(0xFF6366F1), Color(0xFF818CF8)],
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       width: 52, height: 52,
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       alignment: Alignment.center,
//                       child: const Text('M',
//                           style: TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w800,
//                               fontSize: 22)),
//                     ),
//                     const Spacer(),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: Colors.white.withOpacity(0.2),
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: const Text('Manager',
//                           style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 10,
//                               fontWeight: FontWeight.w600)),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 const Text('Manager',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 17,
//                         fontWeight: FontWeight.w700)),
//                 const SizedBox(height: 2),
//                 const Text('TrackForce · Manager Portal',
//                     style: TextStyle(
//                         color: Colors.white70, fontSize: 11)),
//               ],
//             ),
//           ),

//           // Menu
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.symmetric(
//                   vertical: 10, horizontal: 12),
//               children: [
//                 _label('MAIN MENU'),
//                 ..._mainItems.map((item) => _LightDrawerTile(
//                       item: item,
//                       isSelected: selectedIndex == item.index,
//                       onTap: () => onSelect(item.index),
//                     )),
//                 const SizedBox(height: 8),
//                 _label('ACCOUNT'),
//                 ..._accountItems.map((item) => _LightDrawerTile(
//                       item: item,
//                       isSelected: false,
//                       onTap: () => Navigator.pop(context),
//                     )),
//               ],
//             ),
//           ),

//           // Logout
//           Container(
//             padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
//             decoration: const BoxDecoration(
//               border: Border(
//                   top: BorderSide(color: Color(0xFFE2E8F0))),
//             ),
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(
//                       builder: (_) => const LoginScreen()),
//                   (route) => false,
//                 );
//               },
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                     horizontal: 16, vertical: 13),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFEF2F2),
//                   borderRadius: BorderRadius.circular(10),
//                   border:
//                       Border.all(color: const Color(0xFFFECACA)),
//                 ),
//                 child: const Row(
//                   children: [
//                     Icon(Icons.logout_rounded,
//                         color: Color(0xFFEF4444), size: 18),
//                     SizedBox(width: 10),
//                     Text('Logout',
//                         style: TextStyle(
//                             color: Color(0xFFEF4444),
//                             fontWeight: FontWeight.w600,
//                             fontSize: 14)),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _label(String text) => Padding(
//         padding: const EdgeInsets.fromLTRB(8, 10, 8, 4),
//         child: Text(text,
//             style: const TextStyle(
//                 color: Color(0xFF94A3B8),
//                 fontSize: 10,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 1.2)),
//       );
// }

// class _LightMenuItem {
//   final IconData icon;
//   final String label;
//   final int index;
//   const _LightMenuItem(this.icon, this.label, this.index);
// }

// class _LightDrawerTile extends StatelessWidget {
//   final _LightMenuItem item;
//   final bool isSelected;
//   final VoidCallback onTap;

//   const _LightDrawerTile(
//       {required this.item,
//       required this.isSelected,
//       required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 180),
//         margin: const EdgeInsets.symmetric(vertical: 2),
//         padding: const EdgeInsets.symmetric(
//             horizontal: 12, vertical: 11),
//         decoration: BoxDecoration(
//           color: isSelected
//               ? const Color(0xFFEEF2FF)
//               : Colors.transparent,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Row(
//           children: [
//             Icon(item.icon,
//                 color: isSelected
//                     ? const Color(0xFF6366F1)
//                     : const Color(0xFF64748B),
//                 size: 19),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(item.label,
//                   style: TextStyle(
//                     color: isSelected
//                         ? const Color(0xFF6366F1)
//                         : const Color(0xFF475569),
//                     fontSize: 13,
//                     fontWeight: isSelected
//                         ? FontWeight.w600
//                         : FontWeight.normal,
//                   )),
//             ),
//             if (isSelected)
//               Container(
//                   width: 6, height: 6,
//                   decoration: const BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Color(0xFF6366F1))),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:saas/viewmodels/Manager%20viewmodel.dart';
import 'package:saas/views/Performance%20report%20screen.dart';
import 'package:saas/views/common%20dashboard.dart';
import 'package:saas/views/livemap_screen.dart';
import 'package:saas/views/tanent_analytics.dart';
import 'package:saas/views/task_assignment.dart';
import 'package:saas/views/tf_manager_team.dart';
import 'login_screen.dart';

class ManagerDashboardScreen extends StatefulWidget {
  const ManagerDashboardScreen({super.key, required String id});

  @override
  State<ManagerDashboardScreen> createState() => _ManagerDashboardScreenState();
}

class _ManagerDashboardScreenState extends State<ManagerDashboardScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  static const Color kBg      = Color(0xFFF4F6FA);
  static const Color kPrimary = Color(0xFF6366F1);
  static const Color kText    = Color(0xFF1E293B);
  static const Color kGreen   = Color(0xFF10B981);
  static const Color kBlue    = Color(0xFF3B82F6);
  static const Color kAmber   = Color(0xFFF59E0B);
  static const Color kRed     = Color(0xFFEF4444);

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ManagerViewModel>(context, listen: false)
          .fetchTeamData()
          .then((_) {
        Provider.of<ManagerViewModel>(context, listen: false).fetchTasks();
        _fadeCtrl.forward();
      });
    });
  }

  @override
  void dispose() {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light));
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _navigate(int index) {
    setState(() => _selectedIndex = index);
    
    setState(() => _selectedIndex = index);

  if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
    _scaffoldKey.currentState?.closeDrawer(); // only runs when drawer is open
  }

    switch (index) {
      case 5:
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const TeamManagementScreen()));
        break;
      case 6:
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const LiveMapScreen()));
        break;
      case 7:
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const TaskAssignmentScreen()));
        break;
      case 8:
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const PerformanceReportScreen()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ManagerViewModel>(context);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: kBg,
      drawer: _LightDrawer(
        selectedIndex: _selectedIndex,
        onSelect: _navigate,
      ),
      body: vm.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: kPrimary, strokeWidth: 2))
          : FadeTransition(
              opacity: _fadeAnim,
              child: SafeArea(
                child: Column(
                  children: [
                    _LightTopBar(
                      vm: vm,
                      onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
                    ),
                    Expanded(
                      child: RefreshIndicator(
                        color: kPrimary,
                        onRefresh: () async {
                          await vm.fetchTeamData();
                          await vm.fetchTasks();
                        },
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _WelcomeBanner(vm: vm),
                              const SizedBox(height: 20),

                              _sectionLabel('Overview'),
                              const SizedBox(height: 10),
                              _KPIGrid(vm: vm),
                              const SizedBox(height: 20),

                              _sectionLabel('Manager Portal'),
                              const SizedBox(height: 10),
                              _ManagerModuleGrid(onNavigate: _navigate),
                              const SizedBox(height: 20),

                              _sectionLabel('Live Team Status'),
                              const SizedBox(height: 10),
                              _LiveTeamList(vm: vm, onNavigate: _navigate),
                              const SizedBox(height: 20),

                              _sectionLabel('Recent Tasks'),
                              const SizedBox(height: 10),
                              _RecentTasks(vm: vm, onNavigate: _navigate),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _sectionLabel(String text) => Text(text,
      style: const TextStyle(
          color: kText, fontSize: 15, fontWeight: FontWeight.w700));
}

// ── MANAGER MODULE GRID ────────────────────────────────────────────────────────
// ✅ FIX: Replaced GridView with two IntrinsicHeight Rows — no more fixed childAspectRatio

class _ManagerModuleGrid extends StatelessWidget {
  final ValueChanged<int> onNavigate;
  const _ManagerModuleGrid({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final modules = [
      _Module(
        index: 5,
        title: 'Team Dashboard',
        subtitle: 'Live overview of all agents',
        icon: Icons.people_outline_rounded,
        color: const Color(0xFF6366F1),
        bg: const Color(0xFFEEF2FF),
      ),
      _Module(
        index: 6,
        title: 'Live Employee Map',
        subtitle: 'Real-time GPS locations',
        icon: Icons.map_outlined,
        color: const Color(0xFF3B82F6),
        bg: const Color(0xFFEFF6FF),
      ),
      _Module(
        index: 7,
        title: 'Task Assignment',
        subtitle: 'Assign & track tasks',
        icon: Icons.assignment_outlined,
        color: const Color(0xFF10B981),
        bg: const Color(0xFFECFDF5),
      ),
      _Module(
        index: 8,
        title: 'Performance Reports',
        subtitle: 'Analytics & insights',
        icon: Icons.analytics_outlined,
        color: const Color(0xFFF59E0B),
        bg: const Color(0xFFFFFBEB),
      ),
    ];

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _ModuleCard(module: modules[0], onTap: () => onNavigate(modules[0].index))),
              const SizedBox(width: 10),
              Expanded(child: _ModuleCard(module: modules[1], onTap: () => onNavigate(modules[1].index))),
            ],
          ),
        ),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _ModuleCard(module: modules[2], onTap: () => onNavigate(modules[2].index))),
              const SizedBox(width: 10),
              Expanded(child: _ModuleCard(module: modules[3], onTap: () => onNavigate(modules[3].index))),
            ],
          ),
        ),
      ],
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final _Module module;
  final VoidCallback onTap;
  const _ModuleCard({required this.module, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final m = module;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: m.color.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: m.color.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        // ✅ FIX: Column with mainAxisSize.min + no Spacer
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: m.bg, borderRadius: BorderRadius.circular(12)),
              child: Icon(m.icon, color: m.color, size: 20),
            ),
            const SizedBox(height: 12), // ✅ fixed spacing instead of Spacer
            Text(m.title,
                style: TextStyle(
                    color: m.color,
                    fontSize: 12,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(m.subtitle,
                style: const TextStyle(
                    color: Color(0xFF94A3B8), fontSize: 9),
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

class _Module {
  final int index;
  final String title, subtitle;
  final IconData icon;
  final Color color, bg;
  const _Module({
    required this.index,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.bg,
  });
}

// ── LIGHT TOP BAR ──────────────────────────────────────────────────────────────
class _LightTopBar extends StatelessWidget {
  final ManagerViewModel vm;
  final VoidCallback onMenuTap;
  const _LightTopBar({required this.vm, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      color: Colors.white,
      child: Row(
        children: [
          GestureDetector(
            onTap: onMenuTap,
            child: Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE0E7FF)),
              ),
              child: const Icon(Icons.menu_rounded,
                  color: Color(0xFF6366F1), size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Row(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: const LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF818CF8)]),
                ),
                alignment: Alignment.center,
                child: const Text('TF',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12)),
              ),
              const SizedBox(width: 8),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TrackForce',
                      style: TextStyle(
                          color: Color(0xFF1E293B),
                          fontSize: 15,
                          fontWeight: FontWeight.w700)),
                  Text('Manager Portal',
                      style: TextStyle(color: Color(0xFF64748B), fontSize: 10)),
                ],
              ),
            ],
          ),
          const Spacer(),
          Stack(
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: const Icon(Icons.notifications_outlined,
                    color: Color(0xFF64748B), size: 19),
              ),
              Positioned(
                top: 7, right: 7,
                child: Container(
                    width: 8, height: 8,
                    decoration: const BoxDecoration(
                        color: Color(0xFFEF4444), shape: BoxShape.circle)),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Container(
            width: 38, height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF818CF8)]),
            ),
            alignment: Alignment.center,
            child: const Text('M',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15)),
          ),
        ],
      ),
    );
  }
}

// ── WELCOME BANNER ─────────────────────────────────────────────────────────────
class _WelcomeBanner extends StatelessWidget {
  final ManagerViewModel vm;
  const _WelcomeBanner({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6366F1), Color(0xFF818CF8)],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_greeting(),
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 4),
                const Text('Manager',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                          width: 6, height: 6,
                          decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF4ADE80))),
                      const SizedBox(width: 5),
                      Text('${vm.activeEmployees} Active Now',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text("Today's Revenue",
                  style: TextStyle(color: Colors.white60, fontSize: 10)),
              Text('₹${vm.totalRevenue.toStringAsFixed(0)}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('↑ 15% vs yesterday',
                  style: TextStyle(
                      color: Color(0xFF4ADE80),
                      fontSize: 10,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning,';
    if (h < 17) return 'Good afternoon,';
    return 'Good evening,';
  }
}

// ── KPI GRID ───────────────────────────────────────────────────────────────────
// ✅ FIX: Replaced GridView with two IntrinsicHeight Rows

class _KPIGrid extends StatelessWidget {
  final ManagerViewModel vm;
  const _KPIGrid({required this.vm});

  @override
  Widget build(BuildContext context) {
    final items = [
      _KPI('Team Size', '${vm.totalEmployees}',
          Icons.people_outline_rounded,
          const Color(0xFF6366F1), const Color(0xFFEEF2FF)),
      _KPI('Active Now', '${vm.activeEmployees}',
          Icons.cell_tower_rounded,
          const Color(0xFF10B981), const Color(0xFFECFDF5)),
      _KPI('Total Visits', '${vm.totalVisitsToday}',
          Icons.store_mall_directory_outlined,
          const Color(0xFF3B82F6), const Color(0xFFEFF6FF)),
      _KPI('Total Orders', '${vm.totalOrdersToday}',
          Icons.receipt_long_outlined,
          const Color(0xFFF59E0B), const Color(0xFFFFFBEB)),
    ];

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _KPICard(kpi: items[0])),
              const SizedBox(width: 10),
              Expanded(child: _KPICard(kpi: items[1])),
            ],
          ),
        ),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _KPICard(kpi: items[2])),
              const SizedBox(width: 10),
              Expanded(child: _KPICard(kpi: items[3])),
            ],
          ),
        ),
      ],
    );
  }
}

class _KPICard extends StatelessWidget {
  final _KPI kpi;
  const _KPICard({required this.kpi});

  @override
  Widget build(BuildContext context) {
    final k = kpi;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      // ✅ FIX: mainAxisSize.min + no Spacer
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
                color: k.bgColor,
                borderRadius: BorderRadius.circular(9)),
            child: Icon(k.icon, color: k.color, size: 16),
          ),
          const SizedBox(height: 10), // ✅ fixed spacing instead of Spacer
          Text(k.value,
              style: TextStyle(
                  color: k.color,
                  fontSize: 20,
                  fontWeight: FontWeight.w800)),
          Text(k.label,
              style: const TextStyle(
                  color: Color(0xFF64748B), fontSize: 9),
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

class _KPI {
  final String label, value;
  final IconData icon;
  final Color color, bgColor;
  const _KPI(this.label, this.value, this.icon, this.color, this.bgColor);
}

// ── LIVE TEAM LIST ─────────────────────────────────────────────────────────────
class _LiveTeamList extends StatelessWidget {
  final ManagerViewModel vm;
  final ValueChanged<int> onNavigate;
  const _LiveTeamList({required this.vm, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    if (vm.teamMembers.isEmpty) return const SizedBox();

    return GestureDetector(
      onTap: () => onNavigate(5),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Column(children: _buildRows()),
      ),
    );
  }

  List<Widget> _buildRows() {
    final display = vm.teamMembers.take(3).toList();
    final rows = <Widget>[];

    for (int i = 0; i < display.length; i++) {
      final m = display[i];
      final isLast = i == display.length - 1;
      final isActive = m.isActive;

      rows.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 38, height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive
                        ? const Color(0xFF6366F1)
                        : const Color(0xFFCBD5E1),
                  ),
                  alignment: Alignment.center,
                  child: Text(m.name[0],
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15)),
                ),
                Positioned(
                  bottom: 0, right: 0,
                  child: Container(
                    width: 10, height: 10,
                    decoration: BoxDecoration(
                      color: isActive
                          ? const Color(0xFF10B981)
                          : const Color(0xFF94A3B8),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.name,
                      style: const TextStyle(
                          color: Color(0xFF1E293B),
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 10, color: Color(0xFF94A3B8)),
                      const SizedBox(width: 2),
                      Text(m.currentLocation,
                          style: const TextStyle(
                              color: Color(0xFF94A3B8), fontSize: 9)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    _badge('${m.visitsToday}V', const Color(0xFF3B82F6),
                        const Color(0xFFEFF6FF)),
                    const SizedBox(width: 4),
                    _badge('${m.ordersToday}O', const Color(0xFF6366F1),
                        const Color(0xFFEEF2FF)),
                  ],
                ),
                const SizedBox(height: 3),
                Text(m.lastSeen,
                    style: TextStyle(
                        color: isActive
                            ? const Color(0xFF10B981)
                            : const Color(0xFF94A3B8),
                        fontSize: 9,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
      ));

      if (!isLast) {
        rows.add(const Divider(height: 1, color: Color(0xFFE2E8F0)));
      }
    }

    if (vm.teamMembers.length > 3) {
      rows.add(const Divider(height: 1, color: Color(0xFFE2E8F0)));
      rows.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Center(
          child: Text(
            'View all ${vm.teamMembers.length} members →',
            style: const TextStyle(
                color: Color(0xFF6366F1),
                fontSize: 12,
                fontWeight: FontWeight.w600),
          ),
        ),
      ));
    }

    return rows;
  }

  Widget _badge(String text, Color color, Color bg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(5)),
        child: Text(text,
            style: TextStyle(
                color: color, fontSize: 9, fontWeight: FontWeight.w700)),
      );
}

// ── RECENT TASKS ───────────────────────────────────────────────────────────────
class _RecentTasks extends StatelessWidget {
  final ManagerViewModel vm;
  final ValueChanged<int> onNavigate;
  const _RecentTasks({required this.vm, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    if (vm.tasks.isEmpty) return const SizedBox();
    final recent = vm.tasks.take(3).toList();

    return GestureDetector(
      onTap: () => onNavigate(7),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Column(children: _buildTaskRows(recent)),
      ),
    );
  }

  List<Widget> _buildTaskRows(List tasks) {
    final rows = <Widget>[];
    for (int i = 0; i < tasks.length; i++) {
      final t = tasks[i];
      final isLast = i == tasks.length - 1;

      final priorityColor = t.priority == 'high'
          ? const Color(0xFFEF4444)
          : t.priority == 'medium'
              ? const Color(0xFFF59E0B)
              : const Color(0xFF10B981);

      final statusColor = t.status == 'completed'
          ? const Color(0xFF10B981)
          : t.status == 'inProgress'
              ? const Color(0xFF3B82F6)
              : const Color(0xFF94A3B8);

      final statusLabel = t.status == 'completed'
          ? 'Done'
          : t.status == 'inProgress'
              ? 'Active'
              : 'Pending';

      rows.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            Container(
                width: 3, height: 38,
                decoration: BoxDecoration(
                    color: priorityColor,
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.title,
                      style: const TextStyle(
                          color: Color(0xFF1E293B),
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(Icons.person_outline_rounded,
                          size: 10, color: Color(0xFF94A3B8)),
                      const SizedBox(width: 3),
                      Text(t.assignedTo,
                          style: const TextStyle(
                              color: Color(0xFF94A3B8), fontSize: 10)),
                      const SizedBox(width: 6),
                      const Icon(Icons.schedule_outlined,
                          size: 10, color: Color(0xFF94A3B8)),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(t.dueDate,
                            style: const TextStyle(
                                color: Color(0xFF94A3B8), fontSize: 10),
                            overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(statusLabel,
                  style: TextStyle(
                      color: statusColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ));
      if (!isLast) {
        rows.add(const Divider(height: 1, color: Color(0xFFE2E8F0)));
      }
    }

    rows.add(const Divider(height: 1, color: Color(0xFFE2E8F0)));
    rows.add(Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Text('View all tasks →',
            style: const TextStyle(
                color: Color(0xFF6366F1),
                fontSize: 12,
                fontWeight: FontWeight.w600)),
      ),
    ));

    return rows;
  }
}

// ── LIGHT DRAWER ───────────────────────────────────────────────────────────────
class _LightDrawer extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _LightDrawer(
      {required this.selectedIndex, required this.onSelect});

  final List<_LightMenuItem> _mainItems = const [
    _LightMenuItem(Icons.dashboard_outlined, 'Dashboard', 0),
    _LightMenuItem(Icons.people_outline_rounded, 'Team Dashboard', 5),
    _LightMenuItem(Icons.map_outlined, 'Live Employee Map', 6),
    _LightMenuItem(Icons.assignment_outlined, 'Task Assignment', 7),
    _LightMenuItem(Icons.analytics_outlined, 'Performance Reports', 8),
  ];

  final List<_LightMenuItem> _accountItems = const [
    _LightMenuItem(Icons.settings_outlined, 'Settings', 99),
    _LightMenuItem(Icons.help_outline_rounded, 'Help & Support', 98),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 272,
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 52, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6366F1), Color(0xFF818CF8)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: const Text('M',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 22)),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Manager',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Manager',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                const Text('TrackForce · Manager Portal',
                    style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              children: [
                _label('MAIN MENU'),
                ..._mainItems.map((item) => _LightDrawerTile(
                      item: item,
                      isSelected: selectedIndex == item.index,
                      onTap: () => onSelect(item.index),
                    )),
                const SizedBox(height: 8),
                _label('ACCOUNT'),
                ..._accountItems.map((item) => _LightDrawerTile(
                      item: item,
                      isSelected: false,
                      onTap: () => Navigator.pop(context),
                    )),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            decoration: const BoxDecoration(
              border:
                  Border(top: BorderSide(color: Color(0xFFE2E8F0))),
            ),
            child: GestureDetector(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CommonDashboardScreen()),
                  (route) => false,
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 13),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFFECACA)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.logout_rounded,
                        color: Color(0xFFEF4444), size: 18),
                    SizedBox(width: 10),
                    Text('Logout',
                        style: TextStyle(
                            color: Color(0xFFEF4444),
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 4),
        child: Text(text,
            style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2)),
      );
}

class _LightMenuItem {
  final IconData icon;
  final String label;
  final int index;
  const _LightMenuItem(this.icon, this.label, this.index);
}

class _LightDrawerTile extends StatelessWidget {
  final _LightMenuItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _LightDrawerTile(
      {required this.item, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFEEF2FF)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(item.icon,
                color: isSelected
                    ? const Color(0xFF6366F1)
                    : const Color(0xFF64748B),
                size: 19),
            const SizedBox(width: 12),
            Expanded(
              child: Text(item.label,
                  style: TextStyle(
                    color: isSelected
                        ? const Color(0xFF6366F1)
                        : const Color(0xFF475569),
                    fontSize: 13,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  )),
            ),
            if (isSelected)
              Container(
                  width: 6, height: 6,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF6366F1))),
          ],
        ),
      ),
    );
  }
}