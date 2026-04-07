// ═══════════════════════════════════════════════════════════════
//  FILE: lib/views/live_tracking_screen.dart
//  Mobile-first Live Tracking — drawer panel + map view
// ═══════════════════════════════════════════════════════════════

// ignore_for_file: library_private_types_in_public_api

import 'dart:math';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────
// PALETTE
// ─────────────────────────────────────────────────────────────
class _C {
  static const bg         = Color(0xFFF0F2F8);
  static const white      = Color(0xFFFFFFFF);
  static const border     = Color(0xFFE2E8F0);
  static const textDark   = Color(0xFF0F172A);
  static const textMid    = Color(0xFF64748B);
  static const textLight  = Color(0xFF94A3B8);
  static const blue       = Color(0xFF3F6DF6);
  static const blueBg     = Color(0xFFEEF2FF);
  static const green      = Color(0xFF16A34A);
  static const greenBg    = Color(0xFFDCFCE7);
  static const orange     = Color(0xFFEA580C);
  static const red        = Color(0xFFDC2626);
  static const mapBg      = Color(0xFFE8ECF4);
  static const shadow     = Color(0x0C000000);
  static const panelBg    = Color(0xFFFFFFFF);
}

// ─────────────────────────────────────────────────────────────
// MOCK DATA
// ─────────────────────────────────────────────────────────────
enum _MoveStatus { moving, idle, offline }

class _Agent {
  final String id, name, initials, zone, task;
  final double speed, lat, lng;
  final _MoveStatus status;
  const _Agent({
    required this.id, required this.name, required this.initials,
    required this.zone, required this.task, required this.speed,
    required this.lat, required this.lng, required this.status,
  });
}

const _agents = [
  _Agent(id:'1', name:'John Doe',      initials:'JD', zone:'North',   task:'Store Visit',    speed:45, lat:0.20, lng:0.30, status:_MoveStatus.moving),
  _Agent(id:'2', name:'Priya Sharma',  initials:'PS', zone:'Central', task:'Order Delivery', speed:38, lat:0.35, lng:0.55, status:_MoveStatus.moving),
  _Agent(id:'3', name:'Rahul Verma',   initials:'RV', zone:'South',   task:'Client Meeting', speed:52, lat:0.55, lng:0.25, status:_MoveStatus.moving),
  _Agent(id:'4', name:'Anjali Singh',  initials:'AS', zone:'East',    task:'Store Visit',    speed:41, lat:0.65, lng:0.60, status:_MoveStatus.moving),
  _Agent(id:'5', name:'Karan Mehta',   initials:'KM', zone:'West',    task:'Order Delivery', speed:29, lat:0.45, lng:0.75, status:_MoveStatus.moving),
  _Agent(id:'6', name:'Neha Gupta',    initials:'NG', zone:'North',   task:'Site Survey',    speed:0,  lat:0.25, lng:0.65, status:_MoveStatus.idle),
  _Agent(id:'7', name:'Amit Kumar',    initials:'AK', zone:'Central', task:'Store Visit',    speed:60, lat:0.75, lng:0.40, status:_MoveStatus.moving),
  _Agent(id:'8', name:'Divya Nair',    initials:'DN', zone:'South',   task:'Inspection',     speed:0,  lat:0.80, lng:0.70, status:_MoveStatus.idle),
  _Agent(id:'9', name:'Vijay Patel',   initials:'VP', zone:'East',    task:'Order Delivery', speed:33, lat:0.15, lng:0.50, status:_MoveStatus.moving),
  _Agent(id:'10',name:'Sunita Rao',    initials:'SR', zone:'West',    task:'Client Meeting', speed:0,  lat:0.60, lng:0.15, status:_MoveStatus.offline),
  _Agent(id:'11',name:'Manish Tiwari', initials:'MT', zone:'North',   task:'Store Visit',    speed:47, lat:0.40, lng:0.85, status:_MoveStatus.moving),
  _Agent(id:'12',name:'Pooja Joshi',   initials:'PJ', zone:'Central', task:'Site Survey',    speed:22, lat:0.85, lng:0.30, status:_MoveStatus.moving),
];

