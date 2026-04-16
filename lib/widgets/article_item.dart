import 'package:flutter/material.dart';
import '../models/article.dart';
import '../views/detail_screen.dart';

class ArticleItem extends StatelessWidget {
  final Article article;

  const ArticleItem({required this.article});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        "https://picsum.photos/200",
        width: 60,
        fit: BoxFit.cover,
      ),
      title: Text(article.title),
      subtitle: Text(article.body),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(article: article),
          ),
        );
      },
    );
  }
}