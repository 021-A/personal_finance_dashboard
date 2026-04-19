import 'package:flutter/material.dart';
import 'package:personal_finance_dashboard/utils/colors.dart';
import 'package:personal_finance_dashboard/utils/constants.dart';
import 'package:personal_finance_dashboard/utils/text_styles.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({Key? key}) : super(key: key);

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hubungi Kami')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryBlue, AppColors.lightBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.contact_support, size: 48, color: Colors.white),
                    SizedBox(height: 12),
                    Text(
                      'Ada Pertanyaan?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Kami siap membantu Anda. Kirim pesan dan kami akan merespons sesegera mungkin.',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Contact Info Cards
              Row(
                children: [
                  Expanded(
                    child: _buildContactInfoCard(
                      Icons.email,
                      'Email',
                      'support@finapp.com',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildContactInfoCard(
                      Icons.phone,
                      'Telepon',
                      '+62 812-3456-7890',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Form
              Text('Formulir Kontak', style: AppTextStyles.heading2),
              const SizedBox(height: 16),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Lengkap',
                  hintText: 'Masukkan nama Anda',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'nama@email.com',
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email harus diisi';
                  }
                  if (!value.contains('@')) {
                    return 'Email tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  labelText: 'Subjek',
                  hintText: 'Topik pesan Anda',
                  prefixIcon: Icon(Icons.subject),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Subjek harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _messageController,
                decoration: const InputDecoration(
                  labelText: 'Pesan',
                  hintText: 'Tulis pesan Anda di sini',
                  prefixIcon: Icon(Icons.message),
                  alignLabelWithHint: true,
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Pesan harus diisi';
                  }
                  if (value.length < 10) {
                    return 'Pesan minimal 10 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.send),
                  label: const Text('Kirim Pesan'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // FAQ Section
              Text('Pertanyaan Umum (FAQ)', style: AppTextStyles.heading2),
              const SizedBox(height: 12),
              _buildFAQItem(
                'Bagaimana cara export data ke Excel?',
                'Buka menu Laporan, pilih periode yang diinginkan, lalu klik tombol Export dan pilih format Excel.',
              ),
              _buildFAQItem(
                'Apakah data saya aman?',
                'Ya, kami menggunakan enkripsi end-to-end dan data disimpan secara lokal di device Anda.',
              ),
              _buildFAQItem(
                'Bagaimana cara menambah kategori baru?',
                'Saat menambah transaksi, pilih "Lainnya" dan Anda bisa membuat kategori custom.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfoCard(IconData icon, String title, String info) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primaryBlue, size: 32),
            const SizedBox(height: 8),
            Text(title, style: AppTextStyles.caption),
            const SizedBox(height: 4),
            Text(
              info,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Text(answer, style: AppTextStyles.body),
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Pesan Terkirim! ✉️'),
          content: const Text(
            'Terima kasih telah menghubungi kami. Kami akan merespons pesan Anda dalam 1x24 jam.',
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
                // Clear form
                _nameController.clear();
                _emailController.clear();
                _subjectController.clear();
                _messageController.clear();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }
}
