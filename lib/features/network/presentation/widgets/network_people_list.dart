import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/features/network/data/model/network_person_model.dart';
import 'package:linkedin_ui_clone/features/network/presentation/widgets/network_person_card.dart';

class NetworkPeopleList extends StatelessWidget {
  final List<NetworkPersonModel> people;
  final Set<int> pendingRequestIds;
  final ValueChanged<int> onConnect;
  final ValueChanged<int> onDismiss;

  const NetworkPeopleList({
    super.key,
    required this.people,
    required this.pendingRequestIds,
    required this.onConnect,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: people.length,
        itemBuilder: (context, index) {
          final person = people[index];

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: NetworkPersonCard(
              person: person,
              isPending: pendingRequestIds.contains(person.id),
              onConnect: () => onConnect(person.id),
              onDismiss: () => onDismiss(person.id),
            ),
          );
        },
      ),
    );
  }
}
