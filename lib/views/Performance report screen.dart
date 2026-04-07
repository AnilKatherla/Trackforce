
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:saas/viewmodels/Manager%20viewmodel.dart';


// class PerformanceReportScreen extends StatefulWidget {
//   const PerformanceReportScreen({super.key});

//   @override
//   State<PerformanceReportScreen> createState() =>
//       _PerformanceReportScreenState();
// }

// class _PerformanceReportScreenState extends State<PerformanceReportScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _fadeCtrl;
//   late Animation<double> _fadeAnim;
//   String _selectedPeriod = 'Today';
//   final List<String> _periods = ['Today', 'This Week', 'This Month'];

//   @override
//   void initState() {
//     super.initState();
//     _fadeCtrl = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 500));
//     _fadeAnim =
//         CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ManagerViewModel>(context, listen: false)
//           .fetchTeamData()
//           .then((_) => _fadeCtrl.forward());
//     });
//   }

//   @override
//   void dispose() {
//     _fadeCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<ManagerViewModel>(context);

//     return Scaffold(
//       backgroundColor: const Color(0xFF0B0F1C),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildTopBar(context),
//             vm.isLoading
//                 ? const Expanded(
//                     child: Center(
//                       child: CircularProgressIndicator(
//                           color: Color(0xFF818CF8), strokeWidth: 2),
//                     ),
//                   )
//                 : Expanded(
//                     child: FadeTransition(
//                       opacity: _fadeAnim,
//                       child: RefreshIndicator(
//                         color: const Color(0xFF818CF8),
//                         backgroundColor: const Color(0xFF111827),
//                         onRefresh: () => vm.fetchTeamData(),
//                         child: SingleChildScrollView(
//                           physics:
//                               const AlwaysScrollableScrollPhysics(),
//                           padding: const EdgeInsets.fromLTRB(
//                               16, 12, 16, 24),
//                           child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                             children: [
//                               // Period selector
//                               _PeriodSelector(
//                                 selected: _selectedPeriod,
//                                 periods: _periods,
//                                 onSelect: (p) => setState(
//                                     () => _selectedPeriod = p),
//                               ),
//                               const SizedBox(height: 16),

//                               // Team KPI summary — FIX: use Row+Expanded instead of GridView
//                               _TeamKPISummary(vm: vm),
//                               const SizedBox(height: 20),

//                               // Bar chart (visits + orders)
//                               _sectionHeader('Visits & Orders by Agent'),
//                               const SizedBox(height: 10),
//                               _BarChart(vm: vm),
//                               const SizedBox(height: 20),

//                               // Individual leaderboard
//                               _sectionHeader('Agent Leaderboard'),
//                               const SizedBox(height: 10),
//                               _Leaderboard(vm: vm),
//                               const SizedBox(height: 20),

//                               // Task completion
//                               _sectionHeader('Task Completion Rate'),
//                               const SizedBox(height: 10),
//                               _TaskCompletionCard(vm: vm),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTopBar(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
//       decoration: const BoxDecoration(
//         color: Color(0xFF0B0F1C),
//         border: Border(
//             bottom: BorderSide(color: Color(0xFF1E2D40), width: 0.8)),
//       ),
//       child: Row(
//         children: [
//           // ✅ FIX: Proper back button using Navigator.pop
//           // GestureDetector(
//           //   onTap: () => Navigator.pop(context),
//           //   child: Container(
//           //     width: 38,
//           //     height: 38,
//           //     decoration: BoxDecoration(
//           //       color: const Color(0xFF111827),
//           //       borderRadius: BorderRadius.circular(10),
//           //       border: Border.all(color: const Color(0xFF1E3A5F)),
//           //     ),
//           //     child: const Icon(
//           //       Icons.arrow_back_ios_new_rounded,
//           //       color: Color(0xFF5A6A8A),
//           //       size: 16,
//           //     ),
//           //   ),
//           // ),
//           // ✅ REPLACE WITH THIS
// Material(
//   color: Colors.transparent,
//   child: InkWell(
//     onTap: () => Navigator.pop(context),
//     borderRadius: BorderRadius.circular(10),
//     child: Container(
//       width: 38,
//       height: 38,
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: const Color(0xFF1E3A5F)),
//       ),
//       child: const Icon(
//         Icons.arrow_back_ios_new_rounded,
//         color: Color(0xFF5A6A8A),
//         size: 16,
//       ),
//     ),
//   ),
// ),
//           const SizedBox(width: 12),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text('Performance Reports',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700)),
//                 Text('Team analytics & insights',
//                     style: TextStyle(
//                         color: Color(0xFF5A6A8A), fontSize: 11)),
//               ],
//             ),
//           ),
//           Container(
//             width: 38,
//             height: 38,
//             decoration: BoxDecoration(
//               color: const Color(0xFF818CF8).withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(
//                   color: const Color(0xFF818CF8).withOpacity(0.3)),
//             ),
//             child: const Icon(Icons.download_outlined,
//                 color: Color(0xFF818CF8), size: 18),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sectionHeader(String title) {
//     return Row(
//       children: [
//         Container(
//             width: 3,
//             height: 14,
//             decoration: BoxDecoration(
//                 color: const Color(0xFF818CF8),
//                 borderRadius: BorderRadius.circular(2))),
//         const SizedBox(width: 8),
//         Text(title,
//             style: const TextStyle(
//                 color: Color(0xFFB0BEC5),
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.6)),
//       ],
//     );
//   }
// }

