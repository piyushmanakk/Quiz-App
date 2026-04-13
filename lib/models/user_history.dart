class QuizAttempt {
  final String date;
  final String subject;
  final String difficulty;
  final int score;
  final int totalQuestions;
  /// 'practice' or 'mock'
  final String mode;

  QuizAttempt({
    required this.date,
    required this.subject,
    required this.difficulty,
    required this.score,
    required this.totalQuestions,
    this.mode = 'practice',
  });

  Map<String, dynamic> toJson() => {
    'date': date,
    'subject': subject,
    'difficulty': difficulty,
    'score': score,
    'totalQuestions': totalQuestions,
    'mode': mode,
  };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
    date: json['date'] as String,
    subject: json['subject'] as String,
    difficulty: json['difficulty'] as String,
    score: json['score'] as int,
    totalQuestions: json['totalQuestions'] as int,
    mode: (json['mode'] as String?) ?? 'practice',
  );
}

/// Stores a mid-quiz quit so the user can review/acknowledge it in Bookmarks.
class AbandonedAttempt {
  final String date;
  final String subject;   // e.g. 'Quant' or exam name like 'SSC CGL Pre'
  final String difficulty;
  final int answeredQuestions;
  final int totalQuestions;
  final String mode; // 'practice' | 'mock'

  AbandonedAttempt({
    required this.date,
    required this.subject,
    required this.difficulty,
    required this.answeredQuestions,
    required this.totalQuestions,
    this.mode = 'practice',
  });

  Map<String, dynamic> toJson() => {
    'date': date,
    'subject': subject,
    'difficulty': difficulty,
    'answeredQuestions': answeredQuestions,
    'totalQuestions': totalQuestions,
    'mode': mode,
  };

  factory AbandonedAttempt.fromJson(Map<String, dynamic> json) => AbandonedAttempt(
    date: json['date'] as String,
    subject: json['subject'] as String,
    difficulty: json['difficulty'] as String,
    answeredQuestions: json['answeredQuestions'] as int,
    totalQuestions: json['totalQuestions'] as int,
    mode: (json['mode'] as String?) ?? 'practice',
  );
}

