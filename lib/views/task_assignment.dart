// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:saas/viewmodels/Manager%20viewmodel.dart';

// class TaskAssignmentScreen extends StatefulWidget {
//   const TaskAssignmentScreen({super.key});

//   @override
//   State<TaskAssignmentScreen> createState() => _TaskAssignmentScreenState();
// }

// class _TaskAssignmentScreenState extends State<TaskAssignmentScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabCtrl;

//   @override
//   void initState() {
//     super.initState();
//     _tabCtrl = TabController(length: 2, vsync: this);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final vm = Provider.of<ManagerViewModel>(context, listen: false);
//       vm.fetchTeamData();
//       vm.fetchTasks();
//     });
//   }

//   @override
//   void dispose() {
//     _tabCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF0B0F1C),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildTopBar(context),
//             _buildTabBar(),
//             Expanded(
//               child: TabBarView(
//                 controller: _tabCtrl,
//                 children: const [_AssignTaskTab(), _TaskListTab()],
//               ),
//             ),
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
//                 Text('Task Assignment',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700)),
//                 Text('Assign & track team tasks',
//                     style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 11)),
//               ],
//             ),
//           ),
//           Container(
//             width: 38, height: 38,
//             decoration: BoxDecoration(
//               color: const Color(0xFF38BDF8).withOpacity(0.1),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: const Color(0xFF38BDF8).withOpacity(0.3)),
//             ),
//             child: const Icon(Icons.add_task_rounded,
//                 color: Color(0xFF38BDF8), size: 18),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTabBar() {
//     return Container(
//       color: const Color(0xFF0B0F1C),
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: TabBar(
//         controller: _tabCtrl,
//         labelColor: const Color(0xFF38BDF8),
//         unselectedLabelColor: const Color(0xFF5A6A8A),
//         labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
//         unselectedLabelStyle: const TextStyle(fontSize: 13),
//         indicatorColor: const Color(0xFF38BDF8),
//         indicatorSize: TabBarIndicatorSize.label,
//         indicatorWeight: 2,
//         dividerColor: const Color(0xFF1E2D40),
//         tabs: const [Tab(text: 'Assign Task'), Tab(text: 'All Tasks')],
//       ),
//     );
//   }
// }

// class _AssignTaskTab extends StatelessWidget {
//   const _AssignTaskTab();

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<ManagerViewModel>(context);
//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
//       child: Column(
//         children: [
//           _FormCard(
//             title: 'Task Details',
//             icon: Icons.assignment_outlined,
//             iconColor: const Color(0xFF38BDF8),
//             children: [
//               _formLabel('Task Title *'),
//               const SizedBox(height: 7),
//               _GlowField(
//                 hint: 'e.g. Visit Metro Cash & Carry',
//                 icon: Icons.title_rounded,
//                 accentColor: const Color(0xFF38BDF8),
//                 onChanged: (v) => vm.updateTaskField('title', v),
//               ),
//               const SizedBox(height: 14),
//               _formLabel('Description'),
//               const SizedBox(height: 7),
//               _GlowField(
//                 hint: 'Task details and instructions...',
//                 icon: Icons.description_outlined,
//                 maxLines: 3,
//                 accentColor: const Color(0xFF38BDF8),
//                 onChanged: (v) => vm.updateTaskField('description', v),
//               ),
//               const SizedBox(height: 14),
//               _formLabel('Due Date / Time'),
//               const SizedBox(height: 7),
//               _GlowField(
//                 hint: 'e.g. Today, 03:00 PM',
//                 icon: Icons.schedule_outlined,
//                 accentColor: const Color(0xFF38BDF8),
//                 onChanged: (v) => vm.updateTaskField('dueDate', v),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           _FormCard(
//             title: 'Assignment',
//             icon: Icons.person_add_outlined,
//             iconColor: const Color(0xFF818CF8),
//             children: [
//               _formLabel('Priority'),
//               const SizedBox(height: 8),
//               Row(
//                 children: vm.priorities.map((p) {
//                   final active = vm.taskPriority == p;
//                   final color = p == 'high'
//                       ? const Color(0xFFEF4444)
//                       : p == 'medium'
//                           ? const Color(0xFFF59E0B)
//                           : const Color(0xFF22C55E);
//                   return Expanded(
//                     child: GestureDetector(
//                       onTap: () => vm.setPriority(p),
//                       child: AnimatedContainer(
//                         duration: const Duration(milliseconds: 160),
//                         margin: EdgeInsets.only(right: p != 'low' ? 8 : 0),
//                         padding: const EdgeInsets.symmetric(vertical: 10),
//                         decoration: BoxDecoration(
//                           color: active
//                               ? color.withOpacity(0.12)
//                               : const Color(0xFF0F172A),
//                           borderRadius: BorderRadius.circular(9),
//                           border: Border.all(
//                             color: active
//                                 ? color.withOpacity(0.5)
//                                 : const Color(0xFF1E3A5F),
//                             width: active ? 1.5 : 1,
//                           ),
//                         ),
//                         alignment: Alignment.center,
//                         child: Text(
//                           p[0].toUpperCase() + p.substring(1),
//                           style: TextStyle(
//                             color: active ? color : const Color(0xFF5A6A8A),
//                             fontSize: 12,
//                             fontWeight:
//                                 active ? FontWeight.w700 : FontWeight.normal,
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//               const SizedBox(height: 14),
//               _formLabel('Assign To *'),
//               const SizedBox(height: 7),
//               _AssigneeDropdown(vm: vm),
//             ],
//           ),
//           const SizedBox(height: 22),
//           _TaskSubmitButton(vm: vm),
//         ],
//       ),
//     );
//   }

//   Widget _formLabel(String text) => Text(text,
//       style: const TextStyle(
//           color: Color(0xFFB0BEC5), fontSize: 12, letterSpacing: 0.4));
// }

// class _AssigneeDropdown extends StatefulWidget {
//   final ManagerViewModel vm;
//   const _AssigneeDropdown({required this.vm});

//   @override
//   State<_AssigneeDropdown> createState() => _AssigneeDropdownState();
// }

// class _AssigneeDropdownState extends State<_AssigneeDropdown> {
//   bool _open = false;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         GestureDetector(
//           onTap: () => setState(() => _open = !_open),
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 180),
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//             decoration: BoxDecoration(
//               color: const Color(0xFF0F172A),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(
//                 color: _open ? const Color(0xFF818CF8) : const Color(0xFF1E3A5F),
//                 width: _open ? 1.5 : 1,
//               ),
//             ),
//             child: Row(
//               children: [
//                 const Icon(Icons.person_outline_rounded,
//                     color: Color(0xFF475569), size: 17),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Text(
//                     widget.vm.selectedAssigneeName,
//                     style: TextStyle(
//                       color: widget.vm.selectedAssigneeName == 'Select Employee'
//                           ? const Color(0xFF334155)
//                           : Colors.white,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 AnimatedRotation(
//                   turns: _open ? 0.5 : 0,
//                   duration: const Duration(milliseconds: 180),
//                   child: const Icon(Icons.keyboard_arrow_down_rounded,
//                       color: Color(0xFF5A6A8A), size: 20),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         AnimatedCrossFade(
//           duration: const Duration(milliseconds: 180),
//           crossFadeState:
//               _open ? CrossFadeState.showFirst : CrossFadeState.showSecond,
//           firstChild: Container(
//             margin: const EdgeInsets.only(top: 4),
//             decoration: BoxDecoration(
//               color: const Color(0xFF1C2333),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: const Color(0xFF1E3A5F)),
//             ),
//             child: Column(
//               children: widget.vm.teamMembers.map((emp) {
//                 final sel = emp.id == widget.vm.selectedAssigneeId;
//                 return InkWell(
//                   onTap: () {
//                     widget.vm.setAssignee(emp.id, emp.name);
//                     setState(() => _open = false);
//                   },
//                   borderRadius: BorderRadius.circular(10),
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 14, vertical: 11),
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 28, height: 28,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: emp.isActive
//                                 ? const Color(0xFF22C55E)
//                                 : const Color(0xFF5A6A8A),
//                           ),
//                           alignment: Alignment.center,
//                           child: Text(emp.name[0].toUpperCase(),
//                               style: const TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: 11)),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(emp.name,
//                                   style: TextStyle(
//                                     color: sel
//                                         ? const Color(0xFF818CF8)
//                                         : Colors.white,
//                                     fontSize: 13,
//                                     fontWeight: sel
//                                         ? FontWeight.w600
//                                         : FontWeight.normal,
//                                   )),
//                               Text(emp.role,
//                                   style: const TextStyle(
//                                       color: Color(0xFF5A6A8A), fontSize: 10)),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           width: 6, height: 6,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: emp.isActive
//                                 ? const Color(0xFF22C55E)
//                                 : const Color(0xFF5A6A8A),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//           secondChild: const SizedBox.shrink(),
//         ),
//       ],
//     );
//   }
// }

