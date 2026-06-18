import 'package:flutter/material.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Berita')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 10,
        itemBuilder: (_, index) {
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.article)),
              title: Text('Berita ${index + 1}'),
              subtitle: const Text('Isi berita terbaru...'),
            ),
          );
        },
      ),
    );
  }
}