// ─────────────────────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────────────────────
class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen>
    with TickerProviderStateMixin {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _searchCtrl  = TextEditingController();
  _Agent? _selected;
  late AnimationController _pulseCtrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400))
      ..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.85, end: 1.15)
        .animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  List<_Agent> get _filtered {
    final q = _searchCtrl.text.toLowerCase();
    return q.isEmpty
        ? _agents
        : _agents.where((a) =>
            a.name.toLowerCase().contains(q) ||
            a.zone.toLowerCase().contains(q)).toList();
  }

  int get _activeCount =>
      _agents.where((a) => a.status == _MoveStatus.moving).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _C.bg,
      // ── Drawer (left panel — Active Force list)
      drawer: _AgentDrawer(
        agents: _filtered,
        selected: _selected,
        searchCtrl: _searchCtrl,
        activeCount: _activeCount,
        onSearch: () => setState(() {}),
        onSelect: (a) {
          setState(() => _selected = a);
          Navigator.of(context).pop();
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar
            _TopBar(
              scaffoldKey: _scaffoldKey,
              searchCtrl: _searchCtrl,
              onSearch: () => setState(() {}),
              activeCount: _activeCount,
            ),
            // ── Map area (fills remaining space)
            Expanded(
              child: _MapView(
                agents: _agents,
                selected: _selected,
                pulse: _pulse,
                onAgentTap: (a) => setState(() => _selected = a),
              ),
            ),
          ],
        ),
      ),
      // ── Bottom sheet: selected agent detail
      bottomSheet: _selected != null
          ? _AgentDetailSheet(
              agent: _selected!,
              onClose: () => setState(() => _selected = null),
            )
          : null,
    );
  }
}

// ─────────────────────────────────────────────────────────────
// TOP BAR
// ─────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final TextEditingController searchCtrl;
  final VoidCallback onSearch;
  final int activeCount;
  const _TopBar({
    required this.scaffoldKey, required this.searchCtrl,
    required this.onSearch, required this.activeCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _C.white,
      padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
      child: Row(
        children: [
          // Back button
          // if (Navigator.of(context).canPop()) ...[
          //   GestureDetector(
          //     onTap: () => Navigator.of(context).pop(),
          //     child: Container(
          //       width: 34, height: 34,
          //       decoration: BoxDecoration(
          //           color: _C.bg,
          //           borderRadius: BorderRadius.circular(9),
          //           border: Border.all(color: _C.border)),
          //       child: const Icon(Icons.arrow_back_ios_new_rounded,
          //           size: 14, color: _C.textMid),
          //     ),
          //   ),
          //   const SizedBox(width: 8),
          // ],
          // Drawer toggle
          GestureDetector(
            onTap: () => scaffoldKey.currentState?.openDrawer(),
            child: Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                  color: _C.bg,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: _C.border)),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(Icons.people_alt_outlined,
                        size: 17, color: _C.textMid),
                  ),
                  Positioned(
                    top: 5, right: 5,
                    child: Container(
                      width: 14, height: 14,
                      decoration: const BoxDecoration(
                          color: _C.green, shape: BoxShape.circle),
                      child: Center(
                        child: Text('$activeCount',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 7,
                                fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Title
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Live Tracking',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: _C.textDark,
                        letterSpacing: -0.3)),
                Text('Monitor your field executives in real-time.',
                    style: TextStyle(fontSize: 10, color: _C.textMid)),
              ],
            ),
          ),
          // Search
          SizedBox(
            width: 150,
            height: 34,
            child: TextField(
              controller: searchCtrl,
              onChanged: (_) => onSearch(),
              style: const TextStyle(fontSize: 12),
              decoration: InputDecoration(
                hintText: 'Search employee...',
                hintStyle:
                    const TextStyle(color: _C.textLight, fontSize: 11),
                prefixIcon: const Icon(Icons.search,
                    size: 16, color: _C.textLight),
                filled: true,
                fillColor: _C.bg,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: _C.border)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: _C.border)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide:
                        const BorderSide(color: _C.blue, width: 1.5)),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Filter icon
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(
                color: _C.bg,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: _C.border)),
            child: const Icon(Icons.tune_rounded,
                size: 17, color: _C.textMid),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// AGENT DRAWER (left panel)
