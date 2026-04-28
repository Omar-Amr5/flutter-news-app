import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Home/data/model/top_headlines_response.dart';
import 'bookmark_state.dart';


class BookmarkCubit extends Cubit<BookmarkState> {
  BookmarkCubit() : super(BookmarkInitial());

  List<ArticlModel> _bookmarks = [];

  void addBookmark(ArticlModel article) {
    if (!_bookmarks.contains(article)) {
      _bookmarks.add(article);
      emit(BookmarkUpdated(List.from(_bookmarks)));
    }
  }

  bool isBookmarked(ArticlModel article) {
    return _bookmarks.any((element) => element.title == article.title);
  }

  void removeBookmark(ArticlModel article) {
    _bookmarks.remove(article);
    emit(BookmarkUpdated(List.from(_bookmarks)));
  }
}