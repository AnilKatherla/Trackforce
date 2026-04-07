// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:saas/viewmodels/Manager%20viewmodel.dart';

// class LiveMapScreen extends StatefulWidget {
//   const LiveMapScreen({super.key});

//   @override
//   State<LiveMapScreen> createState() => _LiveMapScreenState();
// }

// class _LiveMapScreenState extends State<LiveMapScreen> {
//   EmployeeStatus? _selected;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ManagerViewModel>(context, listen: false).fetchTeamData();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<ManagerViewModel>(context);

//     return Scaffold(
//       backgroundColor: const Color(0xFF0B0F1C),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildTopBar(context, vm),
//             Expanded(
//               child: Stack(
//                 children: [
//                   _MapPlaceholder(members: vm.teamMembers, selected: _selected),
//                   Positioned(
//                     bottom: 0, left: 0, right: 0,
//                     child: _EmployeePanel(
//                       members: vm.teamMembers,
//                       selected: _selected,
//                       onSelect: (e) => setState(() => _selected = e),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTopBar(BuildContext context, ManagerViewModel vm) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
//       decoration: const BoxDecoration(
//         color: Color(0xFF0B0F1C),
//         border: Border(bottom: BorderSide(color: Color(0xFF1E2D40), width: 0.8)),
//       ),
//       child: Row(
//         children: [
//           // ── BACK BUTTON ───────────────────────────────────────
//           Material(
//             color: Colors.transparent,
//             child: InkWell(
//               onTap: () => Navigator.pop(context),
//               borderRadius: BorderRadius.circular(10),
//               child: Container(
//                 width: 38, height: 38,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF111827),
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: const Color(0xFF1E3A5F)),
//                 ),
//                 child: const Icon(Icons.arrow_back_ios_new_rounded,
//                     color: Color(0xFF5A6A8A), size: 16),
//               ),
//             ),
//           ),
//           // ──────────────────────────────────────────────────────
//           const SizedBox(width: 12),
//           const Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text('Live Employee Map',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700)),
//                 Text('Real-time location tracking',
//                     style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 11)),
//               ],
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//             decoration: BoxDecoration(
//               color: const Color(0xFF22C55E).withOpacity(0.1),
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.3)),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                     width: 6, height: 6,
//                     decoration: const BoxDecoration(
//                         shape: BoxShape.circle, color: Color(0xFF22C55E))),
//                 const SizedBox(width: 5),
//                 Text('${vm.teamMembers.where((e) => e.isActive).length} Live',
//                     style: const TextStyle(
//                         color: Color(0xFF22C55E),
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _MapPlaceholder extends StatelessWidget {
//   final List<EmployeeStatus> members;
//   final EmployeeStatus? selected;
//   const _MapPlaceholder({required this.members, required this.selected});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       color: const Color(0xFF0A0F1A),
//       child: Stack(
//         children: [
//           CustomPaint(
//             size: Size(MediaQuery.of(context).size.width,
//                 MediaQuery.of(context).size.height),
//             painter: _GridPainter(),
//           ),
//           Positioned(
//             top: 20, left: 0, right: 0,
//             child: Center(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF111827).withOpacity(0.9),
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(color: const Color(0xFF1E3A5F)),
//                 ),
//                 child: const Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.map_outlined, color: Color(0xFF38BDF8), size: 14),
//                     SizedBox(width: 6),
//                     Text('Integrate google_maps_flutter for live map',
//                         style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 11)),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           ...members.asMap().entries.map((e) {
//             final emp = e.value;
//             final isSelected = selected?.id == emp.id;
//             final positions = [
//               const Offset(0.30, 0.25),
//               const Offset(0.60, 0.20),
//               const Offset(0.45, 0.40),
//               const Offset(0.20, 0.50),
//               const Offset(0.70, 0.45),
//             ];
//             final pos = positions[e.key % positions.length];
//             return Positioned(
//               left: MediaQuery.of(context).size.width * pos.dx - 18,
//               top: (MediaQuery.of(context).size.height * 0.55) * pos.dy - 18,
//               child: GestureDetector(
//                 onTap: () {},
//                 child: _MapPin(employee: emp, isSelected: isSelected),
//               ),
//             );
//           }),
//         ],
//       ),
//     );
//   }
// }

// class _MapPin extends StatelessWidget {
//   final EmployeeStatus employee;
//   final bool isSelected;
//   const _MapPin({required this.employee, required this.isSelected});

//   @override
//   Widget build(BuildContext context) {
//     final color = employee.isActive
//         ? const Color(0xFF22C55E)
//         : const Color(0xFF5A6A8A);
//     return Column(
//       children: [
//         AnimatedContainer(
//           duration: const Duration(milliseconds: 200),
//           width: isSelected ? 40 : 34,
//           height: isSelected ? 40 : 34,
//           decoration: BoxDecoration(
//             color: color,
//             shape: BoxShape.circle,
//             border: Border.all(
//                 color: Colors.white.withOpacity(0.8),
//                 width: isSelected ? 2.5 : 1.5),
//             boxShadow: [
//               BoxShadow(
//                   color: color.withOpacity(0.4),
//                   blurRadius: isSelected ? 14 : 8,
//                   spreadRadius: isSelected ? 3 : 1)
//             ],
//           ),
//           alignment: Alignment.center,
//           child: Text(employee.name[0].toUpperCase(),
//               style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w800,
//                   fontSize: isSelected ? 15 : 13)),
//         ),
//         CustomPaint(
//             size: const Size(12, 6),
//             painter: _PinTailPainter(color: color)),
//       ],
//     );
//   }
// }

// class _PinTailPainter extends CustomPainter {
//   final Color color;
//   const _PinTailPainter({required this.color});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()..color = color;
//     final path = Path()
//       ..moveTo(0, 0)
//       ..lineTo(size.width / 2, size.height)
//       ..lineTo(size.width, 0)
//       ..close();
//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(_PinTailPainter old) => false;
// }

// class _GridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = const Color(0xFF1E3A5F).withOpacity(0.25)
//       ..strokeWidth = 0.5;
//     for (double x = 0; x < size.width; x += 40) {
//       canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
//     }
//     for (double y = 0; y < size.height; y += 40) {
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
//     }
//   }

//   @override
//   bool shouldRepaint(_GridPainter old) => false;
// }

// class _EmployeePanel extends StatelessWidget {
//   final List<EmployeeStatus> members;
//   final EmployeeStatus? selected;
//   final ValueChanged<EmployeeStatus> onSelect;
//   const _EmployeePanel(
//       {required this.members, required this.selected, required this.onSelect});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: Color(0xFF0F1620),
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         border: Border(top: BorderSide(color: Color(0xFF1E2D40))),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 36, height: 4,
//             margin: const EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//                 color: const Color(0xFF1E3A5F),
//                 borderRadius: BorderRadius.circular(2)),
//           ),
//           if (selected != null) _SelectedEmployeeDetail(employee: selected!),
//           SizedBox(
//             height: 80,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               itemCount: members.length,
//               itemBuilder: (_, i) {
//                 final emp = members[i];
//                 final isActive = selected?.id == emp.id;
//                 return GestureDetector(
//                   onTap: () => onSelect(emp),
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 180),
//                     margin: const EdgeInsets.only(right: 10),
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: isActive
//                           ? const Color(0xFF818CF8).withOpacity(0.12)
//                           : const Color(0xFF111827),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: isActive
//                             ? const Color(0xFF818CF8).withOpacity(0.4)
//                             : const Color(0xFF1E3A5F),
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 28, height: 28,
//                           decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: emp.isActive
//                                   ? const Color(0xFF22C55E)
//                                   : const Color(0xFF5A6A8A)),
//                           alignment: Alignment.center,
//                           child: Text(emp.name[0].toUpperCase(),
//                               style: const TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: 12)),
//                         ),
//                         const SizedBox(width: 8),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(emp.name.split(' ')[0],
//                                 style: TextStyle(
//                                     color: isActive
//                                         ? Colors.white
//                                         : const Color(0xFFB0BEC5),
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w600)),
//                             Text(emp.isActive ? 'Active' : 'Offline',
//                                 style: TextStyle(
//                                     color: emp.isActive
//                                         ? const Color(0xFF22C55E)
//                                         : const Color(0xFF5A6A8A),
//                                     fontSize: 9)),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 8),
//         ],
//       ),
//     );
//   }
// }

