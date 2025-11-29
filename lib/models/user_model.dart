class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final String profilePictureUrl;
  final String bio;
  final DateTime createdAt;
  final List<String> collaborators;

  UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.profilePictureUrl,
    required this.bio,
    required this.createdAt,
    this.collaborators = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      displayName: json['displayName'] ?? '',
      profilePictureUrl: json['profilePictureUrl'] ?? '',
      bio: json['bio'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      collaborators: List<String>.from(json['collaborators'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'profilePictureUrl': profilePictureUrl,
      'bio': bio,
      'createdAt': createdAt.toIso8601String(),
      'collaborators': collaborators,
    };
  }
}
