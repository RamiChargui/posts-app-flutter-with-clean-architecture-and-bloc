import 'package:dartz/dartz.dart';
import 'package:shop_app/features/postes/domain/entities/post.dart';
import 'package:shop_app/features/postes/domain/repositories/posts_repository.dart';

import '../../../../core/errors/failures.dart';

class UpdatePostUseCase {
  final PostsRepository repository;

  UpdatePostUseCase(this.repository);

  Future<Either<Failure, Unit>> call(Post post) async {
    return await repository.updatePost(post);
  }
}