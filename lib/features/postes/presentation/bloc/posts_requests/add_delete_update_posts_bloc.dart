import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:shop_app/core/strings/messges.dart';
import 'package:shop_app/features/postes/domain/entities/post.dart';
import 'package:shop_app/features/postes/domain/usecases/add_post.dart';
import 'package:shop_app/features/postes/domain/usecases/delete_post.dart';
import 'package:shop_app/features/postes/domain/usecases/update_post.dart';

import '../../../../../core/errors/failures.dart';
import '../../../../../core/strings/failures.dart';

part 'add_delete_update_posts_event.dart';
part 'add_delete_update_posts_state.dart';

class AddDeleteUpdatePostsBloc
    extends Bloc<AddDeleteUpdatePostsEvent, AddDeleteUpdatePostsState> {
  final AddPostUseCase addPost;
  final UpdatePostUseCase updatePost;
  final DeletePostUseCase deletePost;

  AddDeleteUpdatePostsBloc(
      {required this.addPost,
      required this.updatePost,
      required this.deletePost})
      : super(AddDeleteUpdatePostsInitial()) {
    on<AddDeleteUpdatePostsEvent>((event, emit) async {
      if (event is AddPostEvent) {
        emit(LoadingADUPostState());

        final failureOrSuccesMessage = await addPost(event.post);

        emit(_mapFailureOrSuccessMessageToState(
            failureOrSuccesMessage, ADD_SUCCES_MESSAGE));
      } else if (event is UpdatePostEvent) {
        emit(LoadingADUPostState());

        final failureOrSuccesMessage = await updatePost(event.post);

        emit(_mapFailureOrSuccessMessageToState(
            failureOrSuccesMessage, UPDATE_SUCCES_MESSAGE));
      } else if (event is DeletePostEvent) {
        emit(LoadingADUPostState());

        final failureOrSuccesMessage = await deletePost(event.postId);

        emit(_mapFailureOrSuccessMessageToState(
            failureOrSuccesMessage, DELETE_SUCCES_MESSAGE));
      }
    });
  }

  AddDeleteUpdatePostsState _mapFailureOrSuccessMessageToState(
      Either<Failure, Unit> either, String message) {
    return either.fold(
      (failure) => ErrorADUPostState(message: _mapFailureToMessage(failure)),
      (_) => SuccesADUPostState(message: message),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVRE_FAILURE_MESSAGE;
      case EmptyCacheFailure:
        return EMPTY_CACHE_FAILURE_MESSAGE;
      case OfflineFailure:
        return OFFLINE_FAILURE_MESSEGE;
      default:
        return "Unexpected failure, please try again later.";
    }
  }
}