// // ── PERIOD SELECTOR ────────────────────────────────────────────────────────────

// class _PeriodSelector extends StatelessWidget {
//   final String selected;
//   final List<String> periods;
//   final ValueChanged<String> onSelect;

//   const _PeriodSelector({
//     required this.selected,
//     required this.periods,
//     required this.onSelect,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(4),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: const Color(0xFF1E2D40)),
//       ),
//       child: Row(
//         children: periods.map((p) {
//           final active = selected == p;
//           return Expanded(
//             child: GestureDetector(
//               onTap: () => onSelect(p),
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 180),
//                 padding: const EdgeInsets.symmetric(vertical: 9),
//                 decoration: BoxDecoration(
//                   color: active
//                       ? const Color(0xFF818CF8).withOpacity(0.15)
//                       : Colors.transparent,
//                   borderRadius: BorderRadius.circular(9),
//                   border: Border.all(
//                     color: active
//                         ? const Color(0xFF818CF8).withOpacity(0.4)
//                         : Colors.transparent,
//                   ),
//                 ),
//                 alignment: Alignment.center,
//                 child: Text(p,
//                     style: TextStyle(
//                       color: active
//                           ? const Color(0xFF818CF8)
//                           : const Color(0xFF5A6A8A),
//                       fontSize: 12,
//                       fontWeight: active
//                           ? FontWeight.w700
//                           : FontWeight.normal,
//                     )),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

// // ── TEAM KPI SUMMARY ───────────────────────────────────────────────────────────
// // ✅ FIX: Replaced GridView (which caused overflow) with two Rows of 2 cards each.
// //         Each card uses IntrinsicHeight so it sizes to its content, not a fixed ratio.

// class _TeamKPISummary extends StatelessWidget {
//   final ManagerViewModel vm;
//   const _TeamKPISummary({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     final kpis = [
//       _KPI('Total Visits', '${vm.totalVisitsToday}',
//           Icons.store_mall_directory_outlined,
//           const Color(0xFF38BDF8), '+12%'),
//       _KPI('Total Orders', '${vm.totalOrdersToday}',
//           Icons.receipt_long_outlined,
//           const Color(0xFF818CF8), '+8%'),
//       _KPI('Revenue', '₹${vm.totalRevenue.toStringAsFixed(0)}',
//           Icons.currency_rupee_rounded,
//           const Color(0xFF22C55E), '+15%'),
//       _KPI(
//           'Avg Distance',
//           '${(vm.teamDistanceCovered / (vm.totalEmployees == 0 ? 1 : vm.totalEmployees)).toStringAsFixed(1)}km',
//           Icons.route_outlined,
//           const Color(0xFFF59E0B),
//           '+5%'),
//     ];

//     return Column(
//       children: [
//         // Row 1
//         IntrinsicHeight(
//           child: Row(
//             children: [
//               Expanded(child: _KPICard(kpi: kpis[0])),
//               const SizedBox(width: 10),
//               Expanded(child: _KPICard(kpi: kpis[1])),
//             ],
//           ),
//         ),
//         const SizedBox(height: 10),
//         // Row 2
//         IntrinsicHeight(
//           child: Row(
//             children: [
//               Expanded(child: _KPICard(kpi: kpis[2])),
//               const SizedBox(width: 10),
//               Expanded(child: _KPICard(kpi: kpis[3])),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _KPI {
//   final String label, value, trend;
//   final IconData icon;
//   final Color color;
//   const _KPI(this.label, this.value, this.icon, this.color, this.trend);
// }