// class _TaskSubmitButton extends StatefulWidget {
//   final ManagerViewModel vm;
//   const _TaskSubmitButton({required this.vm});

//   @override
//   State<_TaskSubmitButton> createState() => _TaskSubmitButtonState();
// }

// class _TaskSubmitButtonState extends State<_TaskSubmitButton>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _ctrl = AnimationController(
//       vsync: this, duration: const Duration(milliseconds: 110));
//   late final Animation<double> _scale = Tween(begin: 1.0, end: 0.97)
//       .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) async {
//         _ctrl.reverse();
//         final success = await widget.vm.submitTask(context);
//         if (success && context.mounted) {
//           DefaultTabController.of(context).animateTo(1);
//         }
//       },
//       onTapCancel: () => _ctrl.reverse(),
//       child: ScaleTransition(
//         scale: _scale,
//         child: Container(
//           width: double.infinity,
//           height: 52,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(12),
//             gradient: const LinearGradient(
//                 colors: [Color(0xFF0284C7), Color(0xFF38BDF8)]),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFF38BDF8).withOpacity(0.28),
//                 blurRadius: 16,
//                 offset: const Offset(0, 5),
//               ),
//             ],
//           ),
//           alignment: Alignment.center,
//           child: widget.vm.isSubmittingTask
//               ? const SizedBox(
//                   width: 22, height: 22,
//                   child: CircularProgressIndicator(
//                       color: Colors.white, strokeWidth: 2.2))
//               : const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.send_rounded, color: Colors.white, size: 17),
//                     SizedBox(width: 8),
//                     Text('ASSIGN TASK',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w700,
//                           letterSpacing: 2,
//                         )),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }

