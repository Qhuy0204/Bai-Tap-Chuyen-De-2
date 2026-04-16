import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:news_app/main.dart';
import 'package:news_app/viewmodels/article_provider.dart';

void main() {
  testWidgets('App loads and shows HomeScreen', (WidgetTester tester) async {

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ArticleProvider(),
        child: MyApp(),
      ),
    );

    // Kiểm tra MaterialApp có render
    expect(find.byType(MaterialApp), findsOneWidget);

    // Kiểm tra HomeScreen có render
    expect(find.byType(Scaffold), findsOneWidget);
  });
}