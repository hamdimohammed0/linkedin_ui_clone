import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/network/data/model/network_person_model.dart';

class NetworkPersonCard extends StatelessWidget {
  final NetworkPersonModel person;
  final bool isPending;
  final VoidCallback onConnect;
  final VoidCallback onDismiss;

  const NetworkPersonCard({
    super.key,
    required this.person,
    required this.isPending,
    required this.onConnect,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed: onDismiss,
              icon: const Icon(Icons.close, size: 20, color: Colors.black54),
            ),
          ),

          CircleAvatar(radius: 35, backgroundImage: AssetImage(person.image)),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              person.name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),

          const SizedBox(height: 6),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              '${person.jobTitle} at ${person.company}',
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            '${person.mutualConnections} mutual connections',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: Colors.black54),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(12),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: isPending ? null : onConnect,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF0A66C2),
                  side: const BorderSide(color: Color(0xFF0A66C2)),
                  shape: const StadiumBorder(),
                ),
                child: Text(isPending ? 'Pending' : 'Connect'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
