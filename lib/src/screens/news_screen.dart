
import 'package:ferrotodo_flutter/src/models/news.dart';
import 'package:ferrotodo_flutter/src/services/api_service.dart';
import 'package:flutter/material.dart';

/// A StatelessWidget that displays a list of news articles.
///
/// News articles are fetched from [ApiService] and displayed in a scrollable list.
class NewsScreen extends StatelessWidget {
  NewsScreen({super.key});

  /// List of news articles, fetched from [ApiService] and sorted by date (newest first).
  final List<News> newsList = ApiService.getNews()..sort((a, b) => b.date.compareTo(a.date));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Noticias'),
      ),
      /// Scrollable list to display news articles.
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];
          return Card(
            elevation: 5,
            margin: EdgeInsets.symmetric(vertical: 8.0),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// News article image.
                  Image.network(
                    news.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 200,
                  ),
                  SizedBox(height: 10),
                  /// News article title.
                  Text(
                    news.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: 5),
                  /// News article description.
                  Text(
                    news.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  SizedBox(height: 5),
                  /// News article publication date.
                  Text(
                    'Fecha: ${news.date.day}/${news.date.month}/${news.date.year}',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.end,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
