import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/article_provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final list = context.watch<ArticleProvider>().favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("Yêu thích")),
      body: list.isEmpty
          ? const Center(child: Text("Chưa có bài yêu thích"))
          : ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(list[i].title),
        ),
      ),
    );
  }
}