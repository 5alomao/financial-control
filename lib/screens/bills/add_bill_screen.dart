import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/bill.dart';
import '../../services/sqlite_service.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_date_picker.dart';
import '../../widgets/custom_dropdown.dart';
import 'list_bills_screen.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF0B3559);
  static const Color secondaryColor = Color(0xFF1E7A8C);
  static const Color accentColor = Color(0xFF073340);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color errorColor = Color(0xFFE53935);
}

class AddBillScreen extends StatefulWidget {
  final Bill? bill;

  const AddBillScreen({super.key, this.bill});

  @override
  State<AddBillScreen> createState() => _AddBillScreenState();
}

class _AddBillScreenState extends State<AddBillScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _valueController = TextEditingController();
  final _dateController = TextEditingController();
  
  String _selectedStatus = 'pendente';
  String _selectedCategory = 'geral';
  bool _isLoading = false;
  bool _isEditing = false;

  final List<String> _statuses = ['pendente', 'pago', 'atrasado'];
  final List<String> _categories = ['geral', 'telefone', 'internet', 'água', 'luz', 'aluguel', 'outro'];

  @override
  void initState() {
    super.initState();
    if (widget.bill != null) {
      _isEditing = true;
      _nameController.text = widget.bill!.name;
      _descController.text = widget.bill!.description;
      _valueController.text = widget.bill!.value.toStringAsFixed(2).replaceAll('.', ',');
      _dateController.text = widget.bill!.date;
      _selectedStatus = widget.bill!.status;
      _selectedCategory = widget.bill!.category;
    } else {
      _dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _valueController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final valueStr = _valueController.text.replaceAll(',', '.');
      
      // ✅ CORRIGIDO: createdAt agora recebe timestamp ISO 8601
      final bill = Bill(
        id: widget.bill?.id,
        name: _nameController.text.trim(),
        description: _descController.text.trim(),
        value: double.parse(valueStr),
        date: _dateController.text,
        status: _selectedStatus,
        category: _selectedCategory,
        dueDate: widget.bill?.dueDate, // Manter dueDate da edição se existir
        createdAt: widget.bill?.createdAt ?? DateTime.now().toIso8601String(),
      );

      final service = SqliteService();
      
      if (_isEditing) {
        await service.updateBill(bill);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✓ Conta atualizada com sucesso!'),
              backgroundColor: AppTheme.successColor,
              duration: Duration(seconds: 2),
            ),
          );
        }
      } else {
        await service.insertBill(bill);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✓ Conta criada com sucesso!'),
              backgroundColor: AppTheme.successColor,
              duration: Duration(seconds: 2),
            ),
          );
        }
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ListBillsScreen()),
        );
      }
    } catch (e) {
      print('❌ Erro ao salvar bill: $e');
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
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Conta' : 'Nova Conta'),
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
                  CustomTextField(
                    controller: _nameController,
                    label: 'Nome da Conta *',
                    hint: 'Ex: Telefone',
                    prefixIcon: Icons.label,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value?.isEmpty ?? true) return 'Nome é obrigatório';
                      return null;
                    },
                  ),
                  CustomTextField(
                    controller: _descController,
                    label: 'Descrição',
                    hint: 'Ex: Conta de celular pessoal',
                    prefixIcon: Icons.description,
                    keyboardType: TextInputType.text,
                    maxLines: 2,
                  ),
                  CustomTextField(
                    controller: _valueController,
                    label: 'Valor (R\$) *',
                    hint: '0,00',
                    prefixIcon: Icons.attach_money,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
                  CustomDatePicker(
                    controller: _dateController,
                    label: 'Data *',
                    initialDate: DateTime.now(),
                  ),
                  CustomDropdown<String>(
                    label: 'Categoria',
                    value: _selectedCategory,
                    items: _categories
                        .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedCategory = value);
                      }
                    },
                  ),
                  CustomDropdown<String>(
                    label: 'Status',
                    value: _selectedStatus,
                    items: _statuses
                        .map((status) => DropdownMenuItem(value: status, child: Text(status)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedStatus = value);
                      }
                    },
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
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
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
