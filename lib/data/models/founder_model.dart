class FounderModel {
  final String id;
  final String name;
  final String role;
  final String company;
  final String bio;
  final String avatarUrl;
  final String location;
  final List<String> expertise;
  final String linkedIn;
  final String twitter;
  final int connections;
  final bool isVerified;

  FounderModel({
    required this.id,
    required this.name,
    required this.role,
    required this.company,
    required this.bio,
    required this.avatarUrl,
    required this.location,
    required this.expertise,
    required this.linkedIn,
    required this.twitter,
    required this.connections,
    required this.isVerified,
  });
}
