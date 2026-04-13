import 'package:quiz/data/resources_data.dart';
import 'package:quiz/data/questions.dart';
import 'package:quiz/services/mongodb_service.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'dart:developer' as dev;

class MigrateService {
  /// Uploads all hardcoded ResourceData and subjectQuestions to MongoDB.
  /// Run this once after setting your password in MongoService.
  static Future<void> uploadAllData() async {
    await MongoService.connect();
    final db = Db(MongoService.uri); // Assuming uri is accessible or made public
    await db.open();

    try {
      // 1. Migrate Resources
      final resCol = db.collection('resources');
      await resCol.drop(); // Clear existing
      await resCol.insertMany(ResourceData.vastResources);
      dev.log("Migrated Resources successfully");

      // 2. Migrate Questions (Optional, if you want dynamic questions)
      final qCol = db.collection('questions');
      await qCol.drop();
      List<Map<String, dynamic>> allQs = [];
      subjectQuestions.forEach((subject, questions) {
        for (var q in questions) {
          allQs.add({
            'subject': subject,
            'text': q.text,
            'answers': q.answers,
            'difficulty': q.difficulty,
          });
        }
      });
      await qCol.insertMany(allQs);
      dev.log("Migrated Questions successfully");

    } catch (e) {
      dev.log("Migration error: $e");
    } finally {
      await db.close();
    }
  }
}
