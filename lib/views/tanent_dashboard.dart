import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saas/viewmodels/tanent_dashboard.dart';
import 'package:saas/widgets/app_top_bar.dart';
import '../widgets/app_drawer.dart';
import '../widgets/tenant_header_card.dart';
import '../widgets/alert_card.dart';
import '../widgets/subscription_card.dart';
import '../widgets/employee_card.dart';
import '../widgets/manager_section.dart';
import '../widgets/operations_section.dart';

class TenantDashboardScreen extends StatelessWidget {
  const TenantDashboardScreen({super.key, required String id});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TenantViewModel>();

    return Scaffold(
      drawer: const AppDrawer(),
      backgroundColor: const Color(0xFFF4F7FB),

      appBar: const AppTopBar(),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// HEADER
              TenantHeaderCard(vm: vm),

              const SizedBox(height: 12),

              /// ALERT
              AlertCard(vm: vm),

              const SizedBox(height: 12),

              /// SUBSCRIPTION
              SubscriptionCard(vm: vm),

              const SizedBox(height: 12),

              /// EMPLOYEE
              EmployeeCard(vm: vm),

              const SizedBox(height: 16),

              /// RESPONSIVE SECTION (FIXED)
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 600) {
                    // 📱 MOBILE
                    return Column(
                      children: const [
                        ManagerSection(),
                        SizedBox(height: 12),
                        OperationsSection(),
                      ],
                    );
                  } else {
                    // 💻 TABLET / WEB
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Expanded(child: ManagerSection()),
                        SizedBox(width: 12),
                        Expanded(child: OperationsSection()),
                      ],
                    );
                  }
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}