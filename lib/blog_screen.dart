import 'package:flutter/material.dart';

class BlogScreen extends StatelessWidget {
  const BlogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = ['How to Brew Perfect Coffee'];
    return Scaffold(
      appBar: AppBar(title: const Text('Blog')),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (ctx, index) => ListTile(title: Text(posts[index])),
      ),
    );
  }
}