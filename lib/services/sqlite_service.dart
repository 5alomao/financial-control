import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/bill.dart';
import '../models/transaction_model.dart';

class SqliteService {
  static final SqliteService _instance = SqliteService._internal();
  static Database? _database;

  factory SqliteService() {
    return _instance;
  }

  SqliteService._internal();

  // ✅ Getter thread-safe para o banco de dados
  Future<Database> get database async {
    if (_database != null && _database!.isOpen) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  // ✅ Inicializar banco de dados
  Future<Database> _initDatabase() async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, 'financial_control.db');

      print('📦 Iniciando banco de dados...');
      print('📍 Path: $path');

      final db = await openDatabase(
        path,
        version: 1,
        onCreate: _onCreate,
        onConfigure: _onConfigure,
      );

      print('✓ Banco de dados inicializado com sucesso');
      return db;
    } catch (e) {
      print('❌ ERRO CRÍTICO ao inicializar database: $e');
      rethrow;
    }
  }

  // ✅ Configuração do banco
  Future<void> _onConfigure(Database db) async {
    try {
      await db.execute('PRAGMA foreign_keys = ON');
      print('✓ PRAGMA foreign_keys ativado');
    } catch (e) {
      print('❌ Erro ao configurar PRAGMA: $e');
    }
  }

  // ✅ Criar tabelas na primeira execução
  Future<void> _onCreate(Database db, int version) async {
    try {
      print('📝 Criando tabelas...');

      // Tabela de Contas (Bills)
      await db.execute('''
        CREATE TABLE bills (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          description TEXT,
          value REAL NOT NULL,
          date TEXT NOT NULL,
          status TEXT DEFAULT 'pendente',
          category TEXT DEFAULT 'geral',
          dueDate TEXT,
          createdAt TEXT DEFAULT CURRENT_TIMESTAMP
        )
      ''');
      print('✓ Tabela bills criada');

      // Tabela de Transações
      await db.execute('''
        CREATE TABLE transactions (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          description TEXT NOT NULL,
          value REAL NOT NULL,
          type TEXT NOT NULL,
          category TEXT NOT NULL,
          date TEXT NOT NULL,
          notes TEXT,
          createdAt TEXT DEFAULT CURRENT_TIMESTAMP
        )
      ''');
      print('✓ Tabela transactions criada');

      // Índices para melhor performance
      await db.execute('CREATE INDEX idx_bills_date ON bills(date)');
      await db.execute('CREATE INDEX idx_bills_status ON bills(status)');
      await db.execute('CREATE INDEX idx_transactions_date ON transactions(date)');
      await db.execute('CREATE INDEX idx_transactions_type ON transactions(type)');
      
      print('✓ Índices criados com sucesso');
    } catch (e) {
      print('❌ Erro ao criar tabelas: $e');
      rethrow;
    }
  }

  // ============= BILLS =============

  Future<int> insertBill(Bill bill) async {
    try {
      final db = await database;
      final id = await db.insert(
        'bills',
        bill.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      print('✓ Bill inserido: ID $id');
      return id;
    } catch (e) {
      print('❌ Erro ao inserir bill: $e');
      rethrow;
    }
  }

  Future<List<Bill>> getAllBills() async {
    try {
      final db = await database;
      final maps = await db.query('bills', orderBy: 'date DESC');
      print('✓ ${maps.length} bills carregados');
      return List.generate(maps.length, (i) => Bill.fromMap(maps[i]));
    } catch (e) {
      print('❌ Erro ao obter bills: $e');
      return [];
    }
  }

  Future<Bill?> getBillById(int id) async {
    try {
      final db = await database;
      final maps = await db.query(
        'bills',
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (maps.isNotEmpty) {
        return Bill.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('❌ Erro ao obter bill por ID: $e');
      return null;
    }
  }

  Future<int> updateBill(Bill bill) async {
    try {
      final db = await database;
      final result = await db.update(
        'bills',
        bill.toMap(),
        where: 'id = ?',
        whereArgs: [bill.id],
      );
      print('✓ Bill atualizado: ID ${bill.id}');
      return result;
    } catch (e) {
      print('❌ Erro ao atualizar bill: $e');
      rethrow;
    }
  }

  Future<int> deleteBill(int id) async {
    try {
      final db = await database;
      final result = await db.delete(
        'bills',
        where: 'id = ?',
        whereArgs: [id],
      );
      print('✓ Bill deletado: ID $id');
      return result;
    } catch (e) {
      print('❌ Erro ao deletar bill: $e');
      rethrow;
    }
  }

  Future<List<Bill>> getBillsByStatus(String status) async {
    try {
      final db = await database;
      final maps = await db.query(
        'bills',
        where: 'status = ?',
        whereArgs: [status],
        orderBy: 'date DESC',
      );
      return List.generate(maps.length, (i) => Bill.fromMap(maps[i]));
    } catch (e) {
      print('❌ Erro ao obter bills por status: $e');
      return [];
    }
  }

  Future<List<Bill>> getBillsByDateRange(String startDate, String endDate) async {
    try {
      final db = await database;
      final maps = await db.query(
        'bills',
        where: 'date BETWEEN ? AND ?',
        whereArgs: [startDate, endDate],
        orderBy: 'date DESC',
      );
      return List.generate(maps.length, (i) => Bill.fromMap(maps[i]));
    } catch (e) {
      print('❌ Erro ao obter bills por range de datas: $e');
      return [];
    }
  }

  Future<double> getTotalBillsValue() async {
    try {
      final db = await database;
      final result = await db.rawQuery(
        'SELECT SUM(value) as total FROM bills WHERE status = "pendente"'
      );
      final total = result.isNotEmpty ? (result.first['total'] as double?) ?? 0.0 : 0.0;
      print('✓ Total bills: R\$ ${total.toStringAsFixed(2)}');
      return total;
    } catch (e) {
      print('❌ Erro ao obter total de bills: $e');
      return 0.0;
    }
  }

  // ============= TRANSACTIONS =============

  Future<int> insertTransaction(TransactionModel transaction) async {
    try {
      final db = await database;
      final id = await db.insert(
        'transactions',
        transaction.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      print('✓ Transaction inserida: ID $id');
      return id;
    } catch (e) {
      print('❌ Erro ao inserir transaction: $e');
      rethrow;
    }
  }

  Future<List<TransactionModel>> getAllTransactions() async {
    try {
      final db = await database;
      final maps = await db.query('transactions', orderBy: 'date DESC');
      print('✓ ${maps.length} transactions carregadas');
      return List.generate(maps.length, (i) => TransactionModel.fromMap(maps[i]));
    } catch (e) {
      print('❌ Erro ao obter transactions: $e');
      return [];
    }
  }

  Future<TransactionModel?> getTransactionById(int id) async {
    try {
      final db = await database;
      final maps = await db.query(
        'transactions',
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (maps.isNotEmpty) {
        return TransactionModel.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('❌ Erro ao obter transaction por ID: $e');
      return null;
    }
  }

  Future<int> updateTransaction(TransactionModel transaction) async {
    try {
      final db = await database;
      final result = await db.update(
        'transactions',
        transaction.toMap(),
        where: 'id = ?',
        whereArgs: [transaction.id],
      );
      print('✓ Transaction atualizada: ID ${transaction.id}');
      return result;
    } catch (e) {
      print('❌ Erro ao atualizar transaction: $e');
      rethrow;
    }
  }

  Future<int> deleteTransaction(int id) async {
    try {
      final db = await database;
      final result = await db.delete(
        'transactions',
        where: 'id = ?',
        whereArgs: [id],
      );
      print('✓ Transaction deletada: ID $id');
      return result;
    } catch (e) {
      print('❌ Erro ao deletar transaction: $e');
      rethrow;
    }
  }

  Future<List<TransactionModel>> getTransactionsByType(String type) async {
    try {
      final db = await database;
      final maps = await db.query(
        'transactions',
        where: 'type = ?',
        whereArgs: [type],
        orderBy: 'date DESC',
      );
      return List.generate(maps.length, (i) => TransactionModel.fromMap(maps[i]));
    } catch (e) {
      print('❌ Erro ao obter transactions por tipo: $e');
      return [];
    }
  }

  Future<List<TransactionModel>> getTransactionsByDateRange(
    String startDate,
    String endDate,
  ) async {
    try {
      final db = await database;
      final maps = await db.query(
        'transactions',
        where: 'date BETWEEN ? AND ?',
        whereArgs: [startDate, endDate],
        orderBy: 'date DESC',
      );
      return List.generate(maps.length, (i) => TransactionModel.fromMap(maps[i]));
    } catch (e) {
      print('❌ Erro ao obter transactions por range de datas: $e');
      return [];
    }
  }

  Future<double> getTotalTransactionsByType(String type) async {
    try {
      final db = await database;
      final result = await db.rawQuery(
        'SELECT SUM(value) as total FROM transactions WHERE type = ?',
        [type],
      );
      final total = result.isNotEmpty ? (result.first['total'] as double?) ?? 0.0 : 0.0;
      print('✓ Total $type: R\$ ${total.toStringAsFixed(2)}');
      return total;
    } catch (e) {
      print('❌ Erro ao obter total de transactions: $e');
      return 0.0;
    }
  }

  Future<double> getBalance() async {
    try {
      final entradas = await getTotalTransactionsByType('entrada');
      final saidas = await getTotalTransactionsByType('saída');
      final balance = entradas - saidas;
      print('✓ Balance: R\$ ${balance.toStringAsFixed(2)}');
      return balance;
    } catch (e) {
      print('❌ Erro ao obter balance: $e');
      return 0.0;
    }
  }

  // ============= LIMPEZA =============

  Future<void> clearAllData() async {
    try {
      final db = await database;
      await db.delete('bills');
      await db.delete('transactions');
      print('✓ Todos os dados foram deletados');
    } catch (e) {
      print('❌ Erro ao limpar dados: $e');
      rethrow;
    }
  }

  Future<void> closeDatabase() async {
    try {
      if (_database != null && _database!.isOpen) {
        await _database!.close();
        _database = null;
        print('✓ Banco de dados fechado');
      }
    } catch (e) {
      print('❌ Erro ao fechar database: $e');
      rethrow;
    }
  }
}