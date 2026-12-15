class UserProfileModel {
  final String id;
  final String email;
  final String fullName;
  final String phoneNumber;
  final String? avatarUrl;
  final bool isGuest;
  final String memberRole;
  final DateTime createdAt;

  const UserProfileModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.phoneNumber = '',
    this.avatarUrl,
    this.isGuest = false,
    this.memberRole = 'Member',
    required this.createdAt,
  });

  factory UserProfileModel.guest() {
    return UserProfileModel(
      id: 'guest_user',
      email: 'guest@pmcc4thwatch.org',
      fullName: 'Guest Watchman',
      phoneNumber: '',
      isGuest: true,
      memberRole: 'Guest Visitor',
      createdAt: DateTime.now(),
    );
  }

  UserProfileModel copyWith({
    String? id,
    String? email,
    String? fullName,
    String? phoneNumber,
    String? avatarUrl,
    bool? isGuest,
    String? memberRole,
    DateTime? createdAt,
  }) {
    return UserProfileModel(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isGuest: isGuest ?? this.isGuest,
      memberRole: memberRole ?? this.memberRole,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
