class Bill {
  final int? id;
  final String name;
  final String description;
  final double value;
  final String date; // DD/MM/YYYY format
  final String status; // 'pendente', 'pago', 'atrasado'
  final String category;
  final String? dueDate; // DD/MM/YYYY format (opcional)
  final String createdAt; // DateTime ISO format

  Bill({
    this.id,
    required this.name,
    required this.description,
    required this.value,
    required this.date,
    required this.status,
    required this.category,
    this.dueDate,
    required this.createdAt,
  });

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'value': value,
      'date': date,
      'status': status,
      'category': category,
      'dueDate': dueDate,
      'createdAt': createdAt,
    };
  }

  // Create from Map
  factory Bill.fromMap(Map<String, dynamic> map) {
    return Bill(
      id: map['id'] as int?,
      name: map['name'] as String,
      description: map['description'] as String? ?? '',
      value: map['value'] as double,
      date: map['date'] as String,
      status: map['status'] as String? ?? 'pendente',
      category: map['category'] as String? ?? 'geral',
      dueDate: map['dueDate'] as String?,
      createdAt: map['createdAt'] as String,
    );
  }

  // Copy with
  Bill copyWith({
    int? id,
    String? name,
    String? description,
    double? value,
    String? date,
    String? status,
    String? category,
    String? dueDate,
    String? createdAt,
  }) {
    return Bill(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      value: value ?? this.value,
      date: date ?? this.date,
      status: status ?? this.status,
      category: category ?? this.category,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}