import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controller/news_controller.dart';

class NewsScreen extends StatelessWidget {
  final NewsController newsController = Get.find<NewsController>();

  NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: Obx(() {
        if (newsController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (newsController.filteredNews.isEmpty) {
          return Center(
            child: Text(
              "No news available for this weather.",
              style: TextStyle(color: Colors.white, fontSize: width * 0.045),
              textAlign: TextAlign.center,
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(width * 0.03),
          itemCount: newsController.filteredNews.length,
          itemBuilder: (context, index) {
            final news = newsController.filteredNews[index];
            return Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(
                vertical: height * 0.01,
                horizontal: width * 0.02,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(width * 0.03),
                leading: (news.imageUrl != null && news.imageUrl!.isNotEmpty)
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    news.imageUrl!,
                    width: width * 0.18,
                    height: height * 0.12,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.broken_image, size: 48);
                    },
                  ),
                )
                    : null,
                title: Text(
                  news.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.045,
                  ),
                ),
                subtitle: Padding(
                  padding: EdgeInsets.only(top: height * 0.005),
                  child: Text(
                    "${news.description ?? ''}\n${DateFormat('yMMMd Hm').format(news.publishedAt)}",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: width * 0.035),
                  ),
                ),
                onTap: () {
                  Get.toNamed('/web', arguments: {"url": news.url});
                },
              ),
            );
          },
        );
      }),
    );
  }
}
