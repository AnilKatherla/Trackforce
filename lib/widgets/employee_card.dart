import 'package:flutter/material.dart';
import 'package:saas/viewmodels/tanent_dashboard.dart';
import 'common_widgets.dart';

class EmployeeCard extends StatelessWidget {
  final TenantViewModel vm;

  const EmployeeCard({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    double progress = vm.tenant.managed / vm.tenant.limit;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "EMPLOYEE OVERVIEW",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
              chip("LIVE TELEMETRY", color: Colors.green),
            ],
          ),

          const SizedBox(height: 6),

          /// DISTRIBUTION TEXT
          Text(
            "DISTRIBUTION: ${(progress * 100).toInt()}%",
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 10),

          /// PROGRESS BAR (MATCH DESIGN)
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFE2E8F0),
              valueColor:
                  const AlwaysStoppedAnimation(Color(0xFF3F6DF6)),
            ),
          ),

          const SizedBox(height: 14),

          /// STATS
          Row(
            children: [
              Expanded(
                child: _statBox(
                  value: vm.tenant.managed.toString(),
                  label: "MANAGED",
                ),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: _statBox(
                  value: vm.tenant.limit.toString(),
                  label: "NEXUS LIMIT",
                  color: const Color(0xFF3F6DF6),
                ),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: _statBox(
                  value: vm.tenant.available.toString(),
                  label: "AVAILABLE",
                  color: const Color(0xFF16A34A),
                  borderColor: const Color(0xFF16A34A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔥 EXACT STAT BOX DESIGN
  Widget _statBox({
    required String value,
    required String label,
    Color color = const Color(0xFF0F172A),
    Color? borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: borderColor ?? const Color(0xFFE2E8F0),
          width: 1.2,
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}