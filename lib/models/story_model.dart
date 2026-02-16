class StoryModel {
  final String id;
  final String title;
  final String image;
  final String content;
  final String audioUrl;
  final bool isHidden;

  StoryModel({
    required this.id,
    required this.title,
    required this.image,
    required this.content,
    required this.audioUrl,
    required this.isHidden,
  });

  factory StoryModel.fromMap(Map<String, dynamic> map, String id) {
    return StoryModel(
      id: id,
      title: map['title'],
      image: map['image'],
      content: map['content'],
      audioUrl: map['audio'] ?? '',
      isHidden: map['hide'] ?? false, //default false
    );
  }
}