// class _TaskListTab extends StatelessWidget {
//   const _TaskListTab();

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<ManagerViewModel>(context);
//     return Column(
//       children: [
//         SizedBox(
//           height: 50,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             itemCount: vm.taskFilters.length,
//             itemBuilder: (_, i) {
//               final f = vm.taskFilters[i];
//               final active = vm.taskFilter == f;
//               return GestureDetector(
//                 onTap: () => vm.setFilter(f),
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 160),
//                   margin: const EdgeInsets.only(right: 8),
//                   padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//                   decoration: BoxDecoration(
//                     color: active
//                         ? const Color(0xFF38BDF8).withOpacity(0.12)
//                         : const Color(0xFF111827),
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(
//                       color: active
//                           ? const Color(0xFF38BDF8).withOpacity(0.5)
//                           : const Color(0xFF1E3A5F),
//                     ),
//                   ),
//                   child: Text(f,
//                       style: TextStyle(
//                         color: active
//                             ? const Color(0xFF38BDF8)
//                             : const Color(0xFF5A6A8A),
//                         fontSize: 12,
//                         fontWeight:
//                             active ? FontWeight.w600 : FontWeight.normal,
//                       )),
//                 ),
//               );
//             },
//           ),
//         ),
//         Expanded(
//           child: ListView.builder(
//             padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
//             itemCount: vm.filteredTasks.length,
//             itemBuilder: (_, i) =>
//                 _TaskCard(task: vm.filteredTasks[i], vm: vm),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _TaskCard extends StatelessWidget {
//   final TaskModel task;
//   final ManagerViewModel vm;
//   const _TaskCard({required this.task, required this.vm});

//   Color get _priorityColor {
//     switch (task.priority) {
//       case 'high':   return const Color(0xFFEF4444);
//       case 'medium': return const Color(0xFFF59E0B);
//       default:       return const Color(0xFF22C55E);
//     }
//   }

//   Color get _statusColor {
//     switch (task.status) {
//       case 'completed':  return const Color(0xFF22C55E);
//       case 'inProgress': return const Color(0xFF38BDF8);
//       default:           return const Color(0xFF5A6A8A);
//     }
//   }

//   String get _statusLabel {
//     switch (task.status) {
//       case 'completed':  return 'Completed';
//       case 'inProgress': return 'In Progress';
//       default:           return 'Pending';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: _priorityColor.withOpacity(0.2)),
//       ),
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: 3, height: 42,
//                   decoration: BoxDecoration(
//                       color: _priorityColor,
//                       borderRadius: BorderRadius.circular(2)),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(task.title,
//                           style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 13,
//                               fontWeight: FontWeight.w600)),
//                       const SizedBox(height: 3),
//                       if (task.description.isNotEmpty)
//                         Text(task.description,
//                             style: const TextStyle(
//                                 color: Color(0xFF5A6A8A), fontSize: 11),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
//                   decoration: BoxDecoration(
//                     color: _priorityColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(6),
//                     border: Border.all(color: _priorityColor.withOpacity(0.3)),
//                   ),
//                   child: Text(
//                     task.priority[0].toUpperCase() + task.priority.substring(1),
//                     style: TextStyle(
//                         color: _priorityColor,
//                         fontSize: 9,
//                         fontWeight: FontWeight.w700),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const Divider(height: 1, color: Color(0xFF1E2D40)),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
//             child: Row(
//               children: [
//                 const Icon(Icons.person_outline_rounded,
//                     color: Color(0xFF818CF8), size: 12),
//                 const SizedBox(width: 4),
//                 Expanded(
//                   child: Text(task.assignedTo,
//                       style: const TextStyle(
//                           color: Color(0xFF818CF8),
//                           fontSize: 10,
//                           fontWeight: FontWeight.w500),
//                       overflow: TextOverflow.ellipsis),
//                 ),
//                 const SizedBox(width: 6),
//                 GestureDetector(
//                   onTap: () => _showStatusPicker(context, task, vm),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
//                     decoration: BoxDecoration(
//                       color: _statusColor.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(color: _statusColor.withOpacity(0.3)),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(_statusLabel,
//                             style: TextStyle(
//                                 color: _statusColor,
//                                 fontSize: 9,
//                                 fontWeight: FontWeight.w600)),
//                         const SizedBox(width: 2),
//                         Icon(Icons.keyboard_arrow_down_rounded,
//                             color: _statusColor, size: 11),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showStatusPicker(
//       BuildContext context, TaskModel task, ManagerViewModel vm) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: const Color(0xFF111827),
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       builder: (_) => Padding(
//         padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//                 width: 36, height: 4,
//                 margin: const EdgeInsets.only(bottom: 16),
//                 decoration: BoxDecoration(
//                     color: const Color(0xFF1E3A5F),
//                     borderRadius: BorderRadius.circular(2))),
//             const Text('Update Status',
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700)),
//             const SizedBox(height: 16),
//             ...[
//               ('pending',    'Pending',     const Color(0xFF5A6A8A)),
//               ('inProgress', 'In Progress', const Color(0xFF38BDF8)),
//               ('completed',  'Completed',   const Color(0xFF22C55E)),
//             ].map((s) => GestureDetector(
//                   onTap: () {
//                     vm.updateTaskStatus(task.id, s.$1);
//                     Navigator.pop(context);
//                   },
//                   child: Container(
//                     width: double.infinity,
//                     margin: const EdgeInsets.only(bottom: 8),
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 13, horizontal: 16),
//                     decoration: BoxDecoration(
//                       color: task.status == s.$1
//                           ? s.$3.withOpacity(0.1)
//                           : const Color(0xFF0F172A),
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(
//                         color: task.status == s.$1
//                             ? s.$3.withOpacity(0.4)
//                             : const Color(0xFF1E3A5F),
//                       ),
//                     ),
//                     child: Text(s.$2,
//                         style: TextStyle(
//                           color: task.status == s.$1 ? s.$3 : Colors.white,
//                           fontSize: 13,
//                           fontWeight: task.status == s.$1
//                               ? FontWeight.w600
//                               : FontWeight.normal,
//                         )),
//                   ),
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ── FORM CARD ──────────────────────────────────────────────────────────────────

// class _FormCard extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final Color iconColor;
//   final List<Widget> children;
//   const _FormCard({
//     required this.title,
//     required this.icon,
//     required this.iconColor,
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFF1E2D40)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
//             child: Row(
//               children: [
//                 Container(
//                   width: 30, height: 30,
//                   decoration: BoxDecoration(
//                     color: iconColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(icon, color: iconColor, size: 15),
//                 ),
//                 const SizedBox(width: 10),
//                 Text(title,
//                     style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 13,
//                         fontWeight: FontWeight.w600)),
//               ],
//             ),
//           ),
//           const Divider(height: 1, color: Color(0xFF1E2D40)),
//           Padding(
//             padding: const EdgeInsets.all(14),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: children,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── GLOW TEXT FIELD ────────────────────────────────────────────────────────────

