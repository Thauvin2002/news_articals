import 'package:flutter/material.dart';
import 'mock_data.dart';
import 'article_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  @override
  Widget build(BuildContext context) {
    final bookmarked = getBookmarkedArticles();

    return Scaffold(
      appBar: AppBar(title: const Text("Bookmarked Articles")),
      body: bookmarked.isEmpty
          ? const Center(child: Text("No bookmarks yet"))
          : ListView.builder(
              itemCount: bookmarked.length,
              itemBuilder: (context, index) {
                final article = bookmarked[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.network(
                      article.imageUrl,
                      width: 80,
                      fit: BoxFit.cover,
                    ),
                    title: Text(article.title),
                    subtitle: Text(
                      article.content.length > 50
                          ? article.content.substring(0, 50) + "..."
                          : article.content,
                    ),
                    onTap: () async {
                      final updated = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ArticleDetailScreen(article: article),
                        ),
                      );

                      if (updated == true) {
                        setState(() {}); // 🔥 refresh bookmarks list
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
