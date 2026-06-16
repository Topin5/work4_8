import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lesson4_8/model/model_news.dart';

class NewsDatailPage extends StatelessWidget {
  final Results? result;
  final Results item;

  const NewsDatailPage({
    super.key,
     this.result,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = item.image_url;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (imageUrl != null && imageUrl.isNotEmpty)
                Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const _ImagePlaceholder(),
                )
              else
                const _ImagePlaceholder(),

              const SizedBox(height: 12),

              Text(
                _nonEmpty(item.description),
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.deepOrange,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Colors.deepOrange),
                ),
                child: const Text(
                  'Download',
                  style: TextStyle(color: Colors.deepOrange),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                _stripHtml(_nonEmpty(item.content)),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _nonEmpty(String? s) => (s == null || s.trim().isEmpty) ? '' : s;

  String _stripHtml(String input) {
    final re = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: false);
    return input.replaceAll(re, '').trim();
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      color: Theme.of(context).colorScheme.surfaceDim,
      child: const Center(child: Icon(Icons.image, size: 48)),
    );
  }
}
