import 'package:mongo_dart/mongo_dart.dart';
import 'dart:developer' as dev;
import 'dart:convert';
import 'package:crypto/crypto.dart';

class MongoService {
  static const String uri = "mongodb+srv://Manak2002:Manak2002@cluster0.w0c5oyp.mongodb.net/quiz_db?retryWrites=true&w=majority&appName=Cluster0";
  
  static Db? _db;
  static bool _isConnected = false;

  static Future<void> connect() async {
    if (_isConnected) return;
    
    try {
      _db = Db(uri);
      await _db!.open();
      _isConnected = true;
      dev.log("Successfully connected to MongoDB");
    } catch (e) {
      dev.log("Error connecting to MongoDB: $e");
      _isConnected = false;
    }
  }

  static Future<List<Map<String, dynamic>>> getResources() async {
    if (!_isConnected) await connect();
    if (!_isConnected) return [];

    try {
      final collection = _db!.collection('resources');
      return await collection.find().toList();
    } catch (e) {
      dev.log("Error fetching resources: $e");
      return [];
    }
  }

  // --- USER AUTHENTICATION ---

  static String _hashPassword(String password) {
    var bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  static Future<bool> signupUser(Map<String, dynamic> userData) async {
    if (!_isConnected) await connect();
    try {
      final collection = _db!.collection('users');
      // Hash the password before storing
      userData['password'] = _hashPassword(userData['password'] as String);
      await collection.insert(userData);
      return true;
    } catch (e) {
      dev.log("Signup error: $e");
      return false;
    }
  }

  static Future<Map<String, dynamic>?> loginUser(String username, String password) async {
    if (!_isConnected) await connect();
    try {
      final collection = _db!.collection('users');
      final hashedPassword = _hashPassword(password);
      return await collection.findOne(where.eq('username', username).eq('password', hashedPassword));
    } catch (e) {
      dev.log("Login error: $e");
      return null;
    }
  }

  // Helper to disconnect
  static Future<void> close() async {
    await _db?.close();
    _isConnected = false;
  }
}
