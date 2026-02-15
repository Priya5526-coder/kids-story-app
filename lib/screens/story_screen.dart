import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/story_model.dart';
import '../widgets/audio_player_button.dart';
import '../services/download_service.dart';

class StoryScreen extends StatefulWidget {
  final StoryModel story;

  const StoryScreen({
    super.key,
    required this.story,
  });

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  final DownloadService downloadService = DownloadService();

  Map? downloadedStory;

  @override
  void initState() {
    super.initState();
    _loadDownloaded();
  }

  void _loadDownloaded() {
    final box = Hive.box('downloaded_stories');
    downloadedStory = box.get(widget.story.id);
  }

  Future<void> _downloadStory() async {
    try {
      await downloadService.downloadStory(
        id: widget.story.id,
        title: widget.story.title,
        content: widget.story.content,
        imageUrl: widget.story.image,
        audioUrl: widget.story.audioUrl ?? '',
      );

      _loadDownloaded();
      setState(() {});

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Story Downloaded Successfully")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Download Failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.story.title),
        actions: [
          AudioPlayerButton(
            audioUrl: widget.story.audioUrl,
            localAudioPath: downloadedStory?['audioPath'],
          ),

          IconButton(
            icon: Icon(
              downloadedStory != null
                  ? Icons.check_circle
                  : Icons.download,
              color: downloadedStory != null ? Colors.green : null,
            ),
            onPressed: downloadedStory != null ? null : _downloadStory,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: widget.story.image,
              width: double.infinity,
              height: 220,
              fit: BoxFit.contain,
              placeholder: (context, url) => const SizedBox(
                height: 220,
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => const SizedBox(
                height: 220,
                child: Center(
                  child: Icon(Icons.image_not_supported, size: 50),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                widget.story.content,
                style: const TextStyle(fontSize: 18, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
