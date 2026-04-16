import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/article.dart';
import '../viewmodels/article_provider.dart';

class DetailScreen extends StatelessWidget {
  final Article article;

  const DetailScreen({required this.article});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ArticleProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Chi tiết bài viết"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // 🔙 BACK
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              provider.isFavorite(article)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              provider.toggleFavorite(article); // ❤️ FAVORITE
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🖼 IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                "https://picsum.photos/500/250",
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 15),

            // 📰 TITLE
            Text(
              article.title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            // 📅 DATE (fake)
            Text(
              "Ngày đăng: 16/04/2026",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 15),

            // 📖 CONTENT (FULL)
            Text(
              article.body,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}