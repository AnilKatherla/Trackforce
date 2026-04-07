import 'package:flutter/material.dart';
import 'package:saas/viewmodels/tanent_dashboard.dart';
import 'common_widgets.dart';

class SubscriptionCard extends StatelessWidget {
  final TenantViewModel vm;

  const SubscriptionCard({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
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
                "SUBSCRIPTION SUMMARY",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xFF0F172A),
                ),
              ),
              chip("PREMIUM SEGMENT"),
            ],
          ),

          const SizedBox(height: 14),

          /// GRID ROW 1
          Row(
            children: [
              Expanded(
                child: _infoBox(
                  title: "ACTIVE TIER",
                  value: vm.tenant.plan,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _infoBox(
                  title: "BILLING",
                  value: vm.tenant.billing,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// GRID ROW 2
          Row(
            children: [
              Expanded(
                child: _infoBox(
                  title: "RENEWAL",
                  value: vm.tenant.renewalDate,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _infoBox(
                  title: "REMAINING",
                  value: "275 Days",
                  highlight: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔥 BOX STYLE (EXACT MATCH)
  Widget _infoBox({
    required String title,
    required String value,
    bool highlight = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlight
              ? const Color(0xFFF59E0B).withOpacity(0.5)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: highlight
                  ? const Color(0xFFF59E0B)
                  : const Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }
}