// class _KPICard extends StatelessWidget {
//   final _KPI kpi;
//   const _KPICard({required this.kpi});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // ✅ FIX: Use padding only — no fixed height. Let content determine size.
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: kpi.color.withOpacity(0.2)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min, // ✅ FIX: Don't expand unnecessarily
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 28,
//                 height: 28,
//                 decoration: BoxDecoration(
//                   color: kpi.color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(7),
//                 ),
//                 child: Icon(kpi.icon, color: kpi.color, size: 13),
//               ),
//               const Spacer(),
//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF22C55E).withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(5),
//                 ),
//                 child: Text(kpi.trend,
//                     style: const TextStyle(
//                         color: Color(0xFF22C55E),
//                         fontSize: 8,
//                         fontWeight: FontWeight.w700)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10), // ✅ FIX: explicit spacing instead of Spacer
//           Text(kpi.value,
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w800),
//               overflow: TextOverflow.ellipsis),
//           const SizedBox(height: 2),
//           Text(kpi.label,
//               style: const TextStyle(
//                   color: Color(0xFF5A6A8A), fontSize: 9),
//               overflow: TextOverflow.ellipsis),
//         ],
//       ),
//     );
//   }
// }

// // ── BAR CHART ──────────────────────────────────────────────────────────────────

// class _BarChart extends StatelessWidget {
//   final ManagerViewModel vm;
//   const _BarChart({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     final data = vm.performanceData;
//     final maxVisits = data.fold(
//         0, (m, e) => e['visits'] as int > m ? e['visits'] as int : m);
//     final maxOrders = data.fold(
//         0, (m, e) => e['orders'] as int > m ? e['orders'] as int : m);
//     final maxVal = maxVisits > maxOrders ? maxVisits : maxOrders;

//     return Container(
//       padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFF1E2D40)),
//       ),
//       child: Column(
//         children: [
//           // Legend
//           Row(
//             children: [
//               _LegendDot(color: const Color(0xFF38BDF8), label: 'Visits'),
//               const SizedBox(width: 16),
//               _LegendDot(color: const Color(0xFF818CF8), label: 'Orders'),
//             ],
//           ),
//           const SizedBox(height: 16),

//           // Bars
//           SizedBox(
//             height: 140,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: data.asMap().entries.map((e) {
//                 final emp = e.value;
//                 final visitH = maxVal == 0
//                     ? 0.0
//                     : ((emp['visits'] as int) / maxVal) * 100;
//                 final orderH = maxVal == 0
//                     ? 0.0
//                     : ((emp['orders'] as int) / maxVal) * 100;
//                 final name = (emp['name'] as String).split(' ')[0];

//                 return Expanded(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Text(
//                         '${emp['visits']}/${emp['orders']}',
//                         style: const TextStyle(
//                             color: Color(0xFF5A6A8A), fontSize: 8),
//                       ),
//                       const SizedBox(height: 4),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           _Bar(height: visitH, color: const Color(0xFF38BDF8)),
//                           const SizedBox(width: 2),
//                           _Bar(height: orderH, color: const Color(0xFF818CF8)),
//                         ],
//                       ),
//                       const SizedBox(height: 6),
//                       Text(name,
//                           style: const TextStyle(
//                               color: Color(0xFF5A6A8A), fontSize: 9),
//                           overflow: TextOverflow.ellipsis),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _Bar extends StatelessWidget {
//   final double height;
//   final Color color;
//   const _Bar({required this.height, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 12,
//       height: height.clamp(4.0, 100.0),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
//       ),
//     );
//   }
// }

// class _LegendDot extends StatelessWidget {
//   final Color color;
//   final String label;
//   const _LegendDot({required this.color, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//             width: 8,
//             height: 8,
//             decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
//         const SizedBox(width: 5),
//         Text(label,
//             style: const TextStyle(color: Color(0xFF5A6A8A), fontSize: 11)),
//       ],
//     );
//   }
// }

// // ── LEADERBOARD ────────────────────────────────────────────────────────────────

// class _Leaderboard extends StatelessWidget {
//   final ManagerViewModel vm;
//   const _Leaderboard({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     final sorted = [...vm.performanceData]
//       ..sort((a, b) =>
//           (b['orders'] as int).compareTo(a['orders'] as int));

