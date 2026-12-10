import 'package:flutter_bloc/flutter_bloc.dart';
import 'post_event.dart';
import 'post_state.dart';
import 'package:api_new/api_service.dart';

class PostBloc extends Bloc <PostEvent,PostState>{
  PostBloc(): super(PostInitial()){
    on<FetchPosts>((event, emit) async{
        emit(PostLoading());
        try{
        final posts = await fetchPosts();
        emit(PostLoaded(posts: posts));
        }catch(e){
          emit(PostError(message : e.toString()));
        }
    });
  }
}