// class _GlowField extends StatefulWidget {
//   final String hint;
//   final IconData icon;
//   final Color accentColor;
//   final int maxLines;
//   final TextInputType keyboardType;
//   final ValueChanged<String> onChanged;
//   const _GlowField({
//     required this.hint,
//     required this.icon,
//     required this.accentColor,
//     required this.onChanged,
//     this.maxLines = 1,
//     this.keyboardType = TextInputType.text,
//   });

//   @override
//   State<_GlowField> createState() => _GlowFieldState();
// }

// class _GlowFieldState extends State<_GlowField> {
//   bool _focused = false;

//   @override
//   Widget build(BuildContext context) {
//     return Focus(
//       onFocusChange: (f) => setState(() => _focused = f),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         decoration: BoxDecoration(
//           color: const Color(0xFF0F172A),
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(
//             color: _focused ? widget.accentColor : const Color(0xFF1E3A5F),
//             width: _focused ? 1.5 : 1.0,
//           ),
//           boxShadow: _focused
//               ? [
//                   BoxShadow(
//                     color: widget.accentColor.withOpacity(0.10),
//                     blurRadius: 8,
//                     spreadRadius: 1,
//                   )
//                 ]
//               : [],
//         ),
//         child: TextField(
//           maxLines: widget.maxLines,
//           keyboardType: widget.keyboardType,
//           style: const TextStyle(color: Colors.white, fontSize: 14),
//           onChanged: widget.onChanged,
//           decoration: InputDecoration(
//             hintText: widget.hint,
//             hintStyle: const TextStyle(color: Color(0xFF334155), fontSize: 13),
//             prefixIcon: widget.maxLines == 1
//                 ? Icon(widget.icon,
//                     color: _focused
//                         ? widget.accentColor
//                         : const Color(0xFF475569),
//                     size: 17)
//                 : null,
//             border: InputBorder.none,
//             contentPadding: EdgeInsets.symmetric(
//               horizontal: widget.maxLines > 1 ? 14 : 4,
//               vertical: 14,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// task_assignment_screen.dart
//
// Flutter implementation of the Task Assignment screen — Light Theme Edition.
// Architecture : MVVM  (Model → ViewModel → View)
// Layout       : Mobile-first, SafeArea aware, no overflow
// Design       : Consistent with MyTasksScreen / StoreVisitsScreen /
//                OrdersDashboard / ActivityLogScreen light SaaS theme

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/Manager viewmodel.dart';

// ════════════════════════════════════════════════════════
// DESIGN TOKENS — import from shared app_colors.dart in production
// ════════════════════════════════════════════════════════

abstract class AppColors {
  // Backgrounds
  static const Color scaffold   = Color(0xFFF5F7FA);
  static const Color card       = Color(0xFFFFFFFF);
  static const Color cardAlt    = Color(0xFFF9FAFB);
  static const Color panelBg    = Color(0xFFEEF2F7);

  // Borders & dividers
  static const Color border     = Color(0xFFE4E9F0);
  static const Color divider    = Color(0xFFF0F2F6);

  // Text
  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textMuted     = Color(0xFF9CA3AF);

  // Accents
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

  // Shadows
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowMid   = Color(0x14000000);
}

abstract class AppTextStyles {
  static const TextStyle labelXS = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.7,
    color: AppColors.textMuted,
  );

  static const TextStyle labelSM = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textMuted,
  );

  static const TextStyle bodySM = TextStyle(
    fontSize: 11,
    color: AppColors.textSecondary,
  );

  static const TextStyle bodyMD = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleSM = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMD = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
}