//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFF1E2D40)),
//       ),
//       child: Column(
//         children: _buildLeaderboardRows(sorted),
//       ),
//     );
//   }

//   List<Widget> _buildLeaderboardRows(List<Map<String, dynamic>> sorted) {
//     final List<Widget> rows = [];

//     for (int i = 0; i < sorted.length; i++) {
//       final rank = i + 1;
//       final emp = sorted[i];
//       final isLast = i == sorted.length - 1;

//       final rankColor = rank == 1
//           ? const Color(0xFFF59E0B)
//           : rank == 2
//               ? const Color(0xFFB0BEC5)
//               : rank == 3
//                   ? const Color(0xFFCD7F32)
//                   : const Color(0xFF334155);

//       rows.add(
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
//           child: Row(
//             children: [
//               Container(
//                 width: 26,
//                 height: 26,
//                 decoration: BoxDecoration(
//                   color: rankColor.withOpacity(0.12),
//                   shape: BoxShape.circle,
//                   border: Border.all(color: rankColor.withOpacity(0.4)),
//                 ),
//                 alignment: Alignment.center,
//                 child: Text('$rank',
//                     style: TextStyle(
//                         color: rankColor,
//                         fontSize: 11,
//                         fontWeight: FontWeight.w800)),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: emp['isActive'] as bool
//                       ? const Color(0xFF22C55E)
//                       : const Color(0xFF5A6A8A),
//                 ),
//                 alignment: Alignment.center,
//                 child: Text(
//                   (emp['name'] as String)[0].toUpperCase(),
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w700,
//                       fontSize: 12),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(emp['name'] as String,
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600)),
//                     Text(emp['role'] as String,
//                         style: const TextStyle(
//                             color: Color(0xFF5A6A8A), fontSize: 9)),
//                   ],
//                 ),
//               ),
//               Row(
//                 children: [
//                   _ScoreChip('${emp['visits']}V', const Color(0xFF38BDF8)),
//                   const SizedBox(width: 5),
//                   _ScoreChip('${emp['orders']}O', const Color(0xFF818CF8)),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       );

//       if (!isLast) {
//         rows.add(const Divider(height: 1, color: Color(0xFF1E2D40)));
//       }
//     }

//     return rows;
//   }
// }

// class _ScoreChip extends StatelessWidget {
//   final String label;
//   final Color color;
//   const _ScoreChip(this.label, this.color);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(6),
//         border: Border.all(color: color.withOpacity(0.25)),
//       ),
//       child: Text(label,
//           style: TextStyle(
//               color: color, fontSize: 10, fontWeight: FontWeight.w700)),
//     );
//   }
// }

// // ── TASK COMPLETION CARD ───────────────────────────────────────────────────────

