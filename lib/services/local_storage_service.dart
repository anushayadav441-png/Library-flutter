import 'dart:convert'; 
import 'package:shared_preferences/shared_preferences.dart'; 
import '../models/user_model.dart'; 
import '../models/book_model.dart'; 
 
class LocalStorageService { 
  static const String _usersKey = 'users'; 
  static const String _booksKey = 'books'; 
  static const String _loggedInUserKey = 'loggedInUser'; 
 
  // ─── Users ─────────────────────────────────────────────────────── 
  Future<List<UserModel>> getUsers() async { 
    final prefs = await SharedPreferences.getInstance(); 
    final raw = prefs.getString(_usersKey); 
    if (raw == null) return []; 
    final List decoded = jsonDecode(raw); 
    return decoded.map((e) => UserModel.fromJson(e)).toList(); 
  } 
 
  Future<void> saveUsers(List<UserModel> users) async { 
    final prefs = await SharedPreferences.getInstance(); 
    await prefs.setString(_usersKey, jsonEncode(users.map((u) => u.toJson()).toList())); 
  } 
 
  Future<UserModel?> getLoggedInUser() async { 
    final prefs = await SharedPreferences.getInstance(); 
    final raw = prefs.getString(_loggedInUserKey); 
    if (raw == null) return null; 
    return UserModel.fromJson(jsonDecode(raw)); 
  } 
 
  Future<void> setLoggedInUser(UserModel? user) async { 
    final prefs = await SharedPreferences.getInstance(); 
    if (user == null) { 
      await prefs.remove(_loggedInUserKey); 
    } else { 
      await prefs.setString(_loggedInUserKey, jsonEncode(user.toJson())); 
    } 
  } // ─── Books ──────────────────────────────────────────────────────── 
  Future<List<BookModel>> getBooks() async { 
    final prefs = await SharedPreferences.getInstance(); 
    final raw = prefs.getString(_booksKey); 
    if (raw == null) return []; 
    final List decoded = jsonDecode(raw); 
    return decoded.map((e) => BookModel.fromJson(e)).toList(); 
  } 
 
  Future<void> saveBooks(List<BookModel> books) async { 
    final prefs = await SharedPreferences.getInstance(); 
    await prefs.setString(_booksKey, jsonEncode(books.map((b) => b.toJson()).toList())); 
  } 
} 
