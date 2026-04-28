import '../../data/model/top_headlines_response.dart';

abstract class ExploreState {}

class ExploreInitial extends ExploreState {}

class ExploreLoading extends ExploreState {}

class ExploreSuccess extends ExploreState {
  final List<ArticlModel> articles;
  ExploreSuccess(this.articles);
}

class ExploreError extends ExploreState {
  final String message;
  ExploreError(this.message);
}