// class _TaskCompletionCard extends StatelessWidget {
//   final ManagerViewModel vm;
//   const _TaskCompletionCard({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     final total = vm.tasks.length;
//     final completed =
//         vm.tasks.where((t) => t.status == 'completed').length;
//     final inProgress =
//         vm.tasks.where((t) => t.status == 'inProgress').length;
//     final pending =
//         vm.tasks.where((t) => t.status == 'pending').length;
//     final rate = total == 0 ? 0.0 : completed / total;

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFF1E2D40)),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('Completion Rate',
//                         style: TextStyle(
//                             color: Color(0xFF5A6A8A), fontSize: 11)),
//                     const SizedBox(height: 4),
//                     Text('${(rate * 100).toStringAsFixed(0)}%',
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 28,
//                             fontWeight: FontWeight.w800)),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 width: 70,
//                 height: 70,
//                 child: CustomPaint(
//                   painter: _DonutPainter(rate: rate),
//                   child: Center(
//                     child: Text('$completed/$total',
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
//                             fontWeight: FontWeight.w700)),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(4),
//             child: LinearProgressIndicator(
//               value: rate,
//               backgroundColor: const Color(0xFF1E2D40),
//               valueColor: const AlwaysStoppedAnimation<Color>(
//                   Color(0xFF22C55E)),
//               minHeight: 6,
//             ),
//           ),
//           const SizedBox(height: 14),
//           Row(
//             children: [
//               _TaskStat(
//                   label: 'Completed',
//                   count: completed,
//                   color: const Color(0xFF22C55E)),
//               _TaskStat(
//                   label: 'In Progress',
//                   count: inProgress,
//                   color: const Color(0xFF38BDF8)),
//               _TaskStat(
//                   label: 'Pending',
//                   count: pending,
//                   color: const Color(0xFF5A6A8A)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _TaskStat extends StatelessWidget {
//   final String label;
//   final int count;
//   final Color color;
//   const _TaskStat(
//       {required this.label, required this.count, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         children: [
//           Text('$count',
//               style: TextStyle(
//                   color: color,
//                   fontSize: 18,
//                   fontWeight: FontWeight.w800)),
//           Text(label,
//               style: const TextStyle(
//                   color: Color(0xFF5A6A8A), fontSize: 9),
//               textAlign: TextAlign.center),
//         ],
//       ),
//     );
//   }
// }

// class _DonutPainter extends CustomPainter {
//   final double rate;
//   const _DonutPainter({required this.rate});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = size.width / 2 - 5;

//     final bgPaint = Paint()
//       ..color = const Color(0xFF1E2D40)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 8;

//     final fgPaint = Paint()
//       ..color = const Color(0xFF22C55E)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 8
//       ..strokeCap = StrokeCap.round;

//     canvas.drawCircle(center, radius, bgPaint);
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       -3.14159 / 2,
//       rate * 2 * 3.14159,
//       false,
//       fgPaint,
//     );
//   }

//   @override
//   bool shouldRepaint(_DonutPainter old) => old.rate != rate;
// }
// performance_report_screen.dart
//
// Flutter implementation of the Performance Report screen — Light Theme Edition.
// Architecture : MVVM  (Model → ViewModel → View)
// Layout       : Mobile-first, SafeArea aware, no overflow
// Design       : Consistent with all five previous light SaaS screens

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/Manager viewmodel.dart';

// ════════════════════════════════════════════════════════
// DESIGN TOKENS — import from shared app_colors.dart in production
// ════════════════════════════════════════════════════════

abstract class AppColors {
  static const Color scaffold   = Color(0xFFF5F7FA);
  static const Color card       = Color(0xFFFFFFFF);
  static const Color cardAlt    = Color(0xFFF9FAFB);
  static const Color panelBg    = Color(0xFFEEF2F7);

  static const Color border     = Color(0xFFE4E9F0);
  static const Color divider    = Color(0xFFF0F2F6);

  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textMuted     = Color(0xFF9CA3AF);

  static const Color blue       = Color(0xFF0EA5E9);
  static const Color blueSoft   = Color(0xFFE0F2FE);
  static const Color green      = Color(0xFF10B981);
  static const Color greenSoft  = Color(0xFFD1FAE5);
  static const Color purple     = Color(0xFF6366F1);
  static const Color purpleSoft = Color(0xFFEDE9FE);
  static const Color amber      = Color(0xFFF59E0B);
  static const Color amberSoft  = Color(0xFFFEF3C7);
  static const Color red        = Color(0xFFEF4444);
  static const Color redSoft    = Color(0xFFFEE2E2);

  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowMid   = Color(0x14000000);
}

abstract class AppTextStyles {
  static const TextStyle labelXS = TextStyle(
    fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.7, color: AppColors.textMuted,
  );
  static const TextStyle labelSM = TextStyle(
    fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: 0.5, color: AppColors.textMuted,
  );
  static const TextStyle bodySM = TextStyle(fontSize: 11, color: AppColors.textSecondary);
  static const TextStyle bodyMD = TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary);
  static const TextStyle titleSM = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.2, color: AppColors.textPrimary);
  static const TextStyle titleMD = TextStyle(fontSize: 14, fontWeight: FontWeight.w600, height: 1.3, color: AppColors.textPrimary);
  static const TextStyle heading = TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.5, color: AppColors.textPrimary);
}

BoxDecoration _cardDecoration({double radius = 14, Color? color}) => BoxDecoration(
  color: color ?? AppColors.card,
  borderRadius: BorderRadius.circular(radius),
  border: Border.all(color: AppColors.border),
  boxShadow: const [
    BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2)),
    BoxShadow(color: AppColors.shadowMid,   blurRadius: 1, offset: Offset(0, 1)),
  ],
);

// ════════════════════════════════════════════════════════
// SCREEN
// ════════════════════════════════════════════════════════

class PerformanceReportScreen extends StatefulWidget {
  const PerformanceReportScreen({super.key});

  @override
  State<PerformanceReportScreen> createState() => _PerformanceReportScreenState();
}

