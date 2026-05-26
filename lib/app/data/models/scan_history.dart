import 'scanned_document.dart';
import 'pdf_file.dart';

class ScanHistory {
  final String id;
  final String title;
  final DateTime createdAt;
  final int pageCount;
  final String? thumbnailPath;
  final ScanHistoryType type;

  ScanHistory({
    required this.id,
    required this.title,
    DateTime? createdAt,
    this.pageCount = 1,
    this.thumbnailPath,
    this.type = ScanHistoryType.scan,
  }) : createdAt = createdAt ?? DateTime.now();

  String get formattedDate {
    final now = DateTime.now();
    final diff = now.difference(createdAt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[createdAt.month - 1]} ${createdAt.day}, ${createdAt.year}';
  }

  factory ScanHistory.fromScannedDocument(ScannedDocument doc) => ScanHistory(
        id: doc.id,
        title: 'Scan ${doc.createdAt.toIso8601String()}',
        createdAt: doc.createdAt,
        pageCount: 1,
        thumbnailPath: doc.thumbnailPath,
        type: ScanHistoryType.scan,
      );

  factory ScanHistory.fromPdfFile(PdfFile pdf) => ScanHistory(
        id: pdf.id,
        title: pdf.name,
        createdAt: pdf.createdAt,
        pageCount: pdf.pageCount,
        thumbnailPath: null,
        type: ScanHistoryType.pdf,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'createdAt': createdAt.toIso8601String(),
        'pageCount': pageCount,
        'thumbnailPath': thumbnailPath,
        'type': type.name,
      };

  factory ScanHistory.fromMap(Map<String, dynamic> map) => ScanHistory(
        id: map['id'] as String,
        title: map['title'] as String,
        createdAt: DateTime.parse(map['createdAt'] as String),
        pageCount: map['pageCount'] as int? ?? 1,
        thumbnailPath: map['thumbnailPath'] as String?,
        type: ScanHistoryType.values.firstWhere(
          (e) => e.name == map['type'],
          orElse: () => ScanHistoryType.scan,
        ),
      );
}

enum ScanHistoryType { scan, pdf }
