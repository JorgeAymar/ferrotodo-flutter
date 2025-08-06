
/// Represents a news article or update in the Ferrotodo application.
class News {
  /// The title of the news article.
  final String title;

  /// A brief description or content of the news article.
  final String description;

  /// The URL of the image associated with the news article.
  final String imageUrl;

  /// The date when the news article was published.
  final DateTime date;

  /// Creates a [News] instance.
  News({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.date,
  });
}
