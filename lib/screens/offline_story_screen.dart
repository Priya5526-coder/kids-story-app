import 'dart:io';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class OfflineStoryScreen extends StatefulWidget {
  final Map story;

  const OfflineStoryScreen({
    super.key,
    required this.story,
  });

  @override
  State<OfflineStoryScreen> createState() =>
      _OfflineStoryScreenState();
}

class _OfflineStoryScreenState extends State<OfflineStoryScreen> {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;

  Future<void> toggle() async {
    final audioPath = widget.story['audioPath'];

    if (audioPath == null || audioPath.isEmpty) return;

    if (isPlaying) {
      await _player.pause();
    } else {
      await _player.play(DeviceFileSource(audioPath));
    }

    setState(() => isPlaying = !isPlaying);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = widget.story['imagePath'];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.story['title']),
        actions: [
          // ✅ DOWNLOADED INDICATOR
          const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(Icons.check_circle, color: Colors.green),
          ),

          if (widget.story['audioPath'] != null &&
              widget.story['audioPath'].toString().isNotEmpty)
            IconButton(
              icon: Icon(
                isPlaying ? Icons.pause : Icons.play_arrow,
              ),
              onPressed: toggle,
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔥 LOCAL IMAGE
            Stack(
              children: [
                if (imagePath != null && File(imagePath).existsSync())
                  Image.file(
                    File(imagePath),
                    width: double.infinity,
                    height: 220,
                    fit: BoxFit.cover,
                  )
                else
                  const SizedBox(
                    height: 220,
                    child: Center(
                      child: Icon(Icons.image_not_supported, size: 50),
                    ),
                  ),

                // 🟢 DOWNLOADED BADGE
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Downloaded",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                widget.story['content'],
                style: const TextStyle(fontSize: 18, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
