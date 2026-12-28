import 'package:flutter/material.dart';
import '../../data/model/job_model.dart';
import 'job_card.dart';

class JobList extends StatelessWidget {
  final List<JobModel> jobs;
  final ValueChanged<int> onDismiss;

  const JobList({super.key, required this.jobs, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...jobs.map(
          (job) => Column(
            children: [
              JobCard(
                job: job,
                onDismiss: () => onDismiss(job.id),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Selected: ${job.title}')),
                  );
                },
              ),
              const Divider(height: 1),
            ],
          ),
        ),
      ],
    );
  }
}
