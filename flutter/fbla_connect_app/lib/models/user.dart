enum UserRole { member, chapterAdvisor, districtAdvisor, admin }

extension UserRoleExt on UserRole {
  int get level {
    switch (this) {
      case UserRole.member:
        return 0;
      case UserRole.chapterAdvisor:
        return 1;
      case UserRole.districtAdvisor:
        return 2;
      case UserRole.admin:
        return 3;
    }
  }

  String get displayLabel {
    switch (this) {
      case UserRole.member:
        return 'Member';
      case UserRole.chapterAdvisor:
        return 'Advisor';
      case UserRole.districtAdvisor:
        return 'District Advisor';
      case UserRole.admin:
        return 'Admin';
    }
  }

  static UserRole fromString(String s) {
    switch (s) {
      case 'chapter_advisor':
        return UserRole.chapterAdvisor;
      case 'district_advisor':
        return UserRole.districtAdvisor;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.member;
    }
  }
}

class AppUser {
  final String id;
  final String displayName;
  final String username;
  final String? email;
  final String? phone;
  final String? avatarUrl;
  final String? bio;
  final String? school;
  final String? location;
  final int grade;
  final UserRole role;
  final String? chapterId;
  final String? chapterName;
  final String? districtId;
  final String? districtName;
  final List<String> interests;
  final int eventsAttended;
  final int badgesEarned;
  final int competitionWins;
  final int membersManaged;
  final int eventsCreated;
  final int announcementsPosted;

  const AppUser({
    required this.id,
    required this.displayName,
    required this.username,
    this.email,
    this.phone,
    this.avatarUrl,
    this.bio,
    this.school,
    this.location,
    this.grade = 11,
    required this.role,
    this.chapterId,
    this.chapterName,
    this.districtId,
    this.districtName,
    this.interests = const [],
    this.eventsAttended = 0,
    this.badgesEarned = 0,
    this.competitionWins = 0,
    this.membersManaged = 0,
    this.eventsCreated = 0,
    this.announcementsPosted = 0,
  });

  bool get isAdvisor => role != UserRole.member;
  bool get isAdmin => role == UserRole.admin;
  bool get canPost => role != UserRole.member;
  bool get canComment => role != UserRole.member;
  bool get isDistrictAdvisor =>
      role == UserRole.districtAdvisor || role == UserRole.admin;

  String get initials {
    final parts = displayName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return displayName.isNotEmpty ? displayName[0].toUpperCase() : '?';
  }

  AppUser copyWith({
    String? displayName,
    String? username,
    String? email,
    String? phone,
    String? avatarUrl,
    String? bio,
    String? school,
    String? location,
    int? grade,
    UserRole? role,
    String? chapterId,
    String? chapterName,
    String? districtId,
    String? districtName,
    List<String>? interests,
  }) {
    return AppUser(
      id: id,
      displayName: displayName ?? this.displayName,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      school: school ?? this.school,
      location: location ?? this.location,
      grade: grade ?? this.grade,
      role: role ?? this.role,
      chapterId: chapterId ?? this.chapterId,
      chapterName: chapterName ?? this.chapterName,
      districtId: districtId ?? this.districtId,
      districtName: districtName ?? this.districtName,
      interests: interests ?? this.interests,
      eventsAttended: eventsAttended,
      badgesEarned: badgesEarned,
      competitionWins: competitionWins,
      membersManaged: membersManaged,
      eventsCreated: eventsCreated,
      announcementsPosted: announcementsPosted,
    );
  }

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      displayName: json['display_name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      bio: json['bio'] as String?,
      school: json['school'] as String?,
      location: json['location'] as String?,
      grade: json['grade'] as int? ?? 11,
      role: UserRoleExt.fromString(json['role'] as String? ?? 'member'),
      chapterId: json['chapter_id'] as String?,
      chapterName: json['chapter_name'] as String?,
      districtId: json['district_id'] as String?,
      districtName: json['district_name'] as String?,
      interests: (json['interests'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'display_name': displayName,
        'username': username,
        'email': email,
        'phone': phone,
        'avatar_url': avatarUrl,
        'bio': bio,
        'school': school,
        'location': location,
        'grade': grade,
        'role': role.name,
        'chapter_id': chapterId,
        'chapter_name': chapterName,
        'district_id': districtId,
        'district_name': districtName,
        'interests': interests,
      };
}
