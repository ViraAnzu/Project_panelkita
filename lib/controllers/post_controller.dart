import '../models/post.dart';
import '../services/api_service.dart';

class PostController {
  final ApiService apiService;

  PostController({required this.apiService});

  Future<List<Post>> getPosts() async {
    return apiService.fetchPosts();
  }
}
