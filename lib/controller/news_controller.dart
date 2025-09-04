import 'package:get/get.dart';
import '../model_class/news_model.dart';
import '../service/news_service.dart';

class NewsController extends GetxController {
  var newsList = <NewsArticle>[].obs;
  var filteredNews = <NewsArticle>[].obs;
  var isLoading = false.obs;

  final NewsService _newsService = NewsService();

  Future<void> loadNews(String query, {required double temperature}) async {
    try {
      isLoading.value = true;
      final news = await _newsService.fetchNews(query);
      newsList.value = news;
      filteredNews.value = _filterNewsByTemperature(news, temperature);
    } catch (e) {
      print("News error: $e");
      newsList.clear();
      filteredNews.clear();
    } finally {
      isLoading.value = false;
    }
  }

  List<NewsArticle> _filterNewsByTemperature(List<NewsArticle> allNews, double temp) {
    List<String> keywords = [];

    if (temp <= 10) {
      keywords = ['depressing', 'tragedy', 'cold', 'storm', 'frost'];
    } else if (temp >= 30) {
      keywords = ['fear', 'danger', 'heatwave', 'wildfire', 'drought'];
    } else {
      keywords = ['winning', 'positivity', 'happiness', 'sunshine', 'growth'];
    }

    final filtered = allNews.where((article) {
      final content = "${article.title} ${article.description}".toLowerCase();
      return keywords.any((keyword) => content.contains(keyword));
    }).toList();

    return filtered.isEmpty ? allNews : filtered;
  }
}
