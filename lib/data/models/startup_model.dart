class StartupModel {
  final String id;
  final String name;
  final String tagline;
  final String description;
  final String logoUrl;
  final String coverUrl;
  final String industry;
  final String stage;
  final String location;
  final String foundedYear;
  final int teamSize;
  final String website;
  final List<String> tags;
  final bool isHiring;

  StartupModel({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.logoUrl,
    required this.coverUrl,
    required this.industry,
    required this.stage,
    required this.location,
    required this.foundedYear,
    required this.teamSize,
    required this.website,
    required this.tags,
    required this.isHiring,
  });
}
