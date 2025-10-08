class NoteModel {
  final String headline;
  final String description;
  final DateTime createdAt;
  final String ?mediaUrl;

  NoteModel({
    required this.headline,
    required this.description,
    required this.createdAt,
    this.mediaUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'headline': headline,
      'mediaUrl': mediaUrl,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      headline: json['headline'] as String,
      mediaUrl: json['mediaUrl'] as String?,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
