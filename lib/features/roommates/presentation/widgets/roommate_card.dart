import 'package:flutter/material.dart';

import '../../domain/entities/roommate_entity.dart';

class RoommateCard extends StatelessWidget {
  final RoommateEntity roommate;
  final VoidCallback? onDelete;

  const RoommateCard({super.key, required this.roommate, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final initial = roommate.name.isNotEmpty ? roommate.name[0].toUpperCase() : '?';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.black,
            child: Text(initial, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(roommate.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(roommate.email, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
              ],
            ),
          ),
          if (onDelete != null)
            IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.red[300]),
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }
}
