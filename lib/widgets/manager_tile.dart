import 'package:flutter/material.dart';

class ManagerTile extends StatelessWidget {
  final String name;
  final String node;
  final String span;
  final String index;
  final String initials;

  const ManagerTile({
    super.key,
    required this.name,
    required this.node,
    required this.span,
    required this.index,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.blue,
            child: Text(initials,
                style: const TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 12),

          /// NAME + NODE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style:
                        const TextStyle(fontWeight: FontWeight.bold)),
                Text(node,
                    style: const TextStyle(
                        color: Colors.blue, fontSize: 12)),
              ],
            ),
          ),

          /// STATS
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("SPAN $span"),
              Text("INDEX $index",
                  style: const TextStyle(color: Colors.green)),
            ],
          )
        ],
      ),
    );
  }
}