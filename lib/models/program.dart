class Program {
  final String id;
  final String title;
  final String category;
  final String description;
  final String level;
  final String duration;
  final double rating;
  final int enrolled;
  final List<String> modules;
  final List<String> skills;
  final String instructor;

  Program({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.level,
    required this.duration,
    required this.rating,
    required this.enrolled,
    required this.modules,
    required this.skills,
    required this.instructor,
  });

  factory Program.fromJson(Map<String, dynamic> json) {
    return Program(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      description: json['description'],
      level: json['level'],
      duration: json['duration'],
      rating: json['rating'].toDouble(),
      enrolled: json['enrolled'],
      modules: List<String>.from(json['modules']),
      skills: List<String>.from(json['skills']),
      instructor: json['instructor'],
    );
  }
}
