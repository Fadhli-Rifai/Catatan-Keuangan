import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/transaction_service.dart';
import '../models/transaction_model.dart';
import 'package:intl/intl.dart';
import 'login_page.dart';
import 'profile_page.dart';
import '../widgets/custom_drawer.dart';
import '../l10n/app_localizations.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isLoading = true;
  String? name;
  String? email;
  String? avatar;
  String? _userId;

  List<TransactionModel> _transactions = [];

  double _totalMasuk = 0.0;
  double _totalKeluar = 0.0;
  double _totalSaldo = 0.0;

  @override
  void initState() {
    super.initState();
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    if (!_isLoading) {
      setState(() => _isLoading = true);
    }

    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('registered_name');
      email = prefs.getString('registered_email');
      avatar = prefs.getString('profile_image');
      _userId = prefs.getString('user_id');
    });

    if (_userId != null) {
      await _loadTransactions();
    }

    setState(() => _isLoading = false);
  }

  Future<void> _loadTransactions() async {
    if (_userId == null) return;

    try {
      final transactions =
          await TransactionService.fetchByUserId(_userId!);

      setState(() {
        _transactions = transactions;
      });

      _calculateSummary();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _calculateSummary() {
    double masuk = 0.0;
    double keluar = 0.0;

    for (final tx in _transactions) {
      if (tx.tipe == 'pemasukan') {
        masuk += tx.jumlah;
      } else {
        keluar += tx.jumlah;
      }
    }

    setState(() {
      _totalMasuk = masuk;
      _totalKeluar = keluar;
      _totalSaldo = masuk - keluar;
    });
  }

  String _formatCurrency(double amount) {
    final format = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return format.format(amount);
  }

  Future<void> _performLogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  Future<void> _showLogoutConfirmation() async {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.logoutConfirmTitle),
          content: Text(l10n.logoutConfirmMsg),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _performLogout();
              },
              child: Text(l10n.yesLogout),
            ),
          ],
        );
      },
    );
  }

  Future<void> _navigateToProfile() async {
    Navigator.of(context).pop();

    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilePage()),
    );

    if (result == true) {
      _loadAllData();
    }
  }

  void _showTransactionForm(TransactionModel? transaction) {
    if (_userId == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: _TransactionFormSheet(
            userId: _userId!,
            transaction: transaction,
          ),
        );
      },
    ).then((result) {
      if (result == true) {
        _loadTransactions();
      }
    });
  }

  Future<bool> _showDeleteConfirmation(TransactionModel tx) async {
    final l10n = AppLocalizations.of(context)!;

    final bool? didConfirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.deleteConfirmTitle),
          content: Text(
            l10n.deleteConfirmMsg(
              tx.keterangan.isNotEmpty ? tx.keterangan : tx.kategori,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              onPressed: () async {
                bool success = false;

                try {
                  if (tx.id != null) {
                    success = await TransactionService
                        .deleteTransaction(tx.id!);
                  }
                } catch (_) {
                  success = false;
                }

                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop(success);
                }
              },
              child: Text(l10n.delete),
            ),
          ],
        );
      },
    );

    return didConfirm ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dashboard),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: CustomDrawer(
        name: name,
        email: email,
        avatar: avatar,
        onLogout: _showLogoutConfirmation,
        onProfileTap: _navigateToProfile,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTransactionForm(null),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildBodyContent(l10n),
    );
  }

  Widget _buildDashboardSummary(AppLocalizations l10n) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.totalBalance,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _formatCurrency(_totalSaldo),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSummaryItem(
                  icon: Icons.arrow_downward,
                  color: Colors.green,
                  title: l10n.income,
                  amount: _formatCurrency(_totalMasuk),
                ),
                _buildSummaryItem(
                  icon: Icons.arrow_upward,
                  color: Colors.red,
                  title: l10n.expense,
                  amount: _formatCurrency(_totalKeluar),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required Color color,
    required String title,
    required String amount,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(color: Colors.black54)),
            Text(
              amount,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBodyContent(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          child: _buildDashboardSummary(l10n),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 8,
          ),
          child: Text(
            l10n.transactionHistory,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: _buildTransactionList(l10n),
        ),
      ],
    );
  }

  Widget _buildTransactionList(AppLocalizations l10n) {
    if (_transactions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Text(
            l10n.noTransactions,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _transactions.length,
      itemBuilder: (context, index) {
        final tx = _transactions[index];
        return _buildTransactionTile(tx, l10n);
      },
    );
  }

  Widget _buildTransactionTile(
      TransactionModel tx,
      AppLocalizations l10n,
  ) {
    final isPemasukan = tx.tipe == 'pemasukan';
    final color =
        isPemasukan ? Colors.green.shade700 : Colors.red.shade700;
    final icon =
        isPemasukan ? Icons.arrow_downward : Icons.arrow_upward;
    final sign = isPemasukan ? '+' : '-';

    final formattedDate = DateFormat(
      'dd MMM yyyy',
      l10n.localeName,
    ).format(DateTime.parse(tx.tanggal));

    return Dismissible(
      key: ValueKey(tx.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        final confirmed = await _showDeleteConfirmation(tx);

        if (confirmed) {
          await _loadTransactions();

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.transactionDeleted),
                backgroundColor: Colors.green,
              ),
            );
          }
        }

        return confirmed;
      },
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withAlpha(25),
            child: Icon(icon, color: color, size: 20),
          ),
          title: Text(
            tx.kategori,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            '${tx.keterangan.isNotEmpty ? tx.keterangan : '-'}\n$formattedDate',
            style: const TextStyle(color: Colors.black54),
          ),
          isThreeLine: true,
          trailing: Text(
            '$sign${_formatCurrency(tx.jumlah)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 15,
            ),
          ),
          onTap: () => _showTransactionForm(tx),
        ),
      ),
    );
  }
}

// ================= FORM =================

class _TransactionFormSheet extends StatefulWidget {
  final String userId;
  final TransactionModel? transaction;

  const _TransactionFormSheet({
    required this.userId,
    this.transaction,
  });

  @override
  State<_TransactionFormSheet> createState() =>
      _TransactionFormSheetState();
}

class _TransactionFormSheetState
    extends State<_TransactionFormSheet> {
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;

  late TextEditingController _jumlahController;
  late TextEditingController _kategoriController;
  late TextEditingController _keteranganController;

  String _selectedTipe = 'pemasukan';
  DateTime _selectedDate = DateTime.now();

  bool get _isEditMode => widget.transaction != null;

  @override
  void initState() {
    super.initState();

    if (_isEditMode) {
      final tx = widget.transaction!;
      _jumlahController =
          TextEditingController(text: tx.jumlah.toStringAsFixed(0));
      _kategoriController =
          TextEditingController(text: tx.kategori);
      _keteranganController =
          TextEditingController(text: tx.keterangan);
      _selectedTipe = tx.tipe;
      _selectedDate = DateTime.parse(tx.tanggal);
    } else {
      _jumlahController = TextEditingController();
      _kategoriController = TextEditingController();
      _keteranganController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _jumlahController.dispose();
    _kategoriController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _saveForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final transaction = TransactionModel(
        id: _isEditMode ? widget.transaction!.id : null,
        userId: widget.userId,
        tipe: _selectedTipe,
        kategori: _kategoriController.text.trim(),
        jumlah: double.tryParse(_jumlahController.text.trim()) ?? 0.0,
        keterangan: _keteranganController.text.trim(),
        tanggal: _selectedDate.toIso8601String(),
      );

      bool success = false;

      if (_isEditMode) {
        success = await TransactionService.updateTransaction(
          widget.transaction!.id!,
          transaction,
        );
      } else {
        success = await TransactionService.createTransaction(transaction);
      }

      if (!mounted) return;

      if (success) {
        Navigator.pop(context, true);
      } else {
        throw Exception('Operasi ke server gagal.');
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );

      setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEditMode
                    ? l10n.editTransaction
                    : l10n.addTransaction,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              DropdownButtonFormField<String>(
                initialValue: _selectedTipe,
                items: [
                  DropdownMenuItem(
                    value: 'pemasukan',
                    child: Text(l10n.typeIncome),
                  ),
                  DropdownMenuItem(
                    value: 'pengeluaran',
                    child: Text(l10n.typeExpense),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedTipe = value);
                  }
                },
                decoration: InputDecoration(
                  labelText: l10n.typeTrans,
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _kategoriController,
                decoration: InputDecoration(
                  labelText: l10n.category,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? l10n.categoryEmpty
                    : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _jumlahController,
                decoration: InputDecoration(
                  labelText: l10n.amount,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.amountEmpty;
                  }
                  if (double.tryParse(value) == null ||
                      double.parse(value) <= 0) {
                    return l10n.invalidNumber;
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _keteranganController,
                decoration: InputDecoration(
                  labelText: l10n.descOptional,
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today),
                title: Text(
                  '${l10n.date}: ${DateFormat('dd MMM yyyy', l10n.localeName).format(_selectedDate)}',
                ),
                onTap: _pickDate,
              ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveForm,
                icon: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.save),
                label: Text(
                  _isSaving ? l10n.saving : l10n.saveTrans,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}