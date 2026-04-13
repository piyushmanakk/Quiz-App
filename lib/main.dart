import 'package:flutter/material.dart';
import 'package:quiz/services/migrate_service.dart';
import 'quiz.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // This will upload your local data to MongoDB on first run
  // You can remove this line once you see data in your MongoDB Atlas cluster
  await MigrateService.uploadAllData();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'The Sanctuary Exam Prep',
      home: Quiz(), // Load the actual Quiz application
    );
  }
}