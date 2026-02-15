import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/story_model.dart';
import '../services/firestore_service.dart';
import 'story_screen.dart';
import '../widgets/story_tile.dart';

class StoryListScreen extends StatelessWidget {
  final CategoryModel category;

  const StoryListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: Text(category.name)),

      // 🔥 CHANGED HERE
      body: StreamBuilder<List<StoryModel>>(
        stream: firestoreService.getStories(category.id),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Stories Found"));
          }

          final stories = snapshot.data!;

          return ListView.builder(
            itemCount: stories.length,
            itemBuilder: (context, index) {
              final story = stories[index];

              return StoryTile(
                title: story.title,
                image: story.image,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryScreen(story: story),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