// class _SelectedEmployeeDetail extends StatelessWidget {
//   final EmployeeStatus employee;
//   const _SelectedEmployeeDetail({required this.employee});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: const Color(0xFF818CF8).withOpacity(0.25)),
//       ),
//       child: Row(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(employee.name,
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600)),
//               const SizedBox(height: 2),
//               Row(
//                 children: [
//                   const Icon(Icons.location_on_outlined,
//                       color: Color(0xFF38BDF8), size: 11),
//                   const SizedBox(width: 3),
//                   Text(employee.currentLocation,
//                       style: const TextStyle(
//                           color: Color(0xFF5A6A8A), fontSize: 10)),
//                 ],
//               ),
//             ],
//           ),
//           const Spacer(),
//           _MiniChip('${employee.visitsToday}V', const Color(0xFF38BDF8)),
//           const SizedBox(width: 6),
//           _MiniChip('${employee.ordersToday}O', const Color(0xFF818CF8)),
//           const SizedBox(width: 6),
//           _MiniChip('${employee.distanceCovered}km', const Color(0xFFF59E0B)),
//         ],
//       ),
//     );
//   }
// }

// class _MiniChip extends StatelessWidget {
//   final String label;
//   final Color color;
//   const _MiniChip(this.label, this.color);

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
//               color: color, fontSize: 10, fontWeight: FontWeight.w600)),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saas/viewmodels/Manager%20viewmodel.dart';

