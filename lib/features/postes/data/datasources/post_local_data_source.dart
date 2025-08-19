import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_app/core/errors/exceptions.dart';
import 'package:shop_app/features/postes/data/models/post_model.dart';

abstract class LocalDataSource {
  Future<List<PostModel>> getCachedPosts();
  Future<Unit> cachePosts(List<PostModel> posts);
}

const CACHED_POSTS = "CACHED_POSTS";

class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<Unit> cachePosts(List<PostModel> posts) {
    List postModelsToJson =
        posts.map<Map<String, dynamic>>((post) => post.toJson()).toList();
    sharedPreferences.setString(CACHED_POSTS, json.encode(postModelsToJson));
    return Future.value(unit);
  }

  @override
  Future<List<PostModel>> getCachedPosts() {
    final jsonString = sharedPreferences.getString(CACHED_POSTS);
    if (jsonString != null) {
      List decodeJsonData = json.decode(jsonString);
      List<PostModel> jsonToPosts = decodeJsonData
          .map<PostModel>((jsonPost) => PostModel.fromJson(jsonPost))
          .toList();
      return Future.value(jsonToPosts);
    } else {
      throw EmptyCacheException();
    }
  }
}
