import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NotificationDetailScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const NotificationDetailScreen({super.key, required this.data});

// Color Pallet
static const Color darkBrown = Color(0xFF5B4033);
static const Color brown = Color(0xFF8B6B52);
static const Color beige = Color(0xFFE9D8C8);
static const Color cream = Color(0xFFF7F2EC);
static const Color textDark = Color(0xFF33251E);

String getValue(String key, [String fallback ='']){
  final value = data[key]?.toString().trim()?? '';
  return value.isEmpty ? fallback : value;
}

// buka link
Future<void> openLink(BuildContext context, String url) async{
  final uri = Uri.tryParse(url);

  try{
    if (uri != null &&
    ['http', 'https'].contains(uri.scheme) &&
    await launchUrl(uri,
    mode: LaunchMode.externalApplication,))
    {
      return;
    }
  }catch (e) {
    debugPrint('Gagal membuka link: $e');
  }

  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Link tidak dapat dibuka.'),
      ),
    );
  }
}

// gambar fullscreen
void showFullImage(BuildContext context, String imageUrl) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          title: const Text('Lihat Gambar'),
        ),
        body: InteractiveViewer(
          minScale: 1,
          maxScale: 5,
          child: SizedBox.expand(
            child: Image.network(imageUrl,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Text('Gambar Gagal Dimuat',
              style: TextStyle(color: Colors.white),
              ),
            ),
            ),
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
  final category = getValue('Kategori', 'Informasi');
  final sender = getValue('sender', 'Global Institute');
  final imageUrl = getValue('image_url');
  final actionUrl = getValue('action_url');
  final actionLabel = getValue('action_label','Lihat Selengkapnya',);

  return Scaffold(
    backgroundColor: cream,
    appBar: AppBar(
      backgroundColor: darkBrown,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Global Institute',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          ),
          Text('Informasi Kampus Terpercaya',
          style: TextStyle(
            fontSize: 11,
            color: Colors.white.withValues(alpha: 0.75),
          ),
          ),
        ],
      ),
    ),
    
  body: ListView(
    padding: const EdgeInsets.fromLTRB(16,20,16,24),
    children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: darkBrown.withValues(alpha: 0.06),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: cream,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.account_balance_outlined,
                  color: darkBrown,
                  size: 25,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment : CrossAxisAlignment.start,
                    children: [
                      Text(
                        sender,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: darkBrown,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        'Global Institute',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: beige.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.campaign_outlined,
                    size: 17,
                    color: darkBrown,
                  ),
                  const SizedBox(width: 7),
                  Flexible(
                    child: Text(
                      category.toUpperCase(),
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: darkBrown,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 17),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textDark,
                height: 1.35,
              ),
            ),

            const SizedBox(height: 22),

            if (imageUrl.isNotEmpty) ...[
              GestureDetector(
                onTap: () => showFullImage(context, imageUrl),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress){
                      if (progress == null) 
                        return child;

                        return Container(
                          height: 200,
                          color: cream,
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: brown,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 160,
                          color: cream,
                          child: const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.image_not_supported_outlined,
                                size: 35,
                                color: brown,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Gambar Gagal Dimuat',
                                  style: TextStyle(
                                    color: brown,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                  ),
                ),
              ),
            ],

            if (body.isNotEmpty)
            Text(
              body,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF554A43),
                height: 1.8,
              ),
            ),

            const SizedBox(height: 25),
            Divider(
              color: beige.withValues(alpha: 0.8),
              thickness: 1,
            ),

            const SizedBox(height: 12),
            Row(children: [
              const Icon(Icons.info_outline,
              color: brown,
              size: 19,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Informasi Resmi Dari Global Institute',
                  style: TextStyle(
                    fontSize: 12,
                    color: darkBrown.withValues(alpha: 0.8),
                  ),
                ),
              ),
              ],
              ),
          ],
        ),
      ),
    ],
  ),
  );
}
}