class LiveMapScreen extends StatefulWidget {
  const LiveMapScreen({super.key});

  @override
  State<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends State<LiveMapScreen> {
  EmployeeStatus? _selected;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ManagerViewModel>(context, listen: false).fetchTeamData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ManagerViewModel>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context, vm),
            Expanded(
              child: Stack(
                children: [
                  _MapPlaceholder(members: vm.teamMembers, selected: _selected),
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: _EmployeePanel(
                      members: vm.teamMembers,
                      selected: _selected,
                      onSelect: (e) => setState(() => _selected = e),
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

  Widget _buildTopBar(BuildContext context, ManagerViewModel vm) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: Color(0xFFFFFFFF),
        border: Border(bottom: BorderSide(color: Color(0xFFE5EAF0), width: 0.8)),
      ),
      child: Row(
        children: [
          // ── BACK BUTTON ───────────────────────────────────────
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F7FA),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFD0DCE8)),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Color(0xFF7A8FA6), size: 16),
              ),
            ),
          ),
          // ──────────────────────────────────────────────────────
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Live Employee Map',
                    style: TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
                Text('Real-time location tracking',
                    style: TextStyle(color: Color(0xFF7A8FA6), fontSize: 11)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF22C55E).withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Container(
                    width: 6, height: 6,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Color(0xFF22C55E))),
                const SizedBox(width: 5),
                Text('${vm.teamMembers.where((e) => e.isActive).length} Live',
                    style: const TextStyle(
                        color: Color(0xFF22C55E),
                        fontSize: 11,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  final List<EmployeeStatus> members;
  final EmployeeStatus? selected;
  const _MapPlaceholder({required this.members, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF0F4F8),
      child: Stack(
        children: [
          CustomPaint(
            size: Size(MediaQuery.of(context).size.width,
                MediaQuery.of(context).size.height),
            painter: _GridPainter(),
          ),
          Positioned(
            top: 20, left: 0, right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF).withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD0DCE8)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF000000).withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    )
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.map_outlined, color: Color(0xFF0EA5E9), size: 14),
                    SizedBox(width: 6),
                    Text('Integrate google_maps_flutter for live map',
                        style: TextStyle(color: Color(0xFF7A8FA6), fontSize: 11)),
                  ],
                ),
              ),
            ),
          ),
          ...members.asMap().entries.map((e) {
            final emp = e.value;
            final isSelected = selected?.id == emp.id;
            final positions = [
              const Offset(0.30, 0.25),
              const Offset(0.60, 0.20),
              const Offset(0.45, 0.40),
              const Offset(0.20, 0.50),
              const Offset(0.70, 0.45),
            ];
            final pos = positions[e.key % positions.length];
            return Positioned(
              left: MediaQuery.of(context).size.width * pos.dx - 18,
              top: (MediaQuery.of(context).size.height * 0.55) * pos.dy - 18,
              child: GestureDetector(
                onTap: () {},
                child: _MapPin(employee: emp, isSelected: isSelected),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  final EmployeeStatus employee;
  final bool isSelected;
  const _MapPin({required this.employee, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final color = employee.isActive
        ? const Color(0xFF22C55E)
        : const Color(0xFF9EAEC0);
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: isSelected ? 40 : 34,
          height: isSelected ? 40 : 34,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
                color: Colors.white,
                width: isSelected ? 2.5 : 1.5),
            boxShadow: [
              BoxShadow(
                  color: color.withOpacity(0.35),
                  blurRadius: isSelected ? 14 : 8,
                  spreadRadius: isSelected ? 3 : 1)
            ],
          ),
          alignment: Alignment.center,
          child: Text(employee.name[0].toUpperCase(),
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: isSelected ? 15 : 13)),
        ),
        CustomPaint(
            size: const Size(12, 6),
            painter: _PinTailPainter(color: color)),
      ],
    );
  }
}