class _PerformanceReportScreenState extends State<PerformanceReportScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;
  String _selectedPeriod = 'Today';
  final List<String> _periods = ['Today', 'This Week', 'This Month'];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<ManagerViewModel>()
          .fetchTeamData()
          .then((_) => _fadeCtrl.forward());
    });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ManagerViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: _PerformanceAppBar(),
      body: SafeArea(
        top: false,
        child: vm.isLoading
            ? const _LoadingState()
            : FadeTransition(
                opacity: _fadeAnim,
                child: RefreshIndicator(
                  color: AppColors.purple,
                  backgroundColor: AppColors.card,
                  onRefresh: () => vm.fetchTeamData(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PeriodSelector(
                          selected: _selectedPeriod,
                          periods: _periods,
                          onSelect: (p) => setState(() => _selectedPeriod = p),
                        ),
                        const SizedBox(height: 18),
                        _TeamKPISummary(vm: vm),
                        const SizedBox(height: 20),
                        _SectionHeader(title: 'Visits & Orders by Agent'),
                        const SizedBox(height: 10),
                        _BarChartCard(vm: vm),
                        const SizedBox(height: 20),
                        _SectionHeader(title: 'Agent Leaderboard'),
                        const SizedBox(height: 10),
                        _LeaderboardCard(vm: vm),
                        const SizedBox(height: 20),
                        _SectionHeader(title: 'Task Completion Rate'),
                        const SizedBox(height: 10),
                        TaskCompletionCard(vm: vm),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// APP BAR
// ════════════════════════════════════════════════════════

class _PerformanceAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 0.5);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.card,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Center(
          child: _AppBarIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: () => Navigator.of(context).maybePop(),
          ),
        ),
      ),
      titleSpacing: 6,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Performance Reports',
              style: AppTextStyles.titleMD.copyWith(
                  fontSize: 15, fontWeight: FontWeight.w700)),
          Text('Team analytics & insights', style: AppTextStyles.bodySM),
        ],
      ),
      actions: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.purpleSoft,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.purple.withOpacity(0.25)),
          ),
          child: const Icon(Icons.download_outlined, color: AppColors.purple, size: 17),
        ),
        const SizedBox(width: 12),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(height: 0.5, color: AppColors.border),
      ),
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  const _AppBarIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
          ],
        ),
        child: Icon(icon, size: 16, color: iconColor),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// SECTION HEADER  — consistent accent bar pattern
