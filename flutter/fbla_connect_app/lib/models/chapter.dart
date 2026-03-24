class Chapter {
  final String id;
  final String name;
  final String school;
  final String districtId;
  final String? districtName;
  final int memberCount;

  const Chapter({
    required this.id,
    required this.name,
    required this.school,
    required this.districtId,
    this.districtName,
    this.memberCount = 0,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      id: json['id'] as String,
      name: json['name'] as String,
      school: json['school'] as String? ?? '',
      districtId: json['district_id'] as String,
      districtName: json['district_name'] as String?,
      memberCount: json['member_count'] as int? ?? 0,
    );
  }
}

class District {
  final String id;
  final String name;
  final List<Chapter> chapters;

  const District({
    required this.id,
    required this.name,
    this.chapters = const [],
  });

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      id: json['id'] as String,
      name: json['name'] as String,
      chapters: (json['chapters'] as List<dynamic>?)
              ?.map((e) => Chapter.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
