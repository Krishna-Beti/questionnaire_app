import 'dart:convert';

class SubmissionModel {
  final int? id;
  final int? userId;
  final String questionnaireId;
  final String questionnaireTitle;

  /// Key: question index (0-based) → Value: selected option index (0-based).
  final Map<int, int> answers;
  final double latitude;
  final double longitude;

  /// ISO 8601 datetime string.
  final String submittedAt;

  SubmissionModel({
    this.id,
    this.userId,
    required this.questionnaireId,
    required this.questionnaireTitle,
    required this.answers,
    required this.latitude,
    required this.longitude,
    required this.submittedAt,
  });

  Map<String, dynamic> toMap() => {
    if (id != null) 'id': id,
    "user_id": userId,
    'questionnaire_id': questionnaireId,
    'questionnaire_title': questionnaireTitle,
    'answers_json': jsonEncode(
      answers.map((k, v) => MapEntry(k.toString(), v)),
    ),
    'latitude': latitude,
    'longitude': longitude,
    'submitted_at': submittedAt,
  };

  factory SubmissionModel.fromMap(Map<String, dynamic> map) {
    final raw =
    jsonDecode(map['answers_json'] as String) as Map<String, dynamic>;
    return SubmissionModel(
      id: map['id'] as int?,
      userId: map['user_id'],
      questionnaireId: map['questionnaire_id'] as String,
      questionnaireTitle: map['questionnaire_title'] as String,
      answers: raw.map((k, v) => MapEntry(int.parse(k), v as int)),
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      submittedAt: map['submitted_at'] as String,
    );
  }
}