// Shared card decoration — identical across all screens
BoxDecoration _cardDecoration({double radius = 14, Color? color}) =>
    BoxDecoration(
      color: color ?? AppColors.card,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2)),
        BoxShadow(color: AppColors.shadowMid,   blurRadius: 1, offset: Offset(0, 1)),
      ],
    );

// Priority & status color helpers
Color _priorityColor(String priority) {
  switch (priority) {
    case 'high':   return AppColors.red;
    case 'medium': return AppColors.amber;
    default:       return AppColors.green;
  }
}

Color _prioritySoft(String priority) {
  switch (priority) {
    case 'high':   return AppColors.redSoft;
    case 'medium': return AppColors.amberSoft;
    default:       return AppColors.greenSoft;
  }
}

Color _statusColor(String status) {
  switch (status) {
    case 'completed':  return AppColors.green;
    case 'inProgress': return AppColors.blue;
    default:           return AppColors.textMuted;
  }
}

Color _statusSoft(String status) {
  switch (status) {
    case 'completed':  return AppColors.greenSoft;
    case 'inProgress': return AppColors.blueSoft;
    default:           return AppColors.panelBg;
  }
}

String _statusLabel(String status) {
  switch (status) {
    case 'completed':  return 'Completed';
    case 'inProgress': return 'In Progress';
    default:           return 'Pending';
  }
}

// ════════════════════════════════════════════════════════
// SCREEN  (Stateful — owns TabController lifetime only)
// ════════════════════════════════════════════════════════

class TaskAssignmentScreen extends StatefulWidget {
  const TaskAssignmentScreen({super.key});

  @override
  State<TaskAssignmentScreen> createState() => _TaskAssignmentScreenState();
}

class _TaskAssignmentScreenState extends State<TaskAssignmentScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = context.read<ManagerViewModel>();
      vm.fetchTeamData();
      vm.fetchTasks();
    });
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: _TaskAssignmentAppBar(tabCtrl: _tabCtrl),
      body: SafeArea(
        top: false,
        child: TabBarView(
          controller: _tabCtrl,
          children: [
            _AssignTaskTab(tabCtrl: _tabCtrl),
            const _TaskListTab(),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// APP BAR  (includes tab bar in bottom slot)
// ════════════════════════════════════════════════════════

class _TaskAssignmentAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final TabController tabCtrl;
  const _TaskAssignmentAppBar({required this.tabCtrl});

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + 48 + 0.5); // toolbar + tabs + divider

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
          Text(
            'Task Assignment',
            style: AppTextStyles.titleMD.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text('Assign & track team tasks', style: AppTextStyles.bodySM),
        ],
      ),
      actions: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.blueSoft,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.blue.withOpacity(0.25)),
          ),
          child: const Icon(Icons.add_task_rounded, color: AppColors.blue, size: 17),
        ),
        const SizedBox(width: 12),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48.5),
        child: Column(
          children: [
            Container(height: 0.5, color: AppColors.border),
            _TasksTabBar(controller: tabCtrl),
          ],
        ),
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
// TAB BAR
// ════════════════════════════════════════════════════════

