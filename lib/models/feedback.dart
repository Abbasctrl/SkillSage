class Feedback {
  final String name;
  final String email;
  final String subject;
  final String message;
  final int rating;
  final DateTime timestamp;

  Feedback({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
    required this.rating,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'subject': subject,
      'message': message,
      'rating': rating,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory Feedback.fromJson(Map<String, dynamic> json) {
    return Feedback(
      name: json['name'],
      email: json['email'],
      subject: json['subject'],
      message: json['message'],
      rating: json['rating'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
