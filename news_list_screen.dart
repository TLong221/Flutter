import 'package:flutter/material.dart';
import '../models/news_article.dart'; 
import '../services/api_service.dart';
import 'news_detail_screen.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  late Future<List<NewsArticle>> _futureArticles;

  @override
  void initState() {
    super.initState();
    _futureArticles = ApiService().fetchNewsArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tin tức')),
      body: FutureBuilder<List<NewsArticle>>(
        future: _futureArticles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          }

          final articles = snapshot.data;
          if (articles == null || articles.isEmpty) {
            return const Center(child: Text('Không có tin tức'));
          }

          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return ListTile(
                leading: article.thumbnailUrl.isNotEmpty
                    ? Image.network(article.thumbnailUrl, width: 80)
                    : const Icon(Icons.image),
                title: Text(article.title),
                subtitle: Text(article.shortDescription),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          NewsDetailScreen(article: article),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
