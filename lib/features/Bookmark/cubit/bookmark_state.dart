
import '../../Home/data/model/top_headlines_response.dart';

abstract class BookmarkState {}
class BookmarkInitial extends BookmarkState {}
class BookmarkUpdated extends BookmarkState {
  final List<ArticlModel> bookmarks;
  BookmarkUpdated(this.bookmarks);
}