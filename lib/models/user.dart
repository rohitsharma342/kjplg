class User {
  final String id;
  final String name;
  final String email;
  final String? profileImage;
  final List<String> favoriteProductIds;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.favoriteProductIds = const [],
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    List<String>? favoriteProductIds,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      favoriteProductIds: favoriteProductIds ?? this.favoriteProductIds,
    );
  }
}