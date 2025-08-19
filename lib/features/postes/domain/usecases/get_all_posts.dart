
import 'package:dartz/dartz.dart';
import 'package:shop_app/features/postes/domain/repositories/posts_repository.dart';

import '../../../../core/errors/failures.dart';
import '../entities/post.dart';

class GetAllPostsUseCase {
  final PostsRepository repository;

  GetAllPostsUseCase(this.repository);

  Future<Either<Failure, List<Post>>> call() async {
    return await repository.getAllPosts();
  }

}