// ─────────────────────────────────────────────────────────────
class _AgentDrawer extends StatelessWidget {
  final List<_Agent> agents;
  final _Agent? selected;
  final TextEditingController searchCtrl;
  final int activeCount;
  final VoidCallback onSearch;
  final ValueChanged<_Agent> onSelect;
  const _AgentDrawer({
    required this.agents, required this.selected,
    required this.searchCtrl, required this.activeCount,
    required this.onSearch, required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 280,
      backgroundColor: _C.white,
      child: SafeArea(
        child: Column(
          children: [
            // ── Drawer header
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: _C.border))),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                            color: _C.blueBg,
                            borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.people_alt_outlined,
                            size: 18, color: _C.blue),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Active Force',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: _C.textDark)),
                            Row(
                              children: [
                                Container(
                                    width: 7, height: 7,
                                    decoration: const BoxDecoration(
                                        color: _C.green,
                                        shape: BoxShape.circle)),
                                const SizedBox(width: 4),
                                Text('$activeCount active now',
                                    style: const TextStyle(
                                        fontSize: 10.5,
                                        color: _C.green,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 30, height: 30,
                          decoration: BoxDecoration(
                              color: _C.bg,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: _C.border)),
                          child: const Icon(Icons.chevron_left_rounded,
                              size: 18, color: _C.textMid),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Search inside drawer
                  SizedBox(
                    height: 38,
                    child: TextField(
                      controller: searchCtrl,
                      onChanged: (_) => onSearch(),
                      style: const TextStyle(fontSize: 12),
                      decoration: InputDecoration(
                        hintText: 'Search agents...',
                        hintStyle: const TextStyle(
                            color: _C.textLight, fontSize: 11),
                        prefixIcon: const Icon(Icons.search,
                            size: 16, color: _C.textLight),
                        filled: true,
                        fillColor: _C.bg,
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                const BorderSide(color: _C.border)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                const BorderSide(color: _C.border)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                                color: _C.blue, width: 1.5)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Stats row
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: _C.border))),
              child: Row(
                children: [
                  _DrawerStat(
                    '${_agents.where((a) => a.status == _MoveStatus.moving).length}',
                    'Moving', _C.green),
                  _DrawerStat(
                    '${_agents.where((a) => a.status == _MoveStatus.idle).length}',
                    'Idle', _C.orange),
                  _DrawerStat(
                    '${_agents.where((a) => a.status == _MoveStatus.offline).length}',
                    'Offline', _C.red),
                ],
              ),
            ),

            // ── Agent list
            Expanded(
              child: agents.isEmpty
                  ? const Center(
                      child: Text('No agents found',
                          style: TextStyle(
                              color: _C.textLight, fontSize: 13)))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      itemCount: agents.length,
                      itemBuilder: (_, i) => _AgentTile(
                        agent: agents[i],
                        isSelected: selected?.id == agents[i].id,
                        onTap: () => onSelect(agents[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerStat extends StatelessWidget {
  final String value, label;
  final Color color;
  const _DrawerStat(this.value, this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: color)),
          Text(label,
              style: const TextStyle(
                  fontSize: 9.5, color: _C.textLight)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// AGENT TILE (inside drawer)
// ─────────────────────────────────────────────────────────────
class _AgentTile extends StatelessWidget {
  final _Agent agent;
  final bool isSelected;
  final VoidCallback onTap;
  const _AgentTile(
      {required this.agent, required this.isSelected, required this.onTap});

  Color get _statusColor {
    switch (agent.status) {
      case _MoveStatus.moving:  return _C.green;
      case _MoveStatus.idle:    return _C.orange;
      case _MoveStatus.offline: return _C.red;
    }
  }

  String get _statusLabel {
    switch (agent.status) {
      case _MoveStatus.moving:  return 'MOVING • ${agent.speed.toInt()} KM/H';
      case _MoveStatus.idle:    return 'IDLE • ${agent.zone}';
      case _MoveStatus.offline: return 'OFFLINE';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? _C.blueBg : _C.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: isSelected ? _C.blue.withOpacity(0.4) : _C.border),
        ),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                color: isSelected ? _C.blue : _C.blueBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(agent.initials,
                    style: TextStyle(
                        color: isSelected ? Colors.white : _C.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(width: 10),
            // Name + status
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(agent.name,
                      style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: _C.textDark),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Container(
                          width: 6, height: 6,
                          decoration: BoxDecoration(
                              color: _statusColor,
                              shape: BoxShape.circle)),
                      const SizedBox(width: 4),
                      Text(_statusLabel,
                          style: TextStyle(
                              fontSize: 9.5,
                              color: _statusColor,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            // Navigate arrow
            Container(
              width: 26, height: 26,
              decoration: BoxDecoration(
                color: isSelected
                    ? _C.blue.withOpacity(0.1)
                    : _C.bg,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.navigation_outlined,
                  size: 13,
                  color: isSelected ? _C.blue : _C.textLight),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// MAP VIEW  (custom-painted mock map)
// ─────────────────────────────────────────────────────────────
class _MapView extends StatelessWidget {
  final List<_Agent> agents;
  final _Agent? selected;
  final Animation<double> pulse;
  final ValueChanged<_Agent> onAgentTap;
  const _MapView({
    required this.agents, required this.selected,
    required this.pulse, required this.onAgentTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Map background
        Positioned.fill(
          child: CustomPaint(painter: _MapPainter()),
        ),

        // Agent dots on map
        ...agents.map((a) {
          final isSelected = selected?.id == a.id;
          return _AgentDot(
            agent: a,
            pulse: pulse,
            isSelected: isSelected,
            onTap: () => onAgentTap(a),
          );
        }),

        // Map overlay label (bottom left) — Central Hub
        Positioned(
          bottom: 16, left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: _C.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _C.border),
              boxShadow: const [
                BoxShadow(color: _C.shadow, blurRadius: 8)
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_city_rounded,
                    size: 13, color: _C.textMid),
                SizedBox(width: 5),
                Text('Central Hub: Sector 45, HQ',
                    style: TextStyle(
                        fontSize: 11,
                        color: _C.textDark,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ),

        // Map zoom controls (bottom right)
        Positioned(
          bottom: 16, right: 16,
          child: Column(
            children: [
              _ZoomBtn(Icons.add),
              const SizedBox(height: 4),
              _ZoomBtn(Icons.remove),
              const SizedBox(height: 4),
              _ZoomBtn(Icons.my_location_rounded),
            ],
          ),
        ),

        // Placeholder if no agents
        if (agents.isEmpty)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(
                      color: _C.blueBg,
                      borderRadius: BorderRadius.circular(16)),
                  child: const Icon(Icons.map_outlined,
                      size: 30, color: _C.blue),
                ),
                const SizedBox(height: 14),
                const Text('Interactive Map View',
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _C.textDark)),
                const SizedBox(height: 4),
                const Text('Loading geospatial data layers...',
                    style: TextStyle(
                        fontSize: 11.5, color: _C.textMid)),
              ],
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// AGENT DOT on map
// ─────────────────────────────────────────────────────────────
class _AgentDot extends StatelessWidget {
  final _Agent agent;
  final Animation<double> pulse;
  final bool isSelected;
  final VoidCallback onTap;
  const _AgentDot({
    required this.agent, required this.pulse,
    required this.isSelected, required this.onTap,
  });

  Color get _color {
    switch (agent.status) {
      case _MoveStatus.moving:  return _C.green;
      case _MoveStatus.idle:    return _C.orange;
      case _MoveStatus.offline: return _C.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final x = agent.lng * (size.width - 60) + 10;
    final y = agent.lat * (size.height * 0.65) + 10;

    return Positioned(
      left: x - 22,
      top: y - 22,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedBuilder(
          animation: pulse,
          builder: (_, child) => Stack(
            alignment: Alignment.center,
            children: [
              if (isSelected || agent.status == _MoveStatus.moving)
                Transform.scale(
                  scale: pulse.value,
                  child: Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: _color.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              child!,
            ],
          ),
          child: Container(
            width: isSelected ? 46 : 38,
            height: isSelected ? 46 : 38,
            decoration: BoxDecoration(
              color: isSelected ? _C.blue : _C.white,
              shape: BoxShape.circle,
              border: Border.all(
                  color: isSelected ? _C.blue : _color,
                  width: isSelected ? 2.5 : 2),
              boxShadow: [
                BoxShadow(
                    color: _color.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2))
              ],
            ),
            child: Center(
              child: Text(agent.initials,
                  style: TextStyle(
                      color: isSelected ? Colors.white : _C.textDark,
                      fontSize: isSelected ? 11 : 9.5,
                      fontWeight: FontWeight.w800)),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// MAP PAINTER (grid + roads)
// ─────────────────────────────────────────────────────────────
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Background
    canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = const Color(0xFFECEFF4));

    // Grid lines
    final gridPaint = Paint()
      ..color = const Color(0xFFD8DEE9)
      ..strokeWidth = 0.5;
    for (int i = 0; i <= 20; i++) {
      final x = size.width * i / 20;
      final y = size.height * i / 20;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Roads (horizontal)
    final roadPaint = Paint()
      ..color = const Color(0xFFCDD5E0)
      ..strokeWidth = 3;
    final roadPaint2 = Paint()
      ..color = const Color(0xFFD8DEE9)
      ..strokeWidth = 1.5;

    final roads = [0.18, 0.35, 0.52, 0.68, 0.82];
    for (final r in roads) {
      canvas.drawLine(
          Offset(0, size.height * r),
          Offset(size.width, size.height * r),
          roadPaint);
    }
    // Vertical roads
    final vroads = [0.15, 0.32, 0.50, 0.65, 0.80];
    for (final r in vroads) {
      canvas.drawLine(
          Offset(size.width * r, 0),
          Offset(size.width * r, size.height),
          roadPaint2);
    }

    // Block fills (buildings)
    final blockPaint = Paint()..color = const Color(0xFFD4D9E4);
    final blocks = [
      [0.02, 0.02, 0.12, 0.15],
      [0.20, 0.02, 0.28, 0.15],
      [0.38, 0.02, 0.47, 0.15],
      [0.55, 0.02, 0.62, 0.15],
      [0.68, 0.02, 0.78, 0.15],
      [0.02, 0.20, 0.12, 0.32],
      [0.20, 0.20, 0.30, 0.32],
      [0.38, 0.20, 0.47, 0.32],
      [0.55, 0.20, 0.62, 0.32],
      [0.68, 0.20, 0.77, 0.32],
      [0.02, 0.38, 0.12, 0.48],
      [0.20, 0.38, 0.30, 0.48],
      [0.55, 0.38, 0.62, 0.48],
      [0.68, 0.38, 0.77, 0.48],
      [0.02, 0.55, 0.12, 0.65],
      [0.20, 0.55, 0.30, 0.65],
      [0.38, 0.55, 0.47, 0.65],
      [0.55, 0.55, 0.62, 0.65],
      [0.68, 0.55, 0.77, 0.65],
      [0.02, 0.70, 0.12, 0.95],
      [0.20, 0.70, 0.30, 0.95],
      [0.38, 0.70, 0.47, 0.95],
      [0.55, 0.70, 0.62, 0.95],
      [0.68, 0.70, 0.77, 0.95],
      [0.85, 0.02, 0.97, 0.15],
      [0.85, 0.20, 0.97, 0.32],
      [0.85, 0.38, 0.97, 0.48],
      [0.85, 0.55, 0.97, 0.65],
      [0.85, 0.70, 0.97, 0.95],
    ];
    for (final b in blocks) {
      canvas.drawRRect(
          RRect.fromRectXY(
              Rect.fromLTWH(
                  size.width * b[0],
                  size.height * b[1],
                  size.width * (b[2] - b[0]),
                  size.height * (b[3] - b[1])),
              3, 3),
          blockPaint);
    }

    // Central hub marker
    final hubX = size.width * 0.5;
    final hubY = size.height * 0.5;
    canvas.drawCircle(
        Offset(hubX, hubY), 10,
        Paint()..color = const Color(0xFF3F6DF6).withOpacity(0.2));
    canvas.drawCircle(
        Offset(hubX, hubY), 5,
        Paint()..color = const Color(0xFF3F6DF6));
  }

  @override
  bool shouldRepaint(_) => false;
}

// ─────────────────────────────────────────────────────────────
// AGENT DETAIL BOTTOM SHEET
// ─────────────────────────────────────────────────────────────
class _AgentDetailSheet extends StatelessWidget {
  final _Agent agent;
  final VoidCallback onClose;
  const _AgentDetailSheet(
      {required this.agent, required this.onClose});

  Color get _statusColor {
    switch (agent.status) {
      case _MoveStatus.moving:  return _C.green;
      case _MoveStatus.idle:    return _C.orange;
      case _MoveStatus.offline: return _C.red;
    }
  }

  String get _statusLabel {
    switch (agent.status) {
      case _MoveStatus.moving:  return 'Moving';
      case _MoveStatus.idle:    return 'Idle';
      case _MoveStatus.offline: return 'Offline';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _C.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [BoxShadow(color: _C.shadow, blurRadius: 20)],
      ),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Center(
            child: Container(
              width: 36, height: 4,
              decoration: BoxDecoration(
                  color: _C.border,
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 14),
          // Agent info row
          Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                    color: _C.blue,
                    borderRadius: BorderRadius.circular(12)),
                child: Center(
                  child: Text(agent.initials,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(agent.name,
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: _C.textDark)),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Container(
                            width: 7, height: 7,
                            decoration: BoxDecoration(
                                color: _statusColor,
                                shape: BoxShape.circle)),
                        const SizedBox(width: 5),
                        Text(_statusLabel,
                            style: TextStyle(
                                fontSize: 11,
                                color: _statusColor,
                                fontWeight: FontWeight.w600)),
                        const SizedBox(width: 8),
                        Text('• ${agent.zone} Zone',
                            style: const TextStyle(
                                fontSize: 11, color: _C.textMid)),
                      ],
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onClose,
                child: Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(
                      color: _C.bg,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _C.border)),
                  child: const Icon(Icons.close_rounded,
                      size: 15, color: _C.textMid),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Detail chips
          Row(
            children: [
              Expanded(child: _InfoTile(
                Icons.speed_rounded, 'Speed',
                agent.status == _MoveStatus.moving
                    ? '${agent.speed.toInt()} km/h'
                    : '0 km/h',
                _C.green)),
              const SizedBox(width: 8),
              Expanded(child: _InfoTile(
                Icons.work_outline_rounded, 'Task',
                agent.task, _C.blue)),
              const SizedBox(width: 8),
              Expanded(child: _InfoTile(
                Icons.location_on_outlined, 'Zone',
                agent.zone, _C.orange)),
            ],
          ),
          const SizedBox(height: 12),
          // Track button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: _C.blue,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.navigation_rounded, size: 16),
              label: const Text('Track Live',
                  style: TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;
  const _InfoTile(this.icon, this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(height: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 9.5, color: _C.textLight,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: _C.textDark),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// ZOOM BUTTONS
// ─────────────────────────────────────────────────────────────
class _ZoomBtn extends StatelessWidget {
  final IconData icon;
  const _ZoomBtn(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34, height: 34,
      decoration: BoxDecoration(
        color: _C.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _C.border),
        boxShadow: const [
          BoxShadow(color: _C.shadow, blurRadius: 4)
        ],
      ),
      child: Icon(icon, size: 16, color: _C.textMid),
    );
  }
}