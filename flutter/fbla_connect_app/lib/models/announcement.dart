class Announcement {
  final String id;
  final String title;
  final String body;
  final String scope; // 'national', 'district', 'chapter'
  final String? chapterId;
  final String? chapterName;
  final String? districtId;
  final String? districtName;
  final String createdBy;
  final DateTime createdAt;

  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.scope,
    this.chapterId,
    this.chapterName,
    this.districtId,
    this.districtName,
    required this.createdBy,
    required this.createdAt,
  });

  String get scopeLabel {
    if (scope == 'national') return 'National';
    if (scope == 'district' && districtName != null) return districtName!;
    if (scope == 'chapter' && chapterName != null) return chapterName!;
    return scope;
  }

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String? ?? '',
      scope: json['scope'] as String? ?? 'chapter',
      chapterId: json['chapter_id'] as String?,
      chapterName: json['chapter_name'] as String?,
      districtId: json['district_id'] as String?,
      districtName: json['district_name'] as String?,
      createdBy: json['created_by'] as String? ?? '',
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
