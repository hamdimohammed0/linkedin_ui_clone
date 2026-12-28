class JobModel {
  final int id;
  final String title;
  final String companyName;
  final String companyLogo;
  final String location;
  final String? salary;
  final String timeAgo;
  final String? applicantsText;
  final bool isEasyApply;

  const JobModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.companyLogo,
    required this.location,
    this.salary,
    required this.timeAgo,
    this.applicantsText,
    required this.isEasyApply,
  });
}
