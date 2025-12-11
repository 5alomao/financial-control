# 📚 Wiki - Financial Control

Documentação completa e detalhada do projeto Financial Control.

---

## 📋 Índice

1. [Guia de Instalação](#1-guia-de-instalação)
2. [Arquitetura do Projeto](#2-arquitetura-do-projeto)
3. [Guia de Desenvolvimento](#3-guia-de-desenvolvimento)
4. [Banco de Dados](#4-banco-de-dados)
5. [API de Serviços](#5-api-de-serviços)
6. [Componentes UI](#6-componentes-ui)
7. [Troubleshooting](#7-troubleshooting)
8. [FAQ](#8-faq)

---

## 1. Guia de Instalação

### 1.1 Pré-requisitos

Antes de começar, certifique-se de ter instalado:

- **Flutter 3.0+** - [Download](https://flutter.dev/docs/get-started/install)
- **Dart 3.0+** - Incluído no Flutter
- **Git** - [Download](https://git-scm.com/)
- **Android Studio** OU **Xcode** - Para emuladores
- **VS Code** (opcional) - [Download](https://code.visualstudio.com/)

### 1.2 Verificar instalação

Abra o terminal/prompt e execute:

```bash
flutter --version
dart --version
git --version
```

Você deve ver versões 3.0+ para Flutter e Dart.

### 1.3 Clonar o repositório

```bash
git clone https://github.com/seu-usuario/financial_control.git
cd financial_control
```

### 1.4 Instalar dependências

```bash
# Limpar cache
flutter clean

# Obter dependências
flutter pub get

# Reparar cache se necessário
flutter pub cache repair
```

### 1.5 Atualizar Dart/Flutter (Se necessário)

```bash
flutter upgrade
flutter pub upgrade
```

### 1.6 Executar o projeto

#### Em um emulador Android:

```bash
# Abrir emulador Android Studio antes
flutter run
```

#### Em um dispositivo físico:

```bash
# Conectar USB, ativar debug USB
flutter devices  # Ver dispositivos disponíveis
flutter run -d <device-id>
```

#### Em navegador (Web):

```bash
flutter run -d chrome
```

### 1.7 Build para produção

#### APK Android (Release):

```bash
flutter build apk --release
```

Arquivo gerado: `build/app/outputs/flutter-apk/app-release.apk`

#### Android App Bundle:

```bash
flutter build appbundle --release
```

#### iOS:

```bash
flutter build ipa --release
```

### 1.8 Troubleshooting de instalação

**Erro: "Flutter command not found"**
```bash
# Adicionar Flutter ao PATH
# Linux/Mac: Editar ~/.bashrc ou ~/.zshrc
export PATH="$PATH:/caminho/para/flutter/bin"

# Windows: Adicionar C:\flutter\bin ao PATH do sistema
```

**Erro: "Gradle build failed"**
```bash
flutter clean
flutter pub get
flutter run
```

**Erro: "Android SDK not found"**
```bash
flutter doctor -v
# Seguir as instruções do doctor
```

---

## 2. Arquitetura do Projeto

### 2.1 Padrão MVC (Model-View-Controller)

```
Financial Control
├── Models (M)       → Define estrutura de dados
├── Services (C)     → Lógica de negócio
├── Screens (V)      → Interface do usuário
└── Widgets          → Componentes reutilizáveis
```

### 2.2 Estrutura detalhada

```
lib/
│
├── main.dart
│   └── Ponto de entrada da aplicação
│       - Configuração do tema
│       - Inicialização de serviços
│       - Definição de rotas
│
├── models/
│   ├── bill.dart
│   │   └── class Bill
│   │       - id: int?
│   │       - name: String
│   │       - description: String
│   │       - value: double
│   │       - date: String (DD/MM/YYYY)
│   │       - status: String (pendente/pago/atrasado)
│   │       - category: String
│   │       - dueDate: String?
│   │       - createdAt: String (ISO 8601)
│   │       + toMap()
│   │       + fromMap()
│   │
│   └── transaction_model.dart
│       └── class TransactionModel
│           - id: int?
│           - description: String
│           - value: double
│           - type: String (entrada/saída)
│           - category: String
│           - date: String (DD/MM/YYYY)
│           - notes: String?
│           - createdAt: String (ISO 8601)
│           + toMap()
│           + fromMap()
│
├── services/
│   ├── sqlite_service.dart
│   │   └── class SqliteService (Singleton)
│   │       + database
│   │       + insertBill()
│   │       + updateBill()
│   │       + deleteBill()
│   │       + getBillById()
│   │       + getAllBills()
│   │       + insertTransaction()
│   │       + updateTransaction()
│   │       + deleteTransaction()
│   │       + getTransactionById()
│   │       + getAllTransactions()
│   │       + getTotalBillsValue()
│   │       + getTotalTransactionsByType()
│   │       + getBalance()
│   │
│   ├── auth_service.dart
│   │   └── class AuthService
│   │       + login()
│   │       + logout()
│   │       + signup()
│   │       + getCurrentUser()
│   │
│   └── utils.dart
│       └── Funções utilitárias
│           + formatCurrency()
│           + formatDate()
│           + validateEmail()
│
├── screens/
│   ├── login_screen.dart
│   │   └── Autenticação do usuário
│   │
│   ├── home_screen.dart
│   │   └── Dashboard principal
│   │
│   ├── bills/
│   │   ├── list_bills_screen.dart
│   │   │   └── Lista de contas
│   │   ├── add_bill_screen.dart
│   │   │   └── Criar/editar conta
│   │   └── detail_bill_screen.dart
│   │       └── Detalhes da conta
│   │
│   ├── transaction/
│   │   ├── list_transactions_screen.dart
│   │   │   └── Lista de transações
│   │   ├── add_transaction_screen.dart
│   │   │   └── Criar/editar transação
│   │   └── transaction_details_screen.dart
│   │       └── Detalhes da transação
│   │
│   └── reports/
│       └── reports_screen.dart
│           └── Gráficos e relatórios
│
├── widgets/
│   ├── custom_text_field.dart
│   │   └── Widget CustomTextField
│   │       - Validação customizada
│   │       - Styling consistente
│   │
│   ├── custom_button.dart
│   │   └── Widget CustomButton
│   │
│   ├── custom_dropdown.dart
│   │   └── Widget CustomDropdown
│   │
│   └── custom_date_picker.dart
│       └── Widget CustomDatePicker
│
└── theme/
    └── app_theme.dart
        └── class AppTheme
            - primaryColor
            - secondaryColor
            - textTheme
            - buttonTheme
            - inputDecoration
```

### 2.3 Fluxo de dados

```
User Interaction (UI)
        ↓
    Screen
        ↓
   Service (Logic)
        ↓
  SQLiteService
        ↓
    SQLite Database
        ↓
  Model (Return)
        ↓
    Screen (Update)
        ↓
   Rebuild Widget
```

### 2.4 Padrões de design utilizados

#### Singleton Pattern (Serviços)

```dart
class SqliteService {
  static final SqliteService _instance = SqliteService._internal();
  
  factory SqliteService() {
    return _instance;  // Retorna sempre a mesma instância
  }
  
  SqliteService._internal();
}
```

#### Repository Pattern (Abstração)

```dart
// Service atua como repositório
abstract class IRepository {
  Future<int> insert(Model data);
  Future<void> update(Model data);
  Future<void> delete(int id);
  Future<Model?> getById(int id);
  Future<List<Model>> getAll();
}
```

---

## 3. Guia de Desenvolvimento

### 3.1 Adicionando uma nova funcionalidade

#### Passo 1: Criar o Model

```dart
// lib/models/nova_feature.dart
class NovaFeature {
  final int? id;
  final String nome;
  final String descricao;
  final DateTime createdAt;

  NovaFeature({
    this.id,
    required this.nome,
    required this.descricao,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory NovaFeature.fromMap(Map<String, dynamic> map) {
    return NovaFeature(
      id: map['id'],
      nome: map['nome'],
      descricao: map['descricao'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
```

#### Passo 2: Estender o Service

```dart
// lib/services/sqlite_service.dart
class SqliteService {
  // ... código existente ...

  // Adicionar métodos para NovaFeature
  Future<int> insertNovaFeature(NovaFeature feature) async {
    try {
      final db = await database;
      final id = await db.insert('nova_features', feature.toMap());
      print('✓ Feature inserida: ID $id');
      return id;
    } catch (e) {
      print('❌ Erro ao inserir: $e');
      rethrow;
    }
  }

  Future<List<NovaFeature>> getAllNovaFeatures() async {
    try {
      final db = await database;
      final maps = await db.query('nova_features');
      return List.generate(maps.length, (i) => NovaFeature.fromMap(maps[i]));
    } catch (e) {
      print('❌ Erro ao obter: $e');
      return [];
    }
  }
}
```

#### Passo 3: Criar a Screen

```dart
// lib/screens/nova_feature/list_nova_feature_screen.dart
class ListNovaFeatureScreen extends StatefulWidget {
  const ListNovaFeatureScreen({super.key});

  @override
  State<ListNovaFeatureScreen> createState() => _ListNovaFeatureScreenState();
}

class _ListNovaFeatureScreenState extends State<ListNovaFeatureScreen> {
  final SqliteService _service = SqliteService();
  late Future<List<NovaFeature>> _features;

  @override
  void initState() {
    super.initState();
    _loadFeatures();
  }

  void _loadFeatures() {
    setState(() {
      _features = _service.getAllNovaFeatures();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nova Feature')),
      body: FutureBuilder<List<NovaFeature>>(
        future: _features,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }
          final features = snapshot.data ?? [];
          return ListView.builder(
            itemCount: features.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(features[index].nome),
                subtitle: Text(features[index].descricao),
              );
            },
          );
        },
      ),
    );
  }
}
```

### 3.2 Padrões de código

#### Validação de entrada

```dart
String? _validateEmail(String? value) {
  if (value?.isEmpty ?? true) {
    return 'Email é obrigatório';
  }
  final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  if (!emailRegex.hasMatch(value!)) {
    return 'Email inválido';
  }
  return null;
}
```

#### Try-catch com logs

```dart
Future<void> _saveData() async {
  try {
    // Operação
    print('✓ Operação bem-sucedida');
  } catch (e) {
    print('❌ Erro: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Erro: $e')),
    );
  }
}
```

#### Async/await com loading

```dart
bool _isLoading = false;

Future<void> _operation() async {
  setState(() => _isLoading = true);
  
  try {
    // Operação assíncrona
    await Future.delayed(Duration(seconds: 2));
  } finally {
    setState(() => _isLoading = false);
  }
}
```

### 3.3 Boas práticas

✅ **Faça:**
- Use `final` para variáveis imutáveis
- Trate todas as exceções
- Use comentários para lógica complexa
- Valide entrada do usuário
- Use const para Widgets imutáveis
- Organize imports (dart, package, project)

❌ **Evite:**
- Variáveis globais
- Nested callbacks (use futures/async-await)
- Widgets muito complexos (quebrar em partes)
- Operações síncronas longas
- Ignorar exceções
- Magic numbers (use constantes)

---

## 4. Banco de Dados

### 4.1 Schema das tabelas

#### Tabela: bills

```sql
CREATE TABLE bills (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,                    -- Nome da conta
  description TEXT,                      -- Descrição
  value REAL NOT NULL,                   -- Valor em reais
  date TEXT NOT NULL,                    -- DD/MM/YYYY
  status TEXT DEFAULT 'pendente',        -- pendente, pago, atrasado
  category TEXT DEFAULT 'geral',         -- geral, telefone, internet, água, luz, aluguel
  dueDate TEXT,                          -- DD/MM/YYYY (opcional)
  createdAt TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_bills_date ON bills(date);
CREATE INDEX idx_bills_status ON bills(status);
```

#### Tabela: transactions

```sql
CREATE TABLE transactions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  description TEXT NOT NULL,             -- Descrição
  value REAL NOT NULL,                   -- Valor em reais
  type TEXT NOT NULL,                    -- entrada, saída
  category TEXT NOT NULL,                -- alimentação, transporte, diversão, saúde
  date TEXT NOT NULL,                    -- DD/MM/YYYY
  notes TEXT,                            -- Notas opcionais
  createdAt TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_transactions_date ON transactions(date);
CREATE INDEX idx_transactions_type ON transactions(type);
```

### 4.2 Exemplos de queries

#### Inserir conta

```dart
final bill = Bill(
  name: 'Telefone',
  description: 'Conta de telefone pessoal',
  value: 89.90,
  date: '10/12/2025',
  status: 'pendente',
  category: 'telefone',
  createdAt: DateTime.now().toIso8601String(),
);
await service.insertBill(bill);
```

#### Obter todas as contas pendentes

```dart
final bills = await service.getAllBills();
final pendentes = bills.where((b) => b.status == 'pendente').toList();
```

#### Atualizar status de conta

```dart
final bill = await service.getBillById(1);
if (bill != null) {
  final updated = bill.copyWith(status: 'pago');
  await service.updateBill(updated);
}
```

#### Deletar conta

```dart
await service.deleteBill(1);
```

#### Obter total de transações por tipo

```dart
final entradas = await service.getTotalTransactionsByType('entrada');
final saidas = await service.getTotalTransactionsByType('saída');
final saldo = entradas - saidas;
```

#### Filtrar por período

```dart
final bills = await service.getBillsByDateRange('01/12/2025', '31/12/2025');
```

### 4.3 Migrations (Se adicionar tabelas)

Adicione no método `_onCreate`:

```dart
Future<void> _onCreate(Database db, int version) async {
  // Tabelas existentes...
  
  // Nova tabela
  await db.execute('''
    CREATE TABLE nova_tabela (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      coluna1 TEXT NOT NULL,
      coluna2 REAL,
      createdAt TEXT DEFAULT CURRENT_TIMESTAMP
    )
  ''');
}
```

---

## 5. API de Serviços

### 5.1 SqliteService

#### Inicialização

```dart
final service = SqliteService();  // Singleton
final db = await service.database;
```

#### Métodos para Bills

```dart
// Criar
Future<int> insertBill(Bill bill)

// Atualizar
Future<int> updateBill(Bill bill)

// Deletar
Future<int> deleteBill(int id)

// Obter um
Future<Bill?> getBillById(int id)

// Obter todos
Future<List<Bill>> getAllBills()

// Filtrar por status
Future<List<Bill>> getBillsByStatus(String status)

// Filtrar por data
Future<List<Bill>> getBillsByDateRange(String startDate, String endDate)

// Obter total
Future<double> getTotalBillsValue()
```

#### Métodos para Transactions

```dart
// Criar
Future<int> insertTransaction(TransactionModel transaction)

// Atualizar
Future<int> updateTransaction(TransactionModel transaction)

// Deletar
Future<int> deleteTransaction(int id)

// Obter um
Future<TransactionModel?> getTransactionById(int id)

// Obter todos
Future<List<TransactionModel>> getAllTransactions()

// Filtrar por tipo
Future<List<TransactionModel>> getTransactionsByType(String type)

// Filtrar por data
Future<List<TransactionModel>> getTransactionsByDateRange(
  String startDate,
  String endDate,
)

// Obter total por tipo
Future<double> getTotalTransactionsByType(String type)

// Obter saldo
Future<double> getBalance()
```

#### Métodos gerais

```dart
// Limpar tudo
Future<void> clearAllData()

// Fechar banco
Future<void> closeDatabase()
```

### 5.2 Exemplo de uso

```dart
class BillsViewModel {
  final _service = SqliteService();
  
  Future<void> createBill(String name, double value) async {
    try {
      final bill = Bill(
        name: name,
        value: value,
        date: DateTime.now().toString(),
        createdAt: DateTime.now().toIso8601String(),
        // ... outros campos
      );
      final id = await _service.insertBill(bill);
      print('Bill criado: ID $id');
    } catch (e) {
      print('Erro: $e');
    }
  }
  
  Future<List<Bill>> fetchBills() async {
    try {
      return await _service.getAllBills();
    } catch (e) {
      print('Erro: $e');
      return [];
    }
  }
}
```

---

## 6. Componentes UI

### 6.1 Widgets customizados

#### CustomTextField

```dart
CustomTextField(
  controller: _controller,
  label: 'Nome *',
  hint: 'Digite seu nome',
  prefixIcon: Icons.person,
  keyboardType: TextInputType.text,
  validator: (value) {
    if (value?.isEmpty ?? true) return 'Obrigatório';
    return null;
  },
)
```

**Propriedades:**
- `controller` - TextEditingController
- `label` - Rótulo do campo
- `hint` - Texto de dica
- `prefixIcon` - Ícone antes do texto
- `keyboardType` - Tipo de teclado
- `validator` - Função de validação
- `obscureText` - Para senhas
- `maxLines` - Múltiplas linhas

#### CustomDropdown

```dart
CustomDropdown<String>(
  label: 'Categoria',
  value: _selectedCategory,
  items: ['geral', 'telefone', 'internet']
    .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
    .toList(),
  onChanged: (value) {
    setState(() => _selectedCategory = value!);
  },
)
```

#### CustomDatePicker

```dart
CustomDatePicker(
  controller: _dateController,
  label: 'Data',
  initialDate: DateTime.now(),
)
```

### 6.2 Paleta de cores

```dart
class AppTheme {
  // Cores principais
  static const Color primaryColor = Color(0xFF0B3559);      // Azul escuro
  static const Color secondaryColor = Color(0xFF1E7A8C);    // Azul médio
  static const Color accentColor = Color(0xFF073340);       // Azul muito escuro
  
  // Status
  static const Color successColor = Color(0xFF4CAF50);      // Verde
  static const Color errorColor = Color(0xFFE53935);        // Vermelho
  static const Color warningColor = Color(0xFFFFA726);      // Laranja
  
  // Escala de cinza
  static const Color background = Color(0xFFFAFAFA);        // Branco
  static const Color surface = Color(0xFFFFFFFF);           // Branco puro
  static const Color outline = Color(0xFFE0E0E0);           // Cinza claro
}
```

### 6.3 Usando temas

```dart
// Em AppBar
appBar: AppBar(
  backgroundColor: AppTheme.primaryColor,
  foregroundColor: Colors.white,
)

// Em botões
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppTheme.primaryColor,
  ),
  child: Text('Salvar'),
)

// Em containers
Container(
  color: AppTheme.background,
  child: Text('Conteúdo'),
)
```

---

## 7. Troubleshooting

### 7.1 Problemas comuns

#### ❌ "databaseFactory not initialized"

**Causa:** Usando `sqflite_common_ffi` incorretamente

**Solução:**
```bash
flutter clean
flutter pub get
```

Certifique-se de usar apenas `sqflite`:
```yaml
dependencies:
  sqflite: ^2.3.0
  # NÃO adicionar sqflite_common_ffi
```

#### ❌ "Bad state: database not open"

**Causa:** Tentando acessar banco antes de inicializar

**Solução:**
```dart
// Errado
final db = _database;

// Correto
final db = await database;  // Usa o getter que garante inicialização
```

#### ❌ "Failed to load image"

**Causa:** Caminho da imagem incorreto

**Solução:**
```yaml
# pubspec.yaml
assets:
  - assets/images/
  - assets/icons/
```

```dart
// Usar
Image.asset('assets/images/logo.png')
```

#### ❌ "Type '_InternalLinkedHashMap' is not a subtype of type 'String'"

**Causa:** Tipo de dado incorreto do banco

**Solução:**
```dart
// Errado
final value = map['value'];  // Pode ser qualquer tipo

// Correto
final value = map['value'] as String;
```

#### ❌ "Null check operator used on a null value"

**Causa:** Acessando propriedade nullable sem verificar

**Solução:**
```dart
// Errado
final name = widget.bill.dueDate.isEmpty;  // dueDate pode ser null

// Correto
final name = widget.bill.dueDate?.isEmpty ?? false;
```

### 7.2 Performance

#### Problema: App lento ao listar muitos itens

**Solução:**
```dart
// Use ListView.builder em vez de ListView
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ItemWidget(item: items[index]);
  },
)

// Adicione separadores
ListView.separated(
  itemCount: items.length,
  separatorBuilder: (context, index) => Divider(),
  itemBuilder: (context, index) {
    return ItemWidget(item: items[index]);
  },
)
```

#### Problema: Build lento

**Solução:**
```dart
// Use const quando possível
const SizedBox(height: 16),

// Use shouldRebuild em ChangeNotifier
@override
bool get shouldNotify => true;
```

### 7.3 Erros de build

#### "Gradle build failed"

```bash
flutter clean
flutter pub cache repair
flutter pub get
flutter run
```

#### "CocoaPods could not find compatible versions"

```bash
cd ios
rm -rf Pods
rm Podfile.lock
cd ..
flutter pub get
```

---

## 8. FAQ

### P: Como fazer backup dos dados?

**R:** Os dados estão em SQLite local. Copie o arquivo:
```
Android: /data/data/com.seu-usuario.financial_control/databases/financial_control.db
iOS: /Library/Preferences/financial_control.db
```

### P: Posso exportar dados para Excel?

**R:** Não está implementado, mas pode-se:
1. Exportar para CSV
2. Usar pacote `excel`
3. Gerar PDF com `pdf`

### P: Como adicionar modo escuro?

**R:** Implemente com `ThemeData.dark()`:
```dart
theme: ThemeData.dark(),
darkTheme: ThemeData.dark(),
themeMode: ThemeMode.system,
```

### P: Posso sincronizar com cloud?

**R:** Sim, integrando Firebase:
```bash
flutter pub add firebase_core firebase_database
```

### P: Como adicionar notificações?

**R:** Use `flutter_local_notifications`:
```bash
flutter pub add flutter_local_notifications
```

### P: Qual é o limite de dados no SQLite?

**R:** Teórico: ~281TB. Prático: Milhões de registros

### P: Como fazer testes?

**R:** Crie arquivos em `test/`:
```dart
test('Inserir bill', () async {
  final service = SqliteService();
  final id = await service.insertBill(testBill);
  expect(id, greaterThan(0));
});
```

### P: Como contribuir?

**R:** Veja [CONTRIBUTING.md](CONTRIBUTING.md)

### P: Tem suporte a múltiplos idiomas?

**R:** Não ainda. Use `intl` para implementar.

### P: Como reportar bugs?

**R:** Abra uma issue com:
- Descrição do problema
- Passos para reproduzir
- Screenshots/logs
- Ambiente (SO, versão Flutter)

---

## 📞 Suporte

Dúvidas? Abra uma [issue](https://github.com/seu-usuario/financial_control/issues)

---

<p align="center">
  <strong>Documentação completa do Financial Control</strong>
</p>