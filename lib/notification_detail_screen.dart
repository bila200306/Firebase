import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NotificationDetailScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const NotificationDetailScreen({super.key, required this.data});

  static const Color primaryColor = Color(0xFF064B99);

  String getValue(String key, [String fallback = '']) {
    return data[key]?.toString() ?? fallback;
  }

  Future<void> openLink(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);

    if (uri != null &&
        ['http', 'https'].contains(uri.scheme) &&
        await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      return;
    }

    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Link tidak dapat dibuka')));
    }
  }

  void showFullImage(BuildContext context, String imageUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            title: const Text(
              'Lihat Gambar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          body: Center(
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 5,
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = getValue('title', 'Notifikasi');
    final body = getValue('body');
    final category = getValue('kategori', 'Informasi');
    final sender = getValue('sender', 'Global Institute');
    final imageUrl = getValue('image_url');
    final actionUrl = getValue('action_url');
    final actionLabel = getValue('action_label', 'Lihat Selengkapnya');

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: primaryColor,
        surfaceTintColor: Colors.white,
        title: const Text(
          'Detail Notifikasi',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Informasi pengirim
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: primaryColor,
                child: Icon(
                  Icons.campaign_outlined,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sender,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                    const Text(
                      'Informasi Kampus',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.normal,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Kategori notifikasi
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                category.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // Judul notifikasi
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172033),
              height: 1.3,
            ),
          ),

          // Gambar notifikasi
          if (imageUrl.isNotEmpty) ...[
            const SizedBox(height: 20),

            GestureDetector(
              onTap: () => showFullImage(context, imageUrl),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;

                    return const SizedBox(
                      height: 200,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                     debugPrint('[IMAGE] URL: $imageUrl');
  debugPrint('[IMAGE] ERROR: $error');
  debugPrint('[IMAGE] STACK: $stackTrace');
                    return Container(
                      height: 160,
                      color: Colors.grey.shade100,
                      child: const Center(
                        child: Text(
                          'Gambar tidak dapat dimuat',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.zoom_in, size: 18, color: Colors.grey),
                SizedBox(width: 6),
                Text(
                  'Ketuk gambar untuk memperbesar',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 24),

          // Isi caption
          SelectableText(
            body,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.normal,
              color: Color(0xFF344054),
              height: 1.7,
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),

      // Tombol aksi
      bottomNavigationBar: actionUrl.isNotEmpty
          ? SafeArea(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Colors.grey.shade200)),
                ),
                child: ElevatedButton.icon(
                  onPressed: () => openLink(context, actionUrl),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(
                    actionLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}