class _TasksTabBar extends StatelessWidget {
  final TabController controller;
  const _TasksTabBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.card,
      child: TabBar(
        controller: controller,
        labelColor: AppColors.blue,
        unselectedLabelColor: AppColors.textMuted,
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        indicatorColor: AppColors.blue,
        indicatorWeight: 2,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: AppColors.divider,
        tabs: const [
          Tab(text: 'Assign Task'),
          Tab(text: 'All Tasks'),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// ASSIGN TASK TAB
// ════════════════════════════════════════════════════════

class _AssignTaskTab extends StatelessWidget {
  final TabController tabCtrl;
  const _AssignTaskTab({required this.tabCtrl});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ManagerViewModel>();
    return Column(
      children: [
        // ── Scrollable form area ──
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              children: [
                // Task Details card
                FormCard(
                  title: 'Task Details',
                  icon: Icons.assignment_outlined,
                  iconColor: AppColors.blue,
                  iconSoftColor: AppColors.blueSoft,
                  children: [
                    _FormLabel(text: 'Task Title *'),
                    const SizedBox(height: 7),
                    LightGlowField(
                      hint: 'e.g. Visit Metro Cash & Carry',
                      icon: Icons.title_rounded,
                      onChanged: (v) => vm.updateTaskField('title', v),
                    ),
                    const SizedBox(height: 14),
                    _FormLabel(text: 'Description'),
                    const SizedBox(height: 7),
                    LightGlowField(
                      hint: 'Task details and instructions...',
                      icon: Icons.description_outlined,
                      maxLines: 3,
                      onChanged: (v) => vm.updateTaskField('description', v),
                    ),
                    const SizedBox(height: 14),
                    _FormLabel(text: 'Due Date / Time'),
                    const SizedBox(height: 7),
                    LightGlowField(
                      hint: 'e.g. Today, 03:00 PM',
                      icon: Icons.schedule_outlined,
                      onChanged: (v) => vm.updateTaskField('dueDate', v),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Assignment card
                FormCard(
                  title: 'Assignment',
                  icon: Icons.person_add_outlined,
                  iconColor: AppColors.purple,
                  iconSoftColor: AppColors.purpleSoft,
                  children: [
                    _FormLabel(text: 'Priority'),
                    const SizedBox(height: 8),
                    _PrioritySelector(vm: vm),
                    const SizedBox(height: 14),
                    _FormLabel(text: 'Assign To *'),
                    const SizedBox(height: 7),
                    AssigneeDropdown(vm: vm),
                  ],
                ),
              ],
            ),
          ),
        ),

        // ── Pinned submit button ──
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: AppColors.scaffold,
            border: const Border(
              top: BorderSide(color: AppColors.border, width: 0.5),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowMid,
                blurRadius: 12,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: TaskSubmitButton(vm: vm, tabCtrl: tabCtrl),
          ),
        ),
      ],
    );
  }
}

class _FormLabel extends StatelessWidget {
  final String text;
  const _FormLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.labelSM.copyWith(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      ),
    );
  }
}

// ─── Priority selector ────────────────────────────────────────

