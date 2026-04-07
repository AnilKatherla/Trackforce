import 'package:flutter/material.dart';
import 'package:saas/views/Order%20revenue%20skeleton%20.dart';
import 'package:saas/views/Tanent_visit.dart';
import 'package:saas/views/common%20dashboard.dart';
import 'package:saas/views/employee_activity.dart';
import 'package:saas/views/login_screen.dart';
import 'package:saas/views/subscription_tanent.dart';
import 'package:saas/views/tanent_activity.dart';
import 'package:saas/views/tanent_analytics.dart' show EnterpriseApp, DashboardScreen;
import 'package:saas/views/tanent_live%20_tracing.dart';
import 'package:saas/views/tanent_notification.dart';
import 'package:saas/views/tanent_profile.dart';
import 'package:saas/views/tanent_settings.dart';
import 'package:saas/views/tenant_dash_employee.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [

            /// 🔷 HEADER (LOGO + TITLE)
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              child: Row(
                children: [

                  /// LOGO
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3F6DF6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.shield,
                        color: Colors.white, size: 20),
                  ),

                  const SizedBox(width: 10),

                  /// TITLE
                  const Text(
                    "TrackForce",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🔥 MENU LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children:  [

                  _DrawerItem(
                    icon: Icons.grid_view,
                    title: "Dashboard",
                    isActive: true, onTap: () {  },
                  ),
                  _DrawerItem(
  icon: Icons.people_outline,
  title: "Employees",
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const EmployeesScreen(),
      ),
    );
  },
),
                      
                  _DrawerItem(
                    icon: Icons.location_on_outlined,
                    title: "Live Tracking", onTap: () { 
                      Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LiveTrackingScreen(),
      ),
    );
                     }, 
                  ),
                  _DrawerItem(
                    icon: Icons.camera_alt_outlined,
                    title: "Visits", onTap: () { 
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_)=>VisitManagementScreen()),
                        );
                     },
                  ),
                  _DrawerItem(
                    icon: Icons.shopping_bag_outlined,
                    title: "Orders & Revenue", onTap: () { 
                        Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const OrderRevenueApp(),
      ),
    );
                     },
                  ),
                  _DrawerItem(
                    icon: Icons.show_chart,
                    title: "Analytics", onTap: () { 
                          Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const EnterpriseApp (),
      ),
                          );
                          

                     },
                  ),
                  _DrawerItem(
                    icon: Icons.access_time,
                    title: "Activity Log", onTap: () { 
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder:(_)=>ActivityTimelineScreen()) ,
                        );
                     },
                  ),
                  _DrawerItem(
                    icon: Icons.credit_card,
                    title: "Subscription", onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:(_)=> SubscriptionBillingScreen()),
                      );
                      },
                  ),
                  _DrawerItem(
                    icon: Icons.person_outline,
                    title: "Profile", onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_)=>ProfileScreen()),
                      );
                      },
                  ),
                  _DrawerItem(
                    icon: Icons.notifications_none,
                    title: "Notifications", onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder:(_)=>NotificationCenterScreen()),
                      );
                      },
                  ),
                   _DrawerItem(
                    icon: Icons.settings,
                    title: "Settings", onTap: () { 
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder:(_)=>SystemSettingsScreen()),
                        );
                     },
                  ),
                ],
              ),
            ),

            /// 🔽 BOTTOM USER CARD
            Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [

                    /// AVATAR
                    const CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(
                        "https://i.pravatar.cc/150?img=3",
                      ),
                    ),

                    const SizedBox(width: 10),

                    /// NAME
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ReatchAll",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            "Tenant",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// LOGOUT ICON
                    // const Icon(Icons.logout, color: Colors.grey),
                    GestureDetector(
  onTap: () {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const CommonDashboardScreen(), // 👈 your login screen
      ),
      (route) => false,
    );
  },
  child: const Icon(Icons.logout, color: Colors.grey),
),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔥 SINGLE ITEM (MATCH DESIGN)
class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback onTap; 

  const _DrawerItem({
    required this.icon,
    required this.title,
    this.isActive = false,
     required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFE0E7FF)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive
              ? const Color(0xFF3F6DF6)
              : const Color(0xFF64748B),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isActive
                ? const Color(0xFF3F6DF6)
                : const Color(0xFF64748B),
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}