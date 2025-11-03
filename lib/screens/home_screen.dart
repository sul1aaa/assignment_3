import 'package:flutter/material.dart';
import 'package:news_api/model/news.dart';
import 'package:news_api/screens/news_details_screen.dart';
import 'package:news_api/services/news_api.dart';
import 'package:news_api/widgets/new_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<News> news = [];

  @override
  void initState() {
    super.initState();
    fetchnews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            children: [
              Image.asset('assets/Vector.png', width: 99, height: 30),
              Spacer(),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.notifications_none, size: 34),
              ),
            ],
          ),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: news.length,
          itemBuilder: (context, index) {
            final newses = news[index];
            String firstNine = newses.publishedAt.substring(0, 10);
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 7,
              ),
              child: GestureDetector(
                child: news_card_widget(newses: newses, firstNine: firstNine),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          NewsDetailsScreen(news: newses, firstNine: firstNine),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> fetchnews() async {
    final response = await NewsApi.fetchnews();
    setState(() {
      news = response;
    });
  }
}
