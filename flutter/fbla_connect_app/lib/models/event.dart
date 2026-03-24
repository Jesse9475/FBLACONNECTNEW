class FBLAEvent {
  final String id;
  final String title;
  final String description;
  final String location;
  final DateTime startDate;
  final DateTime endDate;
  final String scope; // 'chapter', 'district', 'national'
  final String? chapterId;
  final String? districtId;
  final bool isRegistered;
  final String? rubricUrl;
  final String createdBy;
  final bool isFeatured;

  const FBLAEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.startDate,
    required this.endDate,
    this.scope = 'chapter',
    this.chapterId,
    this.districtId,
    this.isRegistered = false,
    this.rubricUrl,
    required this.createdBy,
    this.isFeatured = false,
  });

  int get daysAway {
    final now = DateTime.now();
    return startDate.difference(now).inDays;
  }

  String get dateRangeLabel {
    final start = '${_monthAbbr(startDate.month)} ${startDate.day}';
    final end = '${_monthAbbr(endDate.month)} ${endDate.day}, ${endDate.year}';
    return '$start – $end';
  }

  static String _monthAbbr(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  FBLAEvent copyWith({bool? isRegistered}) {
    return FBLAEvent(
      id: id,
      title: title,
      description: description,
      location: location,
      startDate: startDate,
      endDate: endDate,
      scope: scope,
      chapterId: chapterId,
      districtId: districtId,
      isRegistered: isRegistered ?? this.isRegistered,
      rubricUrl: rubricUrl,
      createdBy: createdBy,
      isFeatured: isFeatured,
    );
  }

  factory FBLAEvent.fromJson(Map<String, dynamic> json) {
    return FBLAEvent(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      location: json['location'] as String? ?? '',
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      scope: json['scope'] as String? ?? 'chapter',
      chapterId: json['chapter_id'] as String?,
      districtId: json['district_id'] as String?,
      isRegistered: json['is_registered'] as bool? ?? false,
      rubricUrl: json['rubric_url'] as String?,
      createdBy: json['created_by'] as String? ?? '',
      isFeatured: json['is_featured'] as bool? ?? false,
    );
  }
}