// ════════════════════════════════════════════════════════

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 14,
          decoration: BoxDecoration(
            color: AppColors.purple,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.titleSM.copyWith(
            color: AppColors.textSecondary,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════
// PERIOD SELECTOR  — public & reusable
// ════════════════════════════════════════════════════════

class PeriodSelector extends StatelessWidget {
  final String selected;
  final List<String> periods;
  final ValueChanged<String> onSelect;

  const PeriodSelector({
    super.key,
    required this.selected,
    required this.periods,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: _cardDecoration(radius: 12),
      child: Row(
        children: periods.map((p) {
          final active = selected == p;
          return Expanded(
            child: GestureDetector(
              onTap: () => onSelect(p),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: active ? AppColors.purple.withOpacity(0.08) : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: active
                        ? AppColors.purple.withOpacity(0.35)
                        : Colors.transparent,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  p,
                  style: TextStyle(
                    color: active ? AppColors.purple : AppColors.textMuted,
                    fontSize: 12,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// TEAM KPI SUMMARY
// ════════════════════════════════════════════════════════

class _TeamKPISummary extends StatelessWidget {
  final ManagerViewModel vm;
  const _TeamKPISummary({required this.vm});

  @override
  Widget build(BuildContext context) {
    final divisor = vm.totalEmployees == 0 ? 1 : vm.totalEmployees;
    final kpis = [
      _KPIData(
        label: 'Total Visits',
        value: '${vm.totalVisitsToday}',
        icon: Icons.store_mall_directory_outlined,
        accent: AppColors.blue,
        soft: AppColors.blueSoft,
        trend: '+12%',
      ),
      _KPIData(
        label: 'Total Orders',
        value: '${vm.totalOrdersToday}',
        icon: Icons.receipt_long_outlined,
        accent: AppColors.purple,
        soft: AppColors.purpleSoft,
        trend: '+8%',
      ),
      _KPIData(
        label: 'Revenue',
        value: '₹${vm.totalRevenue.toStringAsFixed(0)}',
        icon: Icons.currency_rupee_rounded,
        accent: AppColors.green,
        soft: AppColors.greenSoft,
        trend: '+15%',
      ),
      _KPIData(
        label: 'Avg Distance',
        value: '${(vm.teamDistanceCovered / divisor).toStringAsFixed(1)}km',
        icon: Icons.route_outlined,
        accent: AppColors.amber,
        soft: AppColors.amberSoft,
        trend: '+5%',
      ),
    ];

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(child: _KPICard(kpi: kpis[0])),
              const SizedBox(width: 10),
              Expanded(child: _KPICard(kpi: kpis[1])),
            ],
          ),
        ),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(child: _KPICard(kpi: kpis[2])),
              const SizedBox(width: 10),
              Expanded(child: _KPICard(kpi: kpis[3])),
            ],
          ),
        ),
      ],
    );
  }
}

class _KPIData {
  final String label, value, trend;
  final IconData icon;
  final Color accent, soft;
  const _KPIData({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
    required this.soft,
    required this.trend,
  });
}

class _KPICard extends StatelessWidget {
  final _KPIData kpi;
  const _KPICard({required this.kpi});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          const BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2)),
          BoxShadow(color: kpi.accent.withOpacity(0.05), blurRadius: 12, spreadRadius: -4),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: kpi.soft,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: kpi.accent.withOpacity(0.2)),
                ),
                child: Icon(kpi.icon, color: kpi.accent, size: 14),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.greenSoft,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: AppColors.green.withOpacity(0.2)),
                ),
                child: Text(
                  kpi.trend,
                  style: const TextStyle(
                    color: AppColors.green,
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            kpi.value,
            style: AppTextStyles.heading.copyWith(fontSize: 18),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(kpi.label, style: AppTextStyles.labelXS, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// BAR CHART CARD  — public & reusable
// ════════════════════════════════════════════════════════

class _BarChartCard extends StatelessWidget {
  final ManagerViewModel vm;
  const _BarChartCard({required this.vm});

  @override
  Widget build(BuildContext context) {
    final data     = vm.performanceData;
    final maxVisits = data.fold(0, (m, e) => (e['visits'] as int) > m ? e['visits'] as int : m);
    final maxOrders = data.fold(0, (m, e) => (e['orders'] as int) > m ? e['orders'] as int : m);
    final maxVal    = maxVisits > maxOrders ? maxVisits : maxOrders;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(radius: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Legend
          Row(
            children: [
              _LegendDot(color: AppColors.blue, label: 'Visits'),
              const SizedBox(width: 16),
              _LegendDot(color: AppColors.purple, label: 'Orders'),
            ],
          ),
          const SizedBox(height: 16),

          // Bars
          SizedBox(
            height: 140,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: data.asMap().entries.map((e) {
                final emp    = e.value;
                final visitH = maxVal == 0 ? 0.0 : ((emp['visits'] as int) / maxVal) * 100;
                final orderH = maxVal == 0 ? 0.0 : ((emp['orders'] as int) / maxVal) * 100;
                final name   = (emp['name'] as String).split(' ')[0];

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${emp['visits']}/${emp['orders']}',
                        style: AppTextStyles.labelXS.copyWith(fontSize: 8),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _Bar(height: visitH, color: AppColors.blue),
                          const SizedBox(width: 2),
                          _Bar(height: orderH, color: AppColors.purple),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        name,
                        style: AppTextStyles.labelXS.copyWith(fontSize: 9),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double height;
  final Color color;
  const _Bar({required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: height.clamp(4.0, 100.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: 5),
        Text(label, style: AppTextStyles.bodySM),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════
// LEADERBOARD CARD  — public & reusable
// ════════════════════════════════════════════════════════

class _LeaderboardCard extends StatelessWidget {
  final ManagerViewModel vm;
  const _LeaderboardCard({required this.vm});

  @override
  Widget build(BuildContext context) {
    final sorted = [...vm.performanceData]
      ..sort((a, b) => (b['orders'] as int).compareTo(a['orders'] as int));

    return Container(
      decoration: _cardDecoration(radius: 14),
      child: Column(
        children: [
          ...sorted.asMap().entries.map((entry) {
            final i      = entry.key;
            final emp    = entry.value;
            final rank   = i + 1;
            final isLast = i == sorted.length - 1;

            return Column(
              children: [
                _LeaderboardRow(rank: rank, emp: emp),
                if (!isLast)
                  const Divider(
                    height: 0.5, thickness: 0.5,
                    color: AppColors.divider,
                    indent: 14, endIndent: 14,
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  final int rank;
  final Map<String, dynamic> emp;
  const _LeaderboardRow({required this.rank, required this.emp});

  Color get _rankColor {
    switch (rank) {
      case 1: return AppColors.amber;
      case 2: return const Color(0xFF9CA3AF); // silver
      case 3: return const Color(0xFFB45309); // bronze
      default: return AppColors.textMuted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final rc       = _rankColor;
    final isActive = emp['isActive'] as bool;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          // Rank badge
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: rc.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: rc.withOpacity(0.35)),
            ),
            alignment: Alignment.center,
            child: Text(
              '$rank',
              style: TextStyle(
                color: rc, fontSize: 11, fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Employee avatar
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? AppColors.greenSoft : AppColors.panelBg,
              border: Border.all(
                color: isActive
                    ? AppColors.green.withOpacity(0.3)
                    : AppColors.border,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              (emp['name'] as String)[0].toUpperCase(),
              style: TextStyle(
                color: isActive ? AppColors.green : AppColors.textMuted,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Name + role
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(emp['name'] as String, style: AppTextStyles.titleSM),
                Text(emp['role'] as String, style: AppTextStyles.labelXS),
              ],
            ),
          ),

          // Score chips
          Row(
            children: [
              _ScoreChip(label: '${emp['visits']}V', color: AppColors.blue, soft: AppColors.blueSoft),
              const SizedBox(width: 5),
              _ScoreChip(label: '${emp['orders']}O', color: AppColors.purple, soft: AppColors.purpleSoft),
            ],
          ),
        ],
      ),
    );
  }
}

/// Reusable score chip — exportable.
class _ScoreChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color soft;
  const _ScoreChip({required this.label, required this.color, required this.soft});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// TASK COMPLETION CARD  — public & reusable
// ════════════════════════════════════════════════════════

class TaskCompletionCard extends StatelessWidget {
  final ManagerViewModel vm;
  const TaskCompletionCard({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    final total      = vm.tasks.length;
    final completed  = vm.tasks.where((t) => t.status == 'completed').length;
    final inProgress = vm.tasks.where((t) => t.status == 'inProgress').length;
    final pending    = vm.tasks.where((t) => t.status == 'pending').length;
    final rate       = total == 0 ? 0.0 : completed / total;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(radius: 14),
      child: Column(
        children: [
          // Rate + donut row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Completion Rate', style: AppTextStyles.labelSM),
                    const SizedBox(height: 4),
                    Text(
                      '${(rate * 100).toStringAsFixed(0)}%',
                      style: AppTextStyles.heading.copyWith(
                        fontSize: 28,
                        color: AppColors.green,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 70,
                height: 70,
                child: CustomPaint(
                  painter: _DonutPainter(rate: rate),
                  child: Center(
                    child: Text(
                      '$completed/$total',
                      style: AppTextStyles.titleSM.copyWith(fontSize: 10),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: rate,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.green),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 16),

          // Stat row
          Row(
            children: [
              _TaskStat(label: 'Completed',   count: completed,  color: AppColors.green,  soft: AppColors.greenSoft),
              _TaskStat(label: 'In Progress', count: inProgress, color: AppColors.blue,   soft: AppColors.blueSoft),
              _TaskStat(label: 'Pending',     count: pending,    color: AppColors.textMuted, soft: AppColors.panelBg),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskStat extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final Color soft;
  const _TaskStat({
    required this.label,
    required this.count,
    required this.color,
    required this.soft,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: soft,
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.2)),
            ),
            alignment: Alignment.center,
            child: Text(
              '$count',
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: AppTextStyles.labelXS,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// DONUT PAINTER  — light surface aware
// ════════════════════════════════════════════════════════

class _DonutPainter extends CustomPainter {
  final double rate;
  const _DonutPainter({required this.rate});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;

    // Track ring
    final bgPaint = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7;

    // Fill arc
    final fgPaint = Paint()
      ..color = AppColors.green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);
    if (rate > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -3.14159 / 2,
        rate * 2 * 3.14159,
        false,
        fgPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) => old.rate != rate;
}

// ════════════════════════════════════════════════════════
// LOADING STATE
// ════════════════════════════════════════════════════════

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: AppColors.purple,
            ),
          ),
          SizedBox(height: 14),
          Text('Loading report...', style: AppTextStyles.bodySM),
        ],
      ),
    );
  }
}