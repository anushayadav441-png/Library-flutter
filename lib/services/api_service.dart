import 'dart:convert'; 
import 'package:crypto/crypto.dart'; 
import 'package:uuid/uuid.dart'; 
import '../models/user_model.dart'; 
import '../models/book_model.dart'; 
import 'local_storage_service.dart'; 
 
class ApiService { 
  final LocalStorageService _storage = LocalStorageService(); 
  final _uuid = const Uuid(); 
 
  String _hashPassword(String password) { 
    final bytes = utf8.encode(password); 
    return sha256.convert(bytes).toString(); 
  } 
 
  // ─── Auth ─────────────────────────────────────────────────────────
   Future<Map<String, dynamic>> register({ 
    required String name, 
    required String email, 
    required String password, 
  }) async { 
    final users = await _storage.getUsers(); 
    if (users.any((u) => u.email.toLowerCase() == email.toLowerCase())) { 
      return {'success': false, 'message': 'Email already registered.'}; 
    } 
    final user = UserModel( 
      id: _uuid.v4(), 
      name: name, 
      email: email, 
      passwordHash: _hashPassword(password), 
      createdAt: DateTime.now(), 
    ); 
    users.add(user); 
    await _storage.saveUsers(users); 
    await _storage.setLoggedInUser(user); 
    return {'success': true, 'user': user}; 
  } 
 
  Future<Map<String, dynamic>> login({ 
    required String email, 
    required String password, 
  }) async { 
    final users = await _storage.getUsers(); 
    final hash = _hashPassword(password); 
    try { 
      final user = users.firstWhere( 
        (u) => u.email.toLowerCase() == email.toLowerCase() && u.passwordHash == hash, 
      ); 
      await _storage.setLoggedInUser(user); 
      return {'success': true, 'user': user}; 
    } catch (_) { 
      return {'success': false, 'message': 'Invalid email or password.'}; 
    } 
  } 
 
  Future<void> logout() async { 
    await _storage.setLoggedInUser(null); 
  } 
 
  Future<UserModel?> getLoggedInUser() => _storage.getLoggedInUser(); 
 
  // ─── Books ──────────────────────────────────────────────────────── 
  Future<List<BookModel>> getBooks() => _storage.getBooks(); 
 
  Future<BookModel> addBook({ 
    required String title, 
    required String author, 
    required String isbn, 
  required int quantity, 
  }) async { 
    final books = await _storage.getBooks(); 
    final book = BookModel( 
      id: _uuid.v4(), 
      title: title, 
      author: author, 
      isbn: isbn, 
      quantity: quantity, 
      addedAt: DateTime.now(), 
    ); 
    books.add(book); 
    await _storage.saveBooks(books); 
    return book; 
  } 
 
  Future<BookModel> updateBook(BookModel updated) async { 
    final books = await _storage.getBooks(); 
    final idx = books.indexWhere((b) => b.id == updated.id); 
    if (idx != -1) books[idx] = updated; 
    await _storage.saveBooks(books); 
    return updated; 
  } 
 
  Future<void> deleteBook(String id) async { 
    final books = await _storage.getBooks(); 
    books.removeWhere((b) => b.id == id); 
    await _storage.saveBooks(books); 
  } 
 
  Future<BookModel> issueBook(String bookId, String issuedTo) async { 
    final books = await _storage.getBooks(); 
    final idx = books.indexWhere((b) => b.id == bookId); 
    final book = books[idx]; 
    books[idx] = book.copyWith( 
      status: BookStatus.issued, 
      issuedTo: issuedTo, 
      issuedAt: DateTime.now(), 
    ); 
    await _storage.saveBooks(books); 
    return books[idx]; 
  } 
 
  Future<BookModel> returnBook(String bookId) async { 
    final books = await _storage.getBooks(); 
    final idx = books.indexWhere((b) => b.id == bookId); 
    final book = books[idx]; 
    books[idx] = BookModel( 
      id: book.id, 
      title: book.title, 
      author: book.author, 
      isbn: book.isbn, 
    quantity: book.quantity, 
      status: BookStatus.available, 
      addedAt: book.addedAt, 
    ); 
    await _storage.saveBooks(books); 
    return books[idx]; 
  } 
} 
