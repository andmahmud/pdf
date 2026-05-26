class ScannedDocument {
  final String id;
  final String imagePath;
  final String thumbnailPath;
  final String filter;
  final DateTime createdAt;
  final double fileSize;

  ScannedDocument({
    required this.id,
    required this.imagePath,
    required this.thumbnailPath,
    this.filter = 'Original',
    DateTime? createdAt,
    this.fileSize = 0,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'id': id,
        'imagePath': imagePath,
        'thumbnailPath': thumbnailPath,
        'filter': filter,
        'createdAt': createdAt.toIso8601String(),
        'fileSize': fileSize,
      };

  factory ScannedDocument.fromMap(Map<String, dynamic> map) => ScannedDocument(
        id: map['id'] as String,
        imagePath: map['imagePath'] as String,
        thumbnailPath: map['thumbnailPath'] as String,
        filter: map['filter'] as String? ?? 'Original',
        createdAt: DateTime.parse(map['createdAt'] as String),
        fileSize: (map['fileSize'] as num?)?.toDouble() ?? 0,
      );
}
