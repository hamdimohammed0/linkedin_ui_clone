import 'package:flutter/material.dart';
import '../../data/model/job_model.dart';

class JobCard extends StatelessWidget {
  final JobModel job;
  final VoidCallback onDismiss;
  final VoidCallback onTap;

  const JobCard({
    super.key,
    required this.job,
    required this.onDismiss,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  job.companyLogo,
                  width: 48,
                  height: 48,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.business, size: 48);
                  },
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(job.companyName),
                      const SizedBox(height: 4),
                      Text(
                        job.location,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                      if (job.salary != null) ...[
                        const SizedBox(height: 4),
                        Text(job.salary!, style: const TextStyle(fontSize: 13)),
                      ],
                      if (job.applicantsText != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          job.applicantsText!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onDismiss,
                  icon: const Icon(Icons.close),
                  tooltip: 'Dismiss job',
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (job.isEasyApply)
              const Row(
                children: [
                  Icon(Icons.check_circle, size: 16),
                  SizedBox(width: 5),
                  Text('Easy Apply', style: TextStyle(fontSize: 12)),
                ],
              ),
            const SizedBox(height: 8),
            Text(
              job.timeAgo,
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