class _PrioritySelector extends StatelessWidget {
  final ManagerViewModel vm;
  const _PrioritySelector({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: vm.priorities.asMap().entries.map((entry) {
        final p      = entry.value;
        final isLast = entry.key == vm.priorities.length - 1;
        final active = vm.taskPriority == p;
        final color  = _priorityColor(p);
        final soft   = _prioritySoft(p);
        final label  = p[0].toUpperCase() + p.substring(1);

        return Expanded(
          child: GestureDetector(
            onTap: () => vm.setPriority(p),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              margin: EdgeInsets.only(right: isLast ? 0 : 8),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: active ? soft : AppColors.panelBg,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(
                  color: active ? color.withOpacity(0.4) : AppColors.border,
                  width: active ? 1.5 : 1,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                style: TextStyle(
                  color: active ? color : AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ════════════════════════════════════════════════════════
// ASSIGNEE DROPDOWN  — public & reusable
// ════════════════════════════════════════════════════════

class AssigneeDropdown extends StatefulWidget {
  final ManagerViewModel vm;
  const AssigneeDropdown({super.key, required this.vm});

  @override
  State<AssigneeDropdown> createState() => _AssigneeDropdownState();
}

class _AssigneeDropdownState extends State<AssigneeDropdown> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final vm          = widget.vm;
    final hasSelection = vm.selectedAssigneeName != 'Select Employee';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Trigger
        GestureDetector(
          onTap: () => setState(() => _open = !_open),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _open ? AppColors.blue : AppColors.border,
                width: _open ? 1.5 : 1,
              ),
              boxShadow: const [
                BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  Icons.person_outline_rounded,
                  color: _open ? AppColors.blue : AppColors.textMuted,
                  size: 17,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    vm.selectedAssigneeName,
                    style: AppTextStyles.bodyMD.copyWith(
                      color: hasSelection ? AppColors.textPrimary : AppColors.textMuted,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: _open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 180),
                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Options
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 180),
          crossFadeState:
              _open ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          firstChild: Container(
            margin: const EdgeInsets.only(top: 6),
            decoration: _cardDecoration(radius: 12),
            child: Column(
              children: vm.teamMembers.asMap().entries.map((entry) {
                final emp    = entry.value;
                final isLast = entry.key == vm.teamMembers.length - 1;
                final sel    = emp.id == vm.selectedAssigneeId;

                return Column(
                  children: [
                    InkWell(
                      onTap: () {
                        vm.setAssignee(emp.id, emp.name);
                        setState(() => _open = false);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            _EmployeeAvatar(emp: emp),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    emp.name,
                                    style: AppTextStyles.titleSM.copyWith(
                                      color: sel
                                          ? AppColors.blue
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(emp.role, style: AppTextStyles.bodySM),
                                ],
                              ),
                            ),
                            // Active dot
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: emp.isActive
                                    ? AppColors.green
                                    : AppColors.textMuted,
                              ),
                            ),
                            if (sel) ...[
                              const SizedBox(width: 8),
                              const Icon(Icons.check_rounded,
                                  color: AppColors.blue, size: 16),
                            ],
                          ],
                        ),
                      ),
                    ),
                    if (!isLast)
                      const Divider(
                          height: 0.5,
                          thickness: 0.5,
                          color: AppColors.divider,
                          indent: 14,
                          endIndent: 14),
                  ],
                );
              }).toList(),
            ),
          ),
          secondChild: const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _EmployeeAvatar extends StatelessWidget {
  final dynamic emp; // EmployeeModel from ViewModel
  const _EmployeeAvatar({required this.emp});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: emp.isActive ? AppColors.greenSoft : AppColors.panelBg,
        border: Border.all(
          color: emp.isActive
              ? AppColors.green.withOpacity(0.3)
              : AppColors.border,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        emp.name[0].toUpperCase(),
        style: TextStyle(
          color: emp.isActive ? AppColors.green : AppColors.textMuted,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// TASK SUBMIT BUTTON  — public & reusable
// ════════════════════════════════════════════════════════

class TaskSubmitButton extends StatefulWidget {
  final ManagerViewModel vm;
  final TabController tabCtrl;
  const TaskSubmitButton({super.key, required this.vm, required this.tabCtrl});

  @override
  State<TaskSubmitButton> createState() => _TaskSubmitButtonState();
}

class _TaskSubmitButtonState extends State<TaskSubmitButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 110),
  );
  late final Animation<double> _scale = Tween(begin: 1.0, end: 0.97)
      .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => _ctrl.forward(),
      onTapCancel: () => _ctrl.reverse(),
      onTapUp: (_) async {
        _ctrl.reverse();
        final success = await widget.vm.submitTask(context);
        if (success && context.mounted) {
          widget.tabCtrl.animateTo(1);
        }
      },
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: double.infinity,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.blue,
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
                color: AppColors.blue.withOpacity(0.25),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: widget.vm.isSubmittingTask
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.2,
                  ),
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send_rounded, color: Colors.white, size: 17),
                    SizedBox(width: 8),
                    Text(
                      'ASSIGN TASK',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// TASK LIST TAB
// ════════════════════════════════════════════════════════

class _TaskListTab extends StatelessWidget {
  const _TaskListTab();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ManagerViewModel>();
    return Column(
      children: [
        // Filter chips
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: vm.taskFilters.length,
            itemBuilder: (_, i) {
              final f      = vm.taskFilters[i];
              final active = vm.taskFilter == f;
              return TaskFilterChip(
                label: f,
                isActive: active,
                onTap: () => vm.setFilter(f),
              );
            },
          ),
        ),

        // Task list
        Expanded(
          child: vm.filteredTasks.isEmpty
              ? const _EmptyTaskState()
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                  itemCount: vm.filteredTasks.length,
                  itemBuilder: (_, i) =>
                      AssignedTaskCard(task: vm.filteredTasks[i], vm: vm),
                ),
        ),
      ],
    );
  }
}

// ─── Filter chip ──────────────────────────────────────────────

/// Reusable task filter chip — consistent with VisitFilterChip & OrderFilterChip.
class TaskFilterChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const TaskFilterChip({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isActive ? AppColors.blue.withOpacity(0.08) : AppColors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? AppColors.blue.withOpacity(0.35) : AppColors.border,
          ),
          boxShadow: isActive
              ? []
              : const [BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1))],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.blue : AppColors.textSecondary,
            fontSize: 12,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ─── Empty state ──────────────────────────────────────────────

