part of 'add_delete_update_posts_bloc.dart';

sealed class AddDeleteUpdatePostsState extends Equatable {
  const AddDeleteUpdatePostsState();

  @override
  List<Object> get props => [];
}

final class AddDeleteUpdatePostsInitial extends AddDeleteUpdatePostsState {}

class LoadingADUPostState extends AddDeleteUpdatePostsState {}

class ErrorADUPostState extends AddDeleteUpdatePostsState {
  final String message;

  ErrorADUPostState({required this.message});

  @override
  List<Object> get props => [message];
}

class SuccesADUPostState extends AddDeleteUpdatePostsState {
  final String message;

  SuccesADUPostState({required this.message});

  @override
  List<Object> get props => [message];
}
