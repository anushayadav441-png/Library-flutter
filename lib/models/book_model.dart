enum BookStatus { available, issued } 
 
class BookModel { 
  final String id; 
  String title; 
  String author; 
  String isbn; 
  int quantity; 
  BookStatus status; 
  DateTime addedAt; 
  String? issuedTo; 
  DateTime? issuedAt; 
 
  BookModel({ 
    required this.id, 
    required this.title, 
    required this.author, 
    required this.isbn, 
    required this.quantity, 
    this.status = BookStatus.available, 
  required this.addedAt, 
    this.issuedTo, 
    this.issuedAt, 
  }); 
 
  Map<String, dynamic> toJson() => { 
        'id': id, 
        'title': title, 
        'author': author, 
        'isbn': isbn, 
        'quantity': quantity, 
        'status': status.name, 
        'addedAt': addedAt.toIso8601String(), 
        'issuedTo': issuedTo, 
        'issuedAt': issuedAt?.toIso8601String(), 
      }; 
 
  factory BookModel.fromJson(Map<String, dynamic> json) => BookModel( 
        id: json['id'], 
        title: json['title'], 
        author: json['author'], 
        isbn: json['isbn'], 
        quantity: json['quantity'], 
        status: BookStatus.values.firstWhere((e) => e.name == json['status']), 
        addedAt: DateTime.parse(json['addedAt']), 
        issuedTo: json['issuedTo'], 
        issuedAt: 
            json['issuedAt'] != null ? DateTime.parse(json['issuedAt']) : null, 
      ); 
 
  BookModel copyWith({ 
   String? title, 
    String? author, 
    String? isbn, 
    int? quantity, 
    BookStatus? status, 
    String? issuedTo, 
    DateTime? issuedAt, 
  }) { 
    return BookModel( 
      id: id, 
      title: title ?? this.title, 
      author: author ?? this.author, 
      isbn: isbn ?? this.isbn, 
      quantity: quantity ?? this.quantity, 
      status: status ?? this.status, 
      addedAt: addedAt, 
      issuedTo: issuedTo ?? this.issuedTo, 
      issuedAt: issuedAt ?? this.issuedAt, 
    ); 
  } 
}