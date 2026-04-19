import 'package:flutter/material.dart';
import 'package:personal_finance_dashboard/utils/colors.dart';
import 'package:personal_finance_dashboard/utils/constants.dart';
import 'package:personal_finance_dashboard/utils/text_styles.dart';
import 'package:personal_finance_dashboard/widgets/transaction_card.dart';
import 'package:personal_finance_dashboard/models/transaction.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({Key? key}) : super(key: key);

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'Semua';
  String _selectedPeriod = 'Bulan Ini';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter Section
        Container(
          color: Colors.white,
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            children: [
              // Period Selector
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedPeriod,
                      decoration: const InputDecoration(
                        labelText: 'Periode',
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      items: [
                        'Hari Ini',
                        'Minggu Ini',
                        'Bulan Ini',
                        'Tahun Ini',
                        'Semua',
                      ]
                          .map(
                            (period) => DropdownMenuItem(
                              value: period,
                              child: Text(period),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedPeriod = value!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    icon: const Icon(Icons.filter_list),
                    onPressed: _showFilterDialog,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.veryLightBlue,
                      foregroundColor: AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Tab Bar
              TabBar(
                controller: _tabController,
                labelColor: AppColors.primaryBlue,
                unselectedLabelColor: AppColors.neutralGray,
                indicatorColor: AppColors.primaryBlue,
                tabs: const [
                  Tab(text: 'Semua'),
                  Tab(text: 'Pemasukan'),
                  Tab(text: 'Pengeluaran'),
                ],
              ),
            ],
          ),
        ),

        // Transactions List
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildTransactionsList(null),
              _buildTransactionsList(TransactionType.income),
              _buildTransactionsList(TransactionType.expense),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsList(TransactionType? type) {
    // Sample data - replace with actual data from provider
    final allTransactions = _getSampleTransactions();
    final filteredTransactions = type == null
        ? allTransactions
        : allTransactions.where((t) => t.type == type).toList();

    if (filteredTransactions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox,
              size: 80,
              color: AppColors.neutralGray.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text('Belum ada transaksi', style: AppTextStyles.subtitle),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      itemCount: filteredTransactions.length,
      itemBuilder: (context, index) {
        final transaction = filteredTransactions[index];
        return TransactionCard(
          transaction: transaction,
          onEdit: () => _editTransaction(transaction),
          onDelete: () => _deleteTransaction(transaction),
        );
      },
    );
  }

  List<Transaction> _getSampleTransactions() {
    return List.generate(15, (index) {
      final isIncome = index % 3 == 0;
      return Transaction(
        id: 'trans_$index',
        title: isIncome ? 'Pemasukan ${index + 1}' : 'Pengeluaran ${index + 1}',
        amount: (index + 1) * 100000,
        type: isIncome ? TransactionType.income : TransactionType.expense,
        category: isIncome ? 'Gaji' : 'Makanan & Minuman',
        date: DateTime.now().subtract(Duration(days: index)),
      );
    });
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Transaksi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Berdasarkan Kategori'),
              leading: const Icon(Icons.category),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Berdasarkan Jumlah'),
              leading: const Icon(Icons.attach_money),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Berdasarkan Tanggal'),
              leading: const Icon(Icons.calendar_today),
              onTap: () {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _editTransaction(Transaction transaction) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Edit: ${transaction.title}')));
  }

  void _deleteTransaction(Transaction transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Transaksi'),
        content: const Text('Apakah Anda yakin ingin menghapus transaksi ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Transaksi berhasil dihapus')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warningRed,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
