class Article {
  final String id;
  final String title;
  final String content;
  final String imageUrl;
  final String category;
  final String date;
  bool isBookmarked;

  Article({
    required this.id,
    required this.title,
    required this.content,
    required this.imageUrl,
    required this.category,
    required this.date,
    this.isBookmarked = false,
  });
}

List<Article> articles = [
  Article(
    id: "1",
    title: "Breaking News: Flutter UI Improved!",
    content: "Flutter now supports faster rendering, improved animations...",
    imageUrl:
        "https://images.pexels.com/photos/2619490/pexels-photo-2619490.jpeg",
    category: "Tech",
    date: "2025-11-10",
  ),
  Article(
    id: "2",
    title: "AI is Changing the World",
    content: "Artificial intelligence continues to transform industries...",
    imageUrl:
        "https://images.pexels.com/photos/3184325/pexels-photo-3184325.jpeg",
    category: "Business",
    date: "2025-11-09",
  ),
  Article(
    id: "3",
    title: "SpaceX Launches New Rocket",
    content: "SpaceX successfully launched a new experimental rocket...",
    imageUrl:
        "https://images.pexels.com/photos/586030/pexels-photo-586030.jpeg",
    category: "Science",
    date: "2025-11-08",
  ),
  Article(
    id: "4",
    title: "New Breakthrough in Heart Disease Treatment",
    content: "Researchers have developed a new therapy...",
    imageUrl:
        "https://images.pexels.com/photos/6129236/pexels-photo-6129236.jpeg",
    category: "Health",
    date: "2025-11-07",
  ),
  Article(
    id: "5",
    title: "National Team Wins Championship",
    content: "In an exciting final match, the national team...",
    imageUrl:
        "https://images.pexels.com/photos/399187/pexels-photo-399187.jpeg",
    category: "Sports",
    date: "2025-11-06",
  ),
];

List<Article> getBookmarkedArticles() {
  return articles.where((a) => a.isBookmarked).toList();
}
