import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category_model.dart';
import '../models/story_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 🔥 Real-time Categories
  Stream<List<CategoryModel>> getCategories() {
    return _db
        .collection('categories')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return CategoryModel.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  // 🔥 Real-time Stories inside Category
  Stream<List<StoryModel>> getStories(String categoryId) {
    return _db
        .collection('categories')
        .doc(categoryId)
        .collection('stories')
        .where('hide', isEqualTo: false) // 🔥 IMPORTANT       
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return StoryModel.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }
}
