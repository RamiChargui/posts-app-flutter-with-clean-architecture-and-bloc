import 'package:dartz/dartz.dart';
import 'package:shop_app/features/postes/domain/repositories/posts_repository.dart';

import '../../../../core/errors/failures.dart';
import '../entities/post.dart';

class AddPostUseCase {
  final PostsRepository repository;

  AddPostUseCase(this.repository);

  Future<Either<Failure, Unit>> call(Post post) async {
    return await repository.addPost(post);
  }

}