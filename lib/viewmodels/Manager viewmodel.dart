import 'package:flutter/material.dart';

// ── MODELS ─────────────────────────────────────────────────────────────────────

class EmployeeStatus {
  final String id;
  final String name;
  final String role;
  final bool isActive;
  final String lastSeen;
  final double lat;
  final double lng;
  final String currentLocation;
  final int visitsToday;
  final int ordersToday;
  final double distanceCovered;
  final String checkInTime;

  const EmployeeStatus({
    required this.id,
    required this.name,
    required this.role,
    required this.isActive,
    required this.lastSeen,
    required this.lat,
    required this.lng,
    required this.currentLocation,
    required this.visitsToday,
    required this.ordersToday,
    required this.distanceCovered,
    required this.checkInTime,
  });
}

class TaskModel {
  final String id;
  final String title;
  final String description;
  final String assignedTo;
  final String assignedToId;
  final String dueDate;
  final String priority; // high, medium, low
  String status; // pending, inProgress, completed
  final String createdAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.assignedTo,
    required this.assignedToId,
    required this.dueDate,
    required this.priority,
    required this.status,
    required this.createdAt,
  });
}

// ── MANAGER VIEW MODEL ─────────────────────────────────────────────────────────

class ManagerViewModel extends ChangeNotifier {
  bool isLoading = false;
  bool isSubmittingTask = false;

  // Team data
  List<EmployeeStatus> teamMembers = [];
  List<TaskModel> tasks = [];

  // Team dashboard stats
  int totalEmployees = 0;
  int activeEmployees = 0;
  int totalVisitsToday = 0;
  int totalOrdersToday = 0;
  double totalRevenue = 0;
  double teamDistanceCovered = 0;

  // Task form
  String taskTitle = '';
  String taskDescription = '';
  String taskDueDate = '';
  String taskPriority = 'medium';
  String selectedAssigneeId = '';
  String selectedAssigneeName = 'Select Employee';
 
  // Filter
  String taskFilter = 'All';
  final List<String> taskFilters = [
    'All', 'Pending', 'In Progress', 'Completed'
  ];
  final List<String> priorities = ['high', 'medium', 'low'];

