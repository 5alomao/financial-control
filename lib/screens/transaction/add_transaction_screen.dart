import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/transaction_model.dart';
import '../../services/sqlite_service.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_date_picker.dart';
import '../../widgets/custom_dropdown.dart';
import 'list_transactions_screen.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF0B3559);
  static const Color secondaryColor = Color(0xFF1E7A8C);
  static const Color accentColor = Color(0xFF073340);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFE53935);
}

class AddTransactionScreen extends StatefulWidget {
  final TransactionModel? transaction;

  const AddTransactionScreen({super.key, this.transaction});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descController = TextEditingController();
  final _valueController = TextEditingController();
  final _dateController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedType = 'entrada';
  String _selectedCategory = 'alimentação';
  bool _isLoading = false;
  bool _isEditing = false;

  final List<String> _types = ['entrada', 'saída'];
  final List<String> _categoriesEntrada = [
    'salário',
    'freelance',
    'investimento',
    'outros',
  ];
  final List<String> _categoriesSaida = [
    'alimentação',
    'transporte',
    'saúde',
    'educação',
    'diversão',
    'conta',
    'outros',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.transaction != null) {
      _isEditing = true;
      _descController.text = widget.transaction!.description;
      _valueController.text = widget.transaction!.value
          .toStringAsFixed(2)
          .replaceAll('.', ',');
      _dateController.text = widget.transaction!.date;
      _selectedType = widget.transaction!.type;
      _selectedCategory = widget.transaction!.category;
      _notesController.text = widget.transaction!.notes ?? '';
    } else {
      _dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }
  }

  @override
  void dispose() {
    _descController.dispose();
    _valueController.dispose();
    _dateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  List<String> _getCategoriesByType(String type) {
    return type == 'entrada' ? _categoriesEntrada : _categoriesSaida;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final valueStr = _valueController.text.replaceAll(',', '.');
      final transaction = TransactionModel(
        id: widget.transaction?.id,
        description: _descController.text.trim(),
        value: double.parse(valueStr),
        type: _selectedType,
        category: _selectedCategory,
        date: _dateController.text,
        notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
      );

      final service = SqliteService(); // ✅ Singleton
      
      if (_isEditing) {
        await service.updateTransaction(transaction);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✓ Transação atualizada com sucesso!'),
              backgroundColor: AppTheme.successColor,
            ),
          );
        }
      } else {
        await service.insertTransaction(transaction);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✓ Transação criada com sucesso!'),
              backgroundColor: AppTheme.successColor,
            ),
          );
        }
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ListTransactionsScreen()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✗ Erro: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = _getCategoriesByType(_selectedType);
    if (!categories.contains(_selectedCategory)) {
      _selectedCategory = categories.first;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Transação' : 'Nova Transação'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF5F7FA), Color(0xFFEEF2F5)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      _isEditing ? Icons.edit : Icons.add_circle,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 30),
                  CustomDropdown<String>(
                    label: 'Tipo *',
                    value: _selectedType,
                    items: _types
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedType = value;
                          _selectedCategory = _getCategoriesByType(value).first;
                        });
                      }
                    },
                  ),
                  CustomTextField(
                    controller: _descController,
                    label: 'Descrição *',
                    hint: 'Ex: Compras no mercado',
                    prefixIcon: Icons.description,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value?.isEmpty ?? true)
                        return 'Descrição é obrigatória';
                      return null;
                    },
                  ),
                  CustomTextField(
                    controller: _valueController,
                    label: 'Valor (R\$) *',
                    hint: '0,00',
                    prefixIcon: Icons.attach_money,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (value?.isEmpty ?? true) return 'Valor é obrigatório';
                      try {
                        double.parse(value!.replaceAll(',', '.'));
                        return null;
                      } catch (e) {
                        return 'Valor inválido';
                      }
                    },
                  ),
                  CustomDropdown<String>(
                    label: 'Categoria',
                    value: _selectedCategory,
                    items: categories
                        .map(
                          (cat) =>
                              DropdownMenuItem(value: cat, child: Text(cat)),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedCategory = value);
                      }
                    },
                  ),
                  CustomDatePicker(
                    controller: _dateController,
                    label: 'Data *',
                    initialDate: DateTime.now(),
                  ),
                  CustomTextField(
                    controller: _notesController,
                    label: 'Observações',
                    hint: 'Notas adicionais (opcional)',
                    prefixIcon: Icons.note,
                    keyboardType: TextInputType.text,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : const Text(
                              'Salvar',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
