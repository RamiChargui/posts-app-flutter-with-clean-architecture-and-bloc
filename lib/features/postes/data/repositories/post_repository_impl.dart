import 'package:dartz/dartz.dart';
import 'package:shop_app/core/errors/exceptions.dart';
import 'package:shop_app/core/errors/failures.dart';
import 'package:shop_app/features/postes/data/models/post_model.dart';
import 'package:shop_app/features/postes/domain/entities/post.dart';
import 'package:shop_app/features/postes/domain/repositories/posts_repository.dart';

import '../../../../core/network/network_info.dart';
import '../datasources/post_local_data_source.dart';
import '../datasources/post_remote_data_source.dart';

typedef Future<Unit> DeleteOrUpdateOrAddPost();

class PostsRepositoryImpl implements PostsRepository{

  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  PostsRepositoryImpl({required this.remoteDataSource,required this.localDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, List<Post>>> getAllPosts() async{
    if(await networkInfo.isConnected){
      try {
        final remotePosts =  await remoteDataSource.getAllPosts();
        localDataSource.cachePosts(remotePosts);
        return Right(remotePosts);
      }on ServerException{
        return Left(ServerFailure());
      }
    }else{
      try {
        final localPosts = await localDataSource.getCachedPosts();
        return Right(localPosts);
      }on EmptyCacheException {
        return Left(EmptyCacheFailure());
      }

    }

  }

  @override
  Future<Either<Failure, Unit>> addPost(Post post) async{
    final PostModel postModel = PostModel( title: post.title, body: post.body);
    return await _getMessage(() {
      return remoteDataSource.addPost(postModel);
    });

  }

  @override
  Future<Either<Failure, Unit>> deletePost(int id) async{
    return await _getMessage(() {
      return remoteDataSource.deletePost(id);
    });
  }

  @override
  Future<Either<Failure, Unit>> updatePost(Post post) async{
    final PostModel postModel = PostModel(id: post.id, title: post.title, body: post.body);
    return await _getMessage(() {
      return remoteDataSource.updatePost(postModel);
    });
  }


  Future<Either<Failure, Unit>> _getMessage(DeleteOrUpdateOrAddPost deleteOrUpdateOrAddPost) async{
    if(await networkInfo.isConnected){
      try{
        await deleteOrUpdateOrAddPost();
        return Right(unit);
      }on ServerException {
        return Left(ServerFailure());
      }
    }else{
      return Left(OfflineFailure());
    }
  }


}