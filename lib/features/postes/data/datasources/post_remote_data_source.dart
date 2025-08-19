import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:shop_app/core/errors/exceptions.dart';
import 'package:shop_app/features/postes/data/models/post_model.dart';
import 'package:http/http.dart' as http;

abstract class RemoteDataSource {
  Future<List<PostModel>> getAllPosts();
  Future<Unit> deletePost(int id);
  Future<Unit> updatePost(PostModel post);
  Future<Unit> addPost(PostModel post);
}

const BASE_URL = "https://jsonplaceholder.typicode.com";

class RemoteDataSourceImpl implements RemoteDataSource {
  final http.Client client;

  RemoteDataSourceImpl({required this.client});
  @override
  Future<Unit> addPost(PostModel post) async {
    final body = {
      "title": post.title,
      "body": post.body,
    };

    final response = await client.post(Uri.parse("$BASE_URL/posts"), body: body);
    if (response.statusCode == 201) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> deletePost(int id) async {
    final response = await client.delete(
      Uri.parse("$BASE_URL/posts/${id.toString()}"),
      headers: {"Content-type": "application/json"},
    );
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<PostModel>> getAllPosts() async {
    final response = await client.get(
      Uri.parse("$BASE_URL/posts"),
      headers: {"Content-type": "application/json"},
    );

    if (response.statusCode == 200) {
      final List decodeJson = json.decode(response.body) as List;
      final List<PostModel> psots = decodeJson
          .map<PostModel>((jsonPostModel) => PostModel.fromJson(jsonPostModel))
          .toList();
      return psots;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> updatePost(PostModel post) async {
    final id = post.id.toString;
    final body = {
      "title": post.title,
      "body": post.body,
    };

    final response =
        await client.patch(Uri.parse("$BASE_URL/posts/$id"), body: body);
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }
}
