import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailPage extends StatelessWidget {
  final Map article;

  const NewsDetailPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(article["title"] ?? "Chi tiết"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ảnh lớn
            if (article["urlToImage"] != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(article["urlToImage"]),
              ),

            const SizedBox(height: 20),

            Text(
              article["title"] ?? "",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              article["content"] ?? article["description"] ?? "",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: () async {
                final url = Uri.parse(article["url"]);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.open_in_browser),
              label: const Text("Mở bài viết gốc"),
            )
          ],
        ),
      ),
    );
  }
}
