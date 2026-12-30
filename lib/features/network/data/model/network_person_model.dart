class NetworkPersonModel {
  final int id;
  final String name;
  final String image;
  final String jobTitle;
  final String company;
  final int mutualConnections;

  const NetworkPersonModel({
    required this.id,
    required this.name,
    required this.image,
    required this.jobTitle,
    required this.company,
    required this.mutualConnections,
  });
}
