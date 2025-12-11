class TransactionModel {
  final int? id;
  final String description;
  final double value;
  final String type; // 'entrada' ou 'saída'
  final String category;
  final String date;
  final String? notes;

  TransactionModel({
    this.id,
    required this.description,
    required this.value,
    required this.type,
    required this.category,
    required this.date,
    this.notes,
  });

  // Converter para Map para SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'description': description,
      'value': value,
      'type': type,
      'category': category,
      'date': date,
      'notes': notes,
    };
  }

  // Converter de Map do SQLite
  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      description: map['description'],
      value: map['value'],
      type: map['type'],
      category: map['category'],
      date: map['date'],
      notes: map['notes'],
    );
  }

  // Copiar com mudanças
  TransactionModel copyWith({
    int? id,
    String? description,
    double? value,
    String? type,
    String? category,
    String? date,
    String? notes,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      description: description ?? this.description,
      value: value ?? this.value,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }
}