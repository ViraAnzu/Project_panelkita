import 'package:flutter/foundation.dart';
import '../models/post.dart';
import '../controllers/post_controller.dart';

class PostProvider extends ChangeNotifier {
  final PostController controller;

  PostProvider({required this.controller});

  List<Post> _posts = [];
  bool _isLoading = false;

  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;

  Future<void> loadPosts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _posts = await controller.getPosts();
    } catch (_) {
      _posts = [];
    }
    _isLoading = false;
    notifyListeners();
  }
}