class _PinTailPainter extends CustomPainter {
  final Color color;
  const _PinTailPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_PinTailPainter old) => false;
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF93B4CC).withOpacity(0.2)
      ..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}

class _EmployeePanel extends StatelessWidget {
  final List<EmployeeStatus> members;
  final EmployeeStatus? selected;
  final ValueChanged<EmployeeStatus> onSelect;
  const _EmployeePanel(
      {required this.members, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: Color(0xFFE5EAF0))),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 16,
            offset: Offset(0, -4),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36, height: 4,
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
                color: const Color(0xFFD0DCE8),
                borderRadius: BorderRadius.circular(2)),
          ),
          if (selected != null) _SelectedEmployeeDetail(employee: selected!),
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: members.length,
              itemBuilder: (_, i) {
                final emp = members[i];
                final isActive = selected?.id == emp.id;
                return GestureDetector(
                  onTap: () => onSelect(emp),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isActive
                          ? const Color(0xFF818CF8).withOpacity(0.08)
                          : const Color(0xFFF5F7FA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isActive
                            ? const Color(0xFF818CF8).withOpacity(0.4)
                            : const Color(0xFFE5EAF0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 28, height: 28,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: emp.isActive
                                  ? const Color(0xFF22C55E)
                                  : const Color(0xFF9EAEC0)),
                          alignment: Alignment.center,
                          child: Text(emp.name[0].toUpperCase(),
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12)),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(emp.name.split(' ')[0],
                                style: TextStyle(
                                    color: isActive
                                        ? const Color(0xFF111827)
                                        : const Color(0xFF374151),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600)),
                            Text(emp.isActive ? 'Active' : 'Offline',
                                style: TextStyle(
                                    color: emp.isActive
                                        ? const Color(0xFF22C55E)
                                        : const Color(0xFF9EAEC0),
                                    fontSize: 9)),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _SelectedEmployeeDetail extends StatelessWidget {
  final EmployeeStatus employee;
  const _SelectedEmployeeDetail({required this.employee});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF818CF8).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(employee.name,
                  style: const TextStyle(
                      color: Color(0xFF111827),
                      fontSize: 13,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      color: Color(0xFF0EA5E9), size: 11),
                  const SizedBox(width: 3),
                  Text(employee.currentLocation,
                      style: const TextStyle(
                          color: Color(0xFF7A8FA6), fontSize: 10)),
                ],
              ),
            ],
          ),
          const Spacer(),
          _MiniChip('${employee.visitsToday}V', const Color(0xFF0EA5E9)),
          const SizedBox(width: 6),
          _MiniChip('${employee.ordersToday}O', const Color(0xFF818CF8)),
          const SizedBox(width: 6),
          _MiniChip('${employee.distanceCovered}km', const Color(0xFFF59E0B)),
        ],
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  final String label;
  final Color color;
  const _MiniChip(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Text(label,
          style: TextStyle(
              color: color, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }
}