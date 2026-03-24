class HubItem {
  final String id;
  final String title;
  final String body;
  final String category;
  final String authorId;
  final String authorName;
  final String? filePath;
  final String visibility; // 'public', 'members'
  final String scope;
  final String? chapterId;
  final String? districtId;
  final DateTime createdAt;

  const HubItem({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.authorId,
    required this.authorName,
    this.filePath,
    this.visibility = 'members',
    this.scope = 'chapter',
    this.chapterId,
    this.districtId,
    required this.createdAt,
  });

  factory HubItem.fromJson(Map<String, dynamic> json) {
    return HubItem(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String? ?? '',
      category: json['category'] as String? ?? 'Other',
      authorId: json['author_id'] as String? ?? '',
      authorName: json['author_name'] as String? ?? '',
      filePath: json['file_path'] as String?,
      visibility: json['visibility'] as String? ?? 'members',
      scope: json['scope'] as String? ?? 'chapter',
      chapterId: json['chapter_id'] as String?,
      districtId: json['district_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