  // ── FETCH TEAM DASHBOARD DATA ───────────────────────────────
  // TODO: Replace with GET /manager/dashboard
  Future<void> fetchTeamData() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));

    teamMembers = [
      const EmployeeStatus(
        id: 'EMP001', name: 'Ravi Kumar', role: 'Field Agent',
        isActive: true, lastSeen: 'Now',
        lat: 17.3850, lng: 78.4867,
        currentLocation: 'Banjara Hills, Hyderabad',
        visitsToday: 4, ordersToday: 6,
        distanceCovered: 14.2, checkInTime: '09:00 AM',
      ),
      const EmployeeStatus(
        id: 'EMP002', name: 'Priya Sharma', role: 'Field Agent',
        isActive: true, lastSeen: '2 min ago',
        lat: 17.4399, lng: 78.3489,
        currentLocation: 'Kukatpally, Hyderabad',
        visitsToday: 3, ordersToday: 4,
        distanceCovered: 9.8, checkInTime: '09:15 AM',
      ),
      const EmployeeStatus(
        id: 'EMP003', name: 'Suresh Reddy', role: 'Team Lead',
        isActive: true, lastSeen: '5 min ago',
        lat: 17.4947, lng: 78.3996,
        currentLocation: 'Kondapur, Hyderabad',
        visitsToday: 5, ordersToday: 8,
        distanceCovered: 18.5, checkInTime: '08:45 AM',
      ),
      const EmployeeStatus(
        id: 'EMP004', name: 'Anita Singh', role: 'Field Agent',
        isActive: false, lastSeen: '1 hr ago',
        lat: 17.4239, lng: 78.4738,
        currentLocation: 'Jubilee Hills, Hyderabad',
        visitsToday: 2, ordersToday: 2,
        distanceCovered: 6.3, checkInTime: '10:00 AM',
      ),
      const EmployeeStatus(
        id: 'EMP005', name: 'Vijay Nair', role: 'Field Agent',
        isActive: true, lastSeen: 'Now',
        lat: 17.4504, lng: 78.3809,
        currentLocation: 'Madhapur, Hyderabad',
        visitsToday: 3, ordersToday: 5,
        distanceCovered: 11.0, checkInTime: '09:30 AM',
      ),
    ];

    // Compute stats
    totalEmployees = teamMembers.length;
    activeEmployees = teamMembers.where((e) => e.isActive).length;
    totalVisitsToday =
        teamMembers.fold(0, (s, e) => s + e.visitsToday);
    totalOrdersToday =
        teamMembers.fold(0, (s, e) => s + e.ordersToday);
    totalRevenue = 48750.0;
    teamDistanceCovered = teamMembers.fold(
        0.0, (s, e) => s + e.distanceCovered);

    isLoading = false;
    notifyListeners();
  }

  // ── FETCH TASKS ─────────────────────────────────────────────
  // TODO: Replace with GET /manager/tasks
  Future<void> fetchTasks() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));

    tasks = [
      TaskModel(
        id: 'TSK001', title: 'Visit Metro Cash & Carry',
        description: 'Check stock levels and place reorder if needed.',
        assignedTo: 'Ravi Kumar', assignedToId: 'EMP001',
        dueDate: 'Today, 03:00 PM', priority: 'high',
        status: 'inProgress', createdAt: '09:00 AM',
      ),
      TaskModel(
        id: 'TSK002', title: 'Submit Weekly Sales Report',
        description: 'Compile and submit sales data for this week.',
        assignedTo: 'Suresh Reddy', assignedToId: 'EMP003',
        dueDate: 'Today, 05:00 PM', priority: 'high',
        status: 'pending', createdAt: '08:00 AM',
      ),
      TaskModel(
        id: 'TSK003', title: 'New Product Demo — D-Mart',
        description: 'Conduct product demonstration at D-Mart Kukatpally.',
        assignedTo: 'Priya Sharma', assignedToId: 'EMP002',
        dueDate: 'Today, 02:00 PM', priority: 'medium',
        status: 'completed', createdAt: '08:30 AM',
      ),
      TaskModel(
        id: 'TSK004', title: 'Collect Payments — Spencer\'s',
        description: 'Collect pending payment of ₹12,400.',
        assignedTo: 'Vijay Nair', assignedToId: 'EMP005',
        dueDate: 'Tomorrow, 12:00 PM', priority: 'medium',
        status: 'pending', createdAt: '10:00 AM',
      ),
      TaskModel(
        id: 'TSK005', title: 'Customer Feedback Survey',
        description: 'Conduct 5 customer feedback surveys in the area.',
        assignedTo: 'Anita Singh', assignedToId: 'EMP004',
        dueDate: 'Tomorrow, 04:00 PM', priority: 'low',
        status: 'pending', createdAt: '11:00 AM',
      ),
    ];

    isLoading = false;
    notifyListeners();
  }

  // ── SUBMIT TASK ─────────────────────────────────────────────
  // TODO: POST /manager/tasks
  Future<bool> submitTask(BuildContext context) async {
    if (taskTitle.isEmpty || selectedAssigneeId.isEmpty) {
      _showSnack(
          context, 'Fill task title and assignee', const Color(0xFFEF4444));
      return false;
    }

    isSubmittingTask = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 700));

    tasks.insert(
      0,
      TaskModel(
        id: 'TSK${tasks.length + 1}',
        title: taskTitle,
        description: taskDescription,
        assignedTo: selectedAssigneeName,
        assignedToId: selectedAssigneeId,
        dueDate: taskDueDate.isEmpty ? 'No deadline' : taskDueDate,
        priority: taskPriority,
        status: 'pending',
        createdAt: 'Just now',
      ),
    );

    taskTitle = '';
    taskDescription = '';
    taskDueDate = '';
    taskPriority = 'medium';
    selectedAssigneeId = '';
    selectedAssigneeName = 'Select Employee';

    isSubmittingTask = false;
    notifyListeners();

    _showSnack(context, 'Task assigned successfully!',
        const Color(0xFF22C55E));
    return true;
  }

  // ── UPDATE TASK STATUS ──────────────────────────────────────
  // TODO: PATCH /manager/tasks/:id
  void updateTaskStatus(String taskId, String newStatus) {
    final task = tasks.where((t) => t.id == taskId).toList();
    if (task.isNotEmpty) {
      task[0].status = newStatus;
      notifyListeners();
    }
  }

  void setFilter(String f) {
    taskFilter = f;
    notifyListeners();
  }

  void setAssignee(String id, String name) {
    selectedAssigneeId = id;
    selectedAssigneeName = name;
    notifyListeners();
  }

  void setPriority(String p) {
    taskPriority = p;
    notifyListeners();
  }

  void updateTaskField(String field, String value) {
    switch (field) {
      case 'title': taskTitle = value; break;
      case 'description': taskDescription = value; break;
      case 'dueDate': taskDueDate = value; break;
    }
    notifyListeners();
  }

  List<TaskModel> get filteredTasks {
    if (taskFilter == 'All') return tasks;
    return tasks.where((t) {
      switch (taskFilter) {
        case 'Pending': return t.status == 'pending';
        case 'In Progress': return t.status == 'inProgress';
        case 'Completed': return t.status == 'completed';
        default: return true;
      }
    }).toList();
  }

  // Performance report data (mock)
  // TODO: GET /manager/performance
  List<Map<String, dynamic>> get performanceData => teamMembers
      .map((e) => {
            'name': e.name,
            'visits': e.visitsToday,
            'orders': e.ordersToday,
            'distance': e.distanceCovered,
            'isActive': e.isActive,
            'role': e.role,
          })
      .toList();

  void _showSnack(BuildContext context, String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: color.withOpacity(0.9),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ));
  }
}