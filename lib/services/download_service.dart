import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:hive/hive.dart';

class DownloadService {

  final Box box = Hive.box('downloaded_stories');

  Future<void> downloadStory({
    required String id,
    required String title,
    required String content,
    required String imageUrl,
    required String audioUrl,
  }) async {

    // 🔥 Download image
    final imageFile =
        await DefaultCacheManager().getSingleFile(imageUrl);

    // 🔥 Download audio
    final audioFile =
        await DefaultCacheManager().getSingleFile(audioUrl);

    // 🔥 Save locally in Hive
    await box.put(id, {
      'id': id,
      'title': title,
      'content': content,
      'imagePath': imageFile.path,
      'audioPath': audioFile.path,
    });
  }

  List getDownloadedStories() {
    return box.values.toList();
  }

  bool isDownloaded(String id) {
    return box.containsKey(id);
  }
}
