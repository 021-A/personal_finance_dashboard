import 'package:flutter/material.dart';
import 'package:personal_finance_dashboard/utils/colors.dart';
import 'package:personal_finance_dashboard/utils/constants.dart';
import 'package:personal_finance_dashboard/utils/text_styles.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // App Logo & Name
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryBlue, AppColors.lightBlue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppConstants.appName,
                  style: AppTextStyles.heading1.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  'Versi ${AppConstants.appVersion}',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 16),
                Text(
                  'Kelola keuangan pribadi Anda dengan mudah, cerdas, dan efisien',
                  style: AppTextStyles.body,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Features Section
          Text('Fitur Unggulan', style: AppTextStyles.heading2),
          const SizedBox(height: 16),
          _buildFeatureItem(
            Icons.add_circle_outline,
            'CRUD Transaksi',
            'Tambah, edit, dan hapus transaksi dengan mudah',
          ),
          _buildFeatureItem(
            Icons.bar_chart,
            'Grafik & Analitik',
            'Visualisasi data keuangan dengan grafik interaktif',
          ),
          _buildFeatureItem(
            Icons.category,
            'Kategori Otomatis',
            'Kategorisasi transaksi untuk analisis lebih baik',
          ),
          _buildFeatureItem(
            Icons.filter_list,
            'Filter & Pencarian',
            'Filter transaksi berdasarkan tanggal, kategori, dan jumlah',
          ),
          _buildFeatureItem(
            Icons.download,
            'Export Laporan',
            'Export laporan ke Excel, PDF, dan JPEG',
          ),
          _buildFeatureItem(
            Icons.lock,
            'Keamanan Data',
            'Data Anda aman dengan autentikasi dan enkripsi',
          ),
          const SizedBox(height: 24),

          // Testimonials
          Text('Testimoni Pengguna', style: AppTextStyles.heading2),
          const SizedBox(height: 16),
          _buildTestimonialCard(
            'Sarah Johnson',
            'Freelancer',
            'Aplikasi ini sangat membantu saya mengatur keuangan freelance. Interface-nya intuitif dan fitur grafik sangat berguna!',
            5,
          ),
          const SizedBox(height: 12),
          _buildTestimonialCard(
            'Ahmad Rizki',
            'Entrepreneur',
            'Tracking pengeluaran jadi lebih mudah. Fitur export ke Excel sangat membantu untuk laporan bulanan.',
            5,
          ),
          const SizedBox(height: 12),
          _buildTestimonialCard(
            'Linda Kusuma',
            'Ibu Rumah Tangga',
            'Cocok banget untuk mengatur keuangan rumah tangga. Kategorisasi otomatis sangat memudahkan!',
            4,
          ),
          const SizedBox(height: 24),

          // Social Media Links
          Text('Ikuti Kami', style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialButton(Icons.facebook, () {}),
              const SizedBox(width: 16),
              _buildSocialButton(Icons.send, () {}), // Telegram
              const SizedBox(width: 16),
              _buildSocialButton(Icons.mail, () {}),
            ],
          ),
          const SizedBox(height: 24),

          // Footer
          Container(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            decoration: BoxDecoration(
              color: AppColors.veryLightBlue,
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
            child: Column(
              children: [
                Text(
                  '© 2024 Personal Finance Dashboard',
                  style: AppTextStyles.caption.copyWith(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  'Made with ❤️ in Indonesia',
                  style: AppTextStyles.caption.copyWith(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
              ),
              child: Icon(icon, color: AppColors.primaryBlue, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.heading3.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(description, style: AppTextStyles.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestimonialCard(
    String name,
    String role,
    String testimonial,
    int rating,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primaryBlue,
                  child: Text(
                    name[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: AppTextStyles.heading3.copyWith(fontSize: 16),
                      ),
                      Text(role, style: AppTextStyles.caption),
                    ],
                  ),
                ),
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      index < rating ? Icons.star : Icons.star_border,
                      color: AppColors.warningOrange,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(testimonial, style: AppTextStyles.body),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(12),
      ),
    );
  }
}
