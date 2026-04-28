import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/top_headlines_response.dart';
import '../../data/repo/home_repo/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState>{
  HomeCubit() : super(HomeInitialState());
  static HomeCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  void onIndexChanged(int newIndex){
    currentIndex = newIndex;
    emit(HomeSliderChangedState());
  }
  NewsResponseModel? newsResponse;
  HomeRepo homeRepo = HomeRepo();
  void fetchTopHeadlines()async
  {
    emit(HomeTopHeadlinesLoadingState());
    var reponse = await homeRepo.fetchTopHeadlines();
    if(reponse == null){
      emit(HomeTopHeadlinesErrorState());
    }
    else{
      newsResponse = reponse;
      emit(HomeTopHeadlinesSuccessState());
    }

  }

}