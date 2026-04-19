import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:personal_finance_dashboard/utils/colors.dart';
import 'package:personal_finance_dashboard/utils/constants.dart';
import 'package:personal_finance_dashboard/utils/text_styles.dart';
import 'package:personal_finance_dashboard/widgets/chart_widgets.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({Key? key}) : super(key: key);

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String _selectedPeriod = 'Bulan Ini';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Period Selector
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedPeriod,
                      decoration: const InputDecoration(
                        labelText: 'Pilih Periode',
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      items: ['Bulan Ini', 'Bulan Lalu', 'Tahun Ini', 'Custom']
                          .map(
                            (p) => DropdownMenuItem(value: p, child: Text(p)),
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
                  ElevatedButton.icon(
                    onPressed: _exportReport,
                    icon: const Icon(Icons.download),
                    label: const Text('Export'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Summary Cards
          Text('Ringkasan', style: AppTextStyles.heading2),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Total Pemasukan',
                  'Rp 15.000.000',
                  AppColors.successGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  'Total Pengeluaran',
                  'Rp 8.500.000',
                  AppColors.warningRed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSummaryCard('Selisih', 'Rp 6.500.000', AppColors.primaryBlue),
          const SizedBox(height: 24),

          // Charts
          Text('Grafik Analisis', style: AppTextStyles.heading2),
          const SizedBox(height: 12),

          LineChartWidget(
            title: 'Tren Pemasukan vs Pengeluaran',
            dataPoints: [
              const FlSpot(0, 3),
              const FlSpot(1, 4.5),
              const FlSpot(2, 3.2),
              const FlSpot(3, 5.5),
              const FlSpot(4, 4.8),
              const FlSpot(5, 6.2),
              const FlSpot(6, 5.8),
            ],
            lineColor: AppColors.successGreen,
          ),
          const SizedBox(height: 16),

          PieChartWidget(
            title: 'Distribusi Pengeluaran',
            data: {
              'Makanan': 35,
              'Transport': 20,
              'Belanja': 15,
              'Tagihan': 20,
              'Lainnya': 10,
            },
          ),
          const SizedBox(height: 24),

          // Category Breakdown
          Text('Rincian Per Kategori', style: AppTextStyles.heading2),
          const SizedBox(height: 12),
          _buildCategoryBreakdown(),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.caption.copyWith(color: color)),
          const SizedBox(height: 8),
          Text(
            amount,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBreakdown() {
    final categories = [
      {'name': 'Makanan & Minuman', 'amount': 3500000, 'percentage': 35},
      {'name': 'Transportasi', 'amount': 2000000, 'percentage': 20},
      {'name': 'Belanja', 'amount': 1500000, 'percentage': 15},
      {'name': 'Tagihan', 'amount': 2000000, 'percentage': 20},
      {'name': 'Lainnya', 'amount': 1000000, 'percentage': 10},
    ];

    return Card(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final category = categories[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
              child: Text(
                '${category['percentage']}%',
                style: const TextStyle(
                  color: AppColors.primaryBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            title: Text(category['name'] as String),
            trailing: Text(
              'Rp ${_formatCurrency((category['amount'] as num).toDouble())}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
    );
  }

  String _formatCurrency(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }

  void _exportReport() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Laporan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.picture_as_pdf,
                color: AppColors.warningRed,
              ),
              title: const Text('Export as PDF'),
              onTap: () {
                Navigator.pop(context);
                _showExportSuccess('PDF');
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.table_chart,
                color: AppColors.successGreen,
              ),
              title: const Text('Export as Excel'),
              onTap: () {
                Navigator.pop(context);
                _showExportSuccess('Excel');
              },
            ),
            ListTile(
              leading: const Icon(Icons.image, color: AppColors.lightBlue),
              title: const Text('Export as JPEG'),
              onTap: () {
                Navigator.pop(context);
                _showExportSuccess('JPEG');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
        ],
      ),
    );
  }

  void _showExportSuccess(String format) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Laporan berhasil di-export ke $format')),
    );
  }
}
