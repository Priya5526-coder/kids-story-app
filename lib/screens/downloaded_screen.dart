import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'offline_story_screen.dart';
import 'dart:io';

class DownloadedScreen extends StatelessWidget {
  const DownloadedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('downloaded_stories');
    final stories = box.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Downloaded Stories")),
      body: stories.isEmpty
          ? const Center(child: Text("No downloaded stories"))
          : ListView.builder(
              itemCount: stories.length,
              itemBuilder: (context, index) {
                final story = stories[index];

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(story['imagePath']),
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) =>
                                    const Icon(Icons.image_not_supported),
                          ),
                        ),

                        // 🟢 GREEN DOWNLOAD TICK
                        const Positioned(
                          right: -2,
                          bottom: -2,
                          child: Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    title: Text(
                      story['title'],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text("Downloaded"),
                    trailing:
                        const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              OfflineStoryScreen(story: story),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
