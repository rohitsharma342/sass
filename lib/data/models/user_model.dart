class UserModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String company;
  final String description;
  final String avatarUrl;
  final String location;
  final List<String> expertise;
  final DateTime joinedAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.company,
    required this.description,
    required this.avatarUrl,
    required this.location,
    required this.expertise,
    required this.joinedAt,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    String? company,
    String? description,
    String? avatarUrl,
    String? location,
    List<String>? expertise,
    DateTime? joinedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      company: company ?? this.company,
      description: description ?? this.description,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      location: location ?? this.location,
      expertise: expertise ?? this.expertise,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
