import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:personal_finance_dashboard/utils/colors.dart';
import 'package:personal_finance_dashboard/utils/constants.dart';
import 'package:personal_finance_dashboard/utils/text_styles.dart';
import 'package:personal_finance_dashboard/models/transaction.dart';
import 'package:personal_finance_dashboard/widgets/hero_section.dart';
import 'package:personal_finance_dashboard/widgets/feature_card.dart';
import 'package:personal_finance_dashboard/widgets/chart_widgets.dart';
import 'package:personal_finance_dashboard/widgets/transaction_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Sample data
  double totalIncome = 15000000;
  double totalExpense = 8500000;
  double balance = 6500000;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refreshData,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            const HeroSection(),
            const SizedBox(height: 20),

            // Balance Cards Row
            Row(
              children: [
                Expanded(
                  child: _buildBalanceCard(
                    'Pemasukan',
                    'Rp ${_formatCurrency(totalIncome)}',
                    AppColors.successGreen,
                    Icons.arrow_upward,
                    '+12% bulan ini',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildBalanceCard(
                    'Pengeluaran',
                    'Rp ${_formatCurrency(totalExpense)}',
                    AppColors.warningRed,
                    Icons.arrow_downward,
                    '-5% bulan ini',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Saldo Card (Full Width)
            _buildBalanceCard(
              'Saldo Tersedia',
              'Rp ${_formatCurrency(balance)}',
              AppColors.primaryBlue,
              Icons.account_balance_wallet,
              'Total saldo Anda',
              isLarge: true,
            ),
            const SizedBox(height: 24),

            // Quick Actions
            Text('Aksi Cepat', style: AppTextStyles.heading2),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildQuickActionButton(
                    'Tambah Pemasukan',
                    Icons.add_circle,
                    AppColors.successGreen,
                    () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildQuickActionButton(
                    'Tambah Pengeluaran',
                    Icons.remove_circle,
                    AppColors.warningRed,
                    () {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Chart Section
            Text('Grafik Keuangan', style: AppTextStyles.heading2),
            const SizedBox(height: 12),
            LineChartWidget(
              title: 'Tren Mingguan',
              dataPoints: [
                const FlSpot(0, 3),
                const FlSpot(1, 4),
                const FlSpot(2, 2.5),
                const FlSpot(3, 5),
                const FlSpot(4, 4.2),
                const FlSpot(5, 6),
                const FlSpot(6, 5.5),
              ],
            ),
            const SizedBox(height: 20),

            // Recent Transactions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Transaksi Terbaru', style: AppTextStyles.heading2),
                TextButton(onPressed: () {}, child: const Text('Lihat Semua')),
              ],
            ),
            const SizedBox(height: 12),
            _buildRecentTransactions(),
            const SizedBox(height: 24),

            // Features Grid
            Text('Fitur Unggulan', style: AppTextStyles.heading2),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
              children: [
                FeatureCard(
                  icon: Icons.bar_chart,
                  title: 'Laporan',
                  description: 'Analisis keuangan detail',
                  color: AppColors.primaryBlue,
                  onTap: () {},
                ),
                FeatureCard(
                  icon: Icons.category,
                  title: 'Kategori',
                  description: 'Kelola kategori transaksi',
                  color: AppColors.successGreen,
                  onTap: () {},
                ),
                FeatureCard(
                  icon: Icons.calendar_today,
                  title: 'Budget',
                  description: 'Atur anggaran bulanan',
                  color: AppColors.warningOrange,
                  onTap: () {},
                ),
                FeatureCard(
                  icon: Icons.download,
                  title: 'Export',
                  description: 'Download laporan',
                  color: AppColors.darkBlue,
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard(
    String title,
    String amount,
    Color color,
    IconData icon,
    String subtitle, {
    bool isLarge = false,
  }) {
    return Container(
      padding: EdgeInsets.all(isLarge ? 20 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: isLarge ? 28 : 24),
              ),
              if (!isLarge)
                Icon(Icons.more_vert, color: AppColors.neutralGray, size: 20),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: AppTextStyles.caption),
          const SizedBox(height: 6),
          Text(
            amount,
            style: AppTextStyles.currency.copyWith(
              color: color,
              fontSize: isLarge ? 32 : 22,
            ),
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: AppTextStyles.caption.copyWith(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  }

  Widget _buildRecentTransactions() {
    final sampleTransactions = [
      Transaction(
        id: '1',
        title: 'Gaji Bulanan',
        amount: 5000000,
        type: TransactionType.income,
        category: 'Gaji',
        date: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Transaction(
        id: '2',
        title: 'Belanja Groceries',
        amount: 350000,
        type: TransactionType.expense,
        category: 'Makanan & Minuman',
        date: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      Transaction(
        id: '3',
        title: 'Bayar Listrik',
        amount: 250000,
        type: TransactionType.expense,
        category: 'Tagihan',
        date: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Transaction(
        id: '4',
        title: 'Freelance Project',
        amount: 2000000,
        type: TransactionType.income,
        category: 'Freelance',
        date: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];

    return Column(
      children: sampleTransactions.map((transaction) {
        return TransactionCard(
          transaction: transaction,
          onTap: () => _showTransactionDetail(transaction),
        );
      }).toList(),
    );
  }

  void _showTransactionDetail(Transaction transaction) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Detail Transaksi', style: AppTextStyles.heading2),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildDetailRow('Judul', transaction.title),
            _buildDetailRow('Kategori', transaction.category),
            _buildDetailRow(
              'Jumlah',
              'Rp ${_formatCurrency(transaction.amount)}',
            ),
            _buildDetailRow('Tanggal', _formatDate(transaction.date)),
            _buildDetailRow(
              'Tipe',
              transaction.type == TransactionType.income
                  ? 'Pemasukan'
                  : 'Pengeluaran',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.caption),
          Text(
            value,
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  String _formatCurrency(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      // Refresh data logic here
    });
  }
}
