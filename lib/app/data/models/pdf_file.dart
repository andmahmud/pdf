class PdfFile {
  final String id;
  final String name;
  final String path;
  final int pageCount;
  final double fileSize;
  final DateTime createdAt;
  final List<String> sourceImageIds;

  PdfFile({
    required this.id,
    required this.name,
    required this.path,
    this.pageCount = 1,
    this.fileSize = 0,
    DateTime? createdAt,
    this.sourceImageIds = const [],
  }) : createdAt = createdAt ?? DateTime.now();

  String get formattedSize {
    if (fileSize < 1024) return '${fileSize.toStringAsFixed(0)} B';
    if (fileSize < 1024 * 1024) return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  String get formattedDate {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[createdAt.month - 1]} ${createdAt.day}, ${createdAt.year}';
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'path': path,
        'pageCount': pageCount,
        'fileSize': fileSize,
        'createdAt': createdAt.toIso8601String(),
        'sourceImageIds': sourceImageIds.join(','),
      };

  factory PdfFile.fromMap(Map<String, dynamic> map) => PdfFile(
        id: map['id'] as String,
        name: map['name'] as String,
        path: map['path'] as String,
        pageCount: map['pageCount'] as int? ?? 1,
        fileSize: (map['fileSize'] as num?)?.toDouble() ?? 0,
        createdAt: DateTime.parse(map['createdAt'] as String),
        sourceImageIds: (map['sourceImageIds'] as String?)?.isNotEmpty == true
            ? (map['sourceImageIds'] as String).split(',')
            : [],
      );
}
