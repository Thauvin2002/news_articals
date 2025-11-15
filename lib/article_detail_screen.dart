import 'package:flutter/material.dart';
import 'mock_data.dart';

class ArticleDetailScreen extends StatefulWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.article.title),
        actions: [
          IconButton(
            icon: Icon(
              widget.article.isBookmarked
                  ? Icons.bookmark
                  : Icons.bookmark_border,
            ),
            onPressed: () {
              setState(() {
                widget.article.isBookmarked = !widget.article.isBookmarked;
              });

              Navigator.pop(context, true); // 🔥 notify parent
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(widget.article.imageUrl),
            const SizedBox(height: 16),
            Text(widget.article.content, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
