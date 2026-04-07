// import 'package:flutter/material.dart';
// import 'package:saas/viewmodels/tanent_dashboard.dart';
// import 'common_widgets.dart';

// class TenantHeaderCard extends StatelessWidget {
//   final TenantViewModel vm;

//   const TenantHeaderCard({super.key, required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: cardDecoration(),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [

//           /// 🌐 LEFT ICON BOX
//           Container(
//             padding: const EdgeInsets.all(14),
//             decoration: BoxDecoration(
//               color: const Color(0xFF3F6DF6),
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: const Icon(
//               Icons.public,
//               color: Colors.white,
//               size: 22,
//             ),
//           ),

//           const SizedBox(width: 14),

//           /// 📄 TEXT CONTENT
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [

//                 /// TITLE
//                 Text(
//                   vm.tenant.name.toUpperCase(),
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: Color(0xFF0F172A),
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 /// SUB ROW (DOMAIN + ID)
//                 Row(
//                   children: [
//                     const Icon(Icons.language,
//                         size: 14, color: Color(0xFF64748B)),
//                     const SizedBox(width: 4),
//                     const Text(
//                       "trackforce.io",
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF64748B),
//                       ),
//                     ),

//                     const SizedBox(width: 8),
//                     const Text("|",
//                         style: TextStyle(color: Color(0xFFCBD5E1))),
//                     const SizedBox(width: 8),

//                     const Icon(Icons.badge,
//                         size: 14, color: Color(0xFF64748B)),
//                     const SizedBox(width: 4),

//                     Text(
//                       "ID: ${vm.tenant.id}",
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF64748B),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           /// ✅ ACTIVE BADGE
//           Container(
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               color: const Color(0xFF3F6DF6).withOpacity(0.1),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text(
//               "ACTIVE",
//               style: TextStyle(
//                 color: Color(0xFF3F6DF6),
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:saas/viewmodels/tanent_dashboard.dart';
import 'common_widgets.dart';

class TenantHeaderCard extends StatelessWidget {
  final TenantViewModel vm;

  const TenantHeaderCard({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          /// 🌐 LEFT ICON BOX
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF3F6DF6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.public,
              color: Colors.white,
              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          /// 📄 TEXT CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// TITLE
                Text(
                  vm.tenant.name.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),

                const SizedBox(height: 6),

                /// ✅ RESPONSIVE SUB ROW (FIXED)
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [

                    /// 🌐 DOMAIN
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.language,
                            size: 14, color: Color(0xFF64748B)),
                        SizedBox(width: 4),
                        Text(
                          "trackforce.io",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),

                    /// DIVIDER
                    const Text("|",
                        style: TextStyle(color: Color(0xFFCBD5E1))),

                    /// 🆔 ID
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.badge,
                            size: 14, color: Color(0xFF64748B)),
                        const SizedBox(width: 4),
                        Text(
                          "ID: ${vm.tenant.id}",
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          /// ✅ ACTIVE BADGE
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF3F6DF6).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "ACTIVE",
              style: TextStyle(
                color: Color(0xFF3F6DF6),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}