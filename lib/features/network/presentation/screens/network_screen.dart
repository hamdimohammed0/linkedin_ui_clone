import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/core/widgets/scroll_visibility_listener.dart';
import 'package:linkedin_ui_clone/features/network/data/mock/mock_network_people.dart';
import 'package:linkedin_ui_clone/features/network/data/model/network_person_model.dart';
import 'package:linkedin_ui_clone/features/network/presentation/widgets/invitations_section.dart';
import 'package:linkedin_ui_clone/features/network/presentation/widgets/invite_colleagues_section.dart';
import 'package:linkedin_ui_clone/features/network/presentation/widgets/network_overview.dart';
import 'package:linkedin_ui_clone/features/network/presentation/widgets/network_people_list.dart';
import 'package:linkedin_ui_clone/features/network/presentation/widgets/people_section_header.dart';

class NetworkScreen extends StatefulWidget {
  final ValueChanged<bool> onNavigationVisibilityChanged;

  const NetworkScreen({super.key, required this.onNavigationVisibilityChanged});

  @override
  State<NetworkScreen> createState() => _NetworkScreenState();
}

class _NetworkScreenState extends State<NetworkScreen> {
  late List<NetworkPersonModel> _people;

  final Set<int> _pendingRequestIds = {};

  @override
  void initState() {
    super.initState();
    _people = List.of(mockNetworkPeople);
  }

  void _sendConnectionRequest(int personId) {
    setState(() {
      _pendingRequestIds.add(personId);
    });
  }

  void _dismissSuggestion(int personId) {
    setState(() {
      _people.removeWhere((person) => person.id == personId);
      _pendingRequestIds.remove(personId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScrollVisibilityListener(
      onVisibilityChanged: widget.onNavigationVisibilityChanged,
      child: ListView(
        children: [
          const InviteColleaguesSection(),
          const SizedBox(height: 8),

          const InvitationsSection(),
          const SizedBox(height: 8),

          const NetworkOverview(),
          const SizedBox(height: 8),

          const PeopleSectionHeader(),

          NetworkPeopleList(
            people: _people,
            pendingRequestIds: _pendingRequestIds,
            onConnect: _sendConnectionRequest,
            onDismiss: _dismissSuggestion,
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}
