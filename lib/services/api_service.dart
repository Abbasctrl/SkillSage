import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/program.dart';
import '../models/user.dart';
import '../models/feedback.dart' as model;

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  Future<User?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email.isNotEmpty && password.length >= 6) {
      return User(
        id: '1',
        email: email,
        name: email.split('@')[0],
      );
    }
    return null;
  }

  Future<List<Program>> getPrograms() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final String response = await rootBundle.loadString('assets/data/programs.json');
    final data = json.decode(response);
    
    List<Program> programs = [];
    for (var programJson in data['programs']) {
      programs.add(Program.fromJson(programJson));
    }
    
    return programs;
  }

  Future<Program?> getProgramById(String id) async {
    final programs = await getPrograms();
    try {
      return programs.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<Program>> getProgramsByCategory(String category) async {
    final programs = await getPrograms();
    return programs.where((p) => p.category == category).toList();
  }

  Future<bool> submitFeedback(model.Feedback feedback) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  List<String> getCategories() {
    return ['UI/UX Design', 'Development', 'Design'];
  }
}