class _EmptyTaskState extends StatelessWidget {
  const _EmptyTaskState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.panelBg,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.task_alt_outlined,
                color: AppColors.textMuted, size: 24),
          ),
          const SizedBox(height: 12),
          Text('No tasks found',
              style: AppTextStyles.bodyMD
                  .copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// ASSIGNED TASK CARD  — public & reusable
// ════════════════════════════════════════════════════════

class AssignedTaskCard extends StatelessWidget {
  final TaskModel task;
  final ManagerViewModel vm;
  const AssignedTaskCard({super.key, required this.task, required this.vm});

  @override
  Widget build(BuildContext context) {
    final pColor = _priorityColor(task.priority);
    final pSoft  = _prioritySoft(task.priority);
    final pLabel = task.priority[0].toUpperCase() + task.priority.substring(1);
    final sColor = _statusColor(task.status);
    final sSoft  = _statusSoft(task.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(color: AppColors.shadowLight, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Priority bar
                Container(
                  width: 3,
                  height: 44,
                  decoration: BoxDecoration(
                    color: pColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                // Title + description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(task.title, style: AppTextStyles.titleMD),
                      const SizedBox(height: 3),
                      if (task.description.isNotEmpty)
                        Text(
                          task.description,
                          style: AppTextStyles.bodySM,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                // Priority badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: pSoft,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: pColor.withOpacity(0.3)),
                  ),
                  child: Text(
                    pLabel,
                    style: TextStyle(
                      color: pColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 0.5, thickness: 0.5, color: AppColors.divider),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                // Assignee
                const Icon(Icons.person_outline_rounded,
                    color: AppColors.purple, size: 13),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    task.assignedTo,
                    style: AppTextStyles.bodySM.copyWith(
                      color: AppColors.purple,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                // Status picker trigger
                GestureDetector(
                  onTap: () => _showStatusPicker(context, task, vm),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: sSoft,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: sColor.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _statusLabel(task.status),
                          style: TextStyle(
                            color: sColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Icon(Icons.keyboard_arrow_down_rounded,
                            color: sColor, size: 13),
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
  }

  void _showStatusPicker(
      BuildContext context, TaskModel task, ManagerViewModel vm) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _StatusPickerSheet(task: task, vm: vm),
    );
  }
}

class _StatusPickerSheet extends StatelessWidget {
  final TaskModel task;
  final ManagerViewModel vm;
  const _StatusPickerSheet({required this.task, required this.vm});

  static const _options = [
    ('pending',    'Pending'),
    ('inProgress', 'In Progress'),
    ('completed',  'Completed'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text(
            'Update Status',
            style: AppTextStyles.titleMD.copyWith(fontSize: 15),
          ),
          const SizedBox(height: 16),
          ..._options.map((opt) {
            final statusKey = opt.$1;
            final label     = opt.$2;
            final isActive  = task.status == statusKey;
            final color     = _statusColor(statusKey);
            final soft      = _statusSoft(statusKey);

            return GestureDetector(
              onTap: () {
                vm.updateTaskStatus(task.id, statusKey);
                Navigator.pop(context);
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                    vertical: 13, horizontal: 16),
                decoration: BoxDecoration(
                  color: isActive ? soft : AppColors.panelBg,
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(
                    color: isActive ? color.withOpacity(0.35) : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: isActive ? color : AppColors.textPrimary,
                        fontSize: 13,
                        fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    if (isActive)
                      Icon(Icons.check_rounded, color: color, size: 16),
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

// ════════════════════════════════════════════════════════
// FORM CARD  — public & reusable
// ════════════════════════════════════════════════════════

class FormCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color iconSoftColor;
  final List<Widget> children;

  const FormCard({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.iconSoftColor,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _cardDecoration(radius: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: iconSoftColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: iconColor.withOpacity(0.2)),
                  ),
                  child: Icon(icon, color: iconColor, size: 15),
                ),
                const SizedBox(width: 10),
                Text(title, style: AppTextStyles.titleSM),
              ],
            ),
          ),
          const Divider(height: 0.5, thickness: 0.5, color: AppColors.divider),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// LIGHT GLOW TEXT FIELD  — public & reusable
// ════════════════════════════════════════════════════════

class LightGlowField extends StatefulWidget {
  final String hint;
  final IconData icon;
  final int maxLines;
  final TextInputType keyboardType;
  final ValueChanged<String> onChanged;

  const LightGlowField({
    super.key,
    required this.hint,
    required this.icon,
    required this.onChanged,
    this.maxLines    = 1,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<LightGlowField> createState() => _LightGlowFieldState();
}

class _LightGlowFieldState extends State<LightGlowField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _focused ? AppColors.blue : AppColors.border,
            width: _focused ? 1.5 : 1,
          ),
          boxShadow: _focused
              ? [
                  BoxShadow(
                    color: AppColors.blue.withOpacity(0.08),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ]
              : const [
                  BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
                ],
        ),
        child: TextField(
          maxLines: widget.maxLines,
          keyboardType: widget.keyboardType,
          style: AppTextStyles.bodyMD,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: AppTextStyles.bodySM.copyWith(color: AppColors.textMuted),
            prefixIcon: widget.maxLines == 1
                ? Icon(
                    widget.icon,
                    color: _focused ? AppColors.blue : AppColors.textMuted,
                    size: 17,
                  )
                : null,
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: widget.maxLines > 1 ? 14 : 4,
              vertical: 13,
            ),
          ),
        ),
      ),
    );
  }
}