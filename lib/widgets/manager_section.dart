import 'package:flutter/material.dart';
import 'common_widgets.dart';

class ManagerSection extends StatelessWidget {
  const ManagerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// HEADER ROW
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "MANAGER STRATEGIC COMMAND",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 4),

                /// underline
                Container(
                  width: 140,
                  height: 2,
                  color: const Color(0xFF3F6DF6),
                ),

                const SizedBox(height: 4),

                const Text(
                  "Strategic organizational overview",
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),

            /// NODES CHIP
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.circle,
                      size: 8, color: Color(0xFF3F6DF6)),
                  SizedBox(width: 6),
                  Text(
                    "32",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF3F6DF6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        /// CARD LIST
        Column(
          children: const [
            _ManagerTile(
              initials: "SM",
              name: "Siddharth Malhotra",
              node: "North Node",
              span: "6",
              index: "99%",
            ),
            SizedBox(height: 10),
            _ManagerTile(
              initials: "AR",
              name: "Ananya Rao",
              node: "South Node",
              span: "11",
              index: "93%",
            ),
            SizedBox(height: 10),
            _ManagerTile(
              initials: "VS",
              name: "Vikram Singh",
              node: "West Node",
              span: "20",
              index: "93%",
            ),
            SizedBox(height: 10),
            _ManagerTile(
              initials: "MK",
              name: "Meera Kapoor",
              node: "East Node",
              span: "18",
              index: "97%",
            ),
            SizedBox(height: 10),
            _ManagerTile(
              initials: "M5",
              name: "Operations Manager #5",
              node: "North Node",
              span: "18",
              index: "95%",
            ),
          ],
        ),

        const SizedBox(height: 14),

        /// VIEW MORE BUTTON
        Center(
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF3F6DF6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "VIEW MORE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 6),
                Icon(Icons.arrow_forward,
                    size: 14, color: Colors.white),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// 🔥 TILE FINAL POLISH
class _ManagerTile extends StatelessWidget {
  final String initials;
  final String name;
  final String node;
  final String span;
  final String index;

  const _ManagerTile({
    required this.initials,
    required this.name,
    required this.node,
    required this.span,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1.2,
        ),
      ),
      child: Row(
        children: [

          /// AVATAR
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFF3F6DF6),
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 12),

          /// NAME + NODE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  node.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF3F6DF6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          /// DIVIDER
          Container(
            height: 30,
            width: 1,
            color: const Color(0xFFE2E8F0),
          ),

          const SizedBox(width: 12),

          /// SPAN
          Column(
            children: [
              const Text("SPAN",
                  style: TextStyle(fontSize: 9, color: Colors.grey)),
              Text(span,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),

          const SizedBox(width: 16),

          /// INDEX
          Column(
            children: [
              const Text("INDEX",
                  style: TextStyle(fontSize: 9, color: Colors.grey)),
              Text(
                index,
                style: const TextStyle(
                  color: Color(0xFF16A34A),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(width: 10),

          /// ARROW
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}