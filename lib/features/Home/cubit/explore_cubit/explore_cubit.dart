import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/explore_repo/explore_repo.dart';
import 'explore_state.dart';


class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit() : super(ExploreInitial());

  final ExploreRepo exploreRepo = ExploreRepo();
  String selectedCategory = 'Travel';

  void fetchNews({String? query}) async {
    emit(ExploreLoading());
    final result = await exploreRepo.fetchExploreNews(
        category: selectedCategory,
        searchQuery: query
    );

    if (result != null) {
      emit(ExploreSuccess(result.articles ?? []));
    } else {
      emit(ExploreError("Something went wrong, please try again"));
    }
  }

  void updateCategory(String category) {
    selectedCategory = category;
    fetchNews();
  }
}