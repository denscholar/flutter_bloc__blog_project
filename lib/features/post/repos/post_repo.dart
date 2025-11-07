import 'dart:convert';

import 'package:block_post_api_call/features/post/models/post_data_ui_model.dart';
import 'package:http/http.dart' as http;

class PostsRepo {
  static Future<List<PostDataModel>> fetchPosts() async {
    var client = http.Client();
    List<PostDataModel> posts = [];

    try {
      var response = await client.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      List result = jsonDecode(response.body);
      for (var item in result) {
        PostDataModel post = PostDataModel.fromMap(
          item as Map<String, dynamic>,
        );
        posts.add(post);
      }
    } catch (e) {
      print('Error fetching posts: ${e.toString()}');
    } finally {
      client.close();
    }

    return posts;
  }
}
