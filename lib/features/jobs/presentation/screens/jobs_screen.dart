import 'package:flutter/material.dart';
import 'package:linkedin_ui_clone/core/widgets/scroll_visibility_listener.dart';

import '../../data/mock/mock_jobs.dart';
import '../../data/model/job_model.dart';
import '../widgets/job_options.dart';
import '../widgets/job_section_header.dart';
import '../widgets/job_list.dart';

class JobsScreen extends StatefulWidget {
  final ValueChanged<bool> onNavigationVisibilityChanged;

  const JobsScreen({super.key, required this.onNavigationVisibilityChanged});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  late List<JobModel> _jobs;

  @override
  void initState() {
    super.initState();
    _jobs = List.from(mockJobs);
  }

  void _dismissJob(int jobId) {
    setState(() {
      _jobs.removeWhere((job) => job.id == jobId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScrollVisibilityListener(
      onVisibilityChanged: widget.onNavigationVisibilityChanged,
      child: ListView(
        children: [
          const SizedBox(height: 12),
          const JobOptions(),
          const SizedBox(height: 24),
          const JobSectionHeader(),
          const SizedBox(height: 12),
          JobList(jobs: _jobs, onDismiss: _dismissJob),
          const SizedBox(height: 16),
          if (_jobs.isNotEmpty)
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text('Show all'),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
