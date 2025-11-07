import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:block_post_api_call/features/post/models/post_data_ui_model.dart';
import 'package:block_post_api_call/features/post/repos/post_repo.dart';
import 'package:flutter/material.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  PostsBloc() : super(PostsInitial()) {
    on<PostsInitialFetchEvent>(postsInitialFetchEvent);
  }

  FutureOr<void> postsInitialFetchEvent(
    PostsInitialFetchEvent event,
    Emitter<PostsState> emit,
  ) async {
    emit(PostFetchingLoadingState());
    List<PostDataModel> posts = await PostsRepo.fetchPosts();
    emit(PostsFetchingSuccessfulState(posts: posts));
  }
}
