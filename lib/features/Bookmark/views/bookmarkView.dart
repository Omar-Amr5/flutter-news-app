import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cubit/bookmark_cubit.dart';
import '../cubit/bookmark_state.dart';
import 'widgets/bookmark_item.dart';

class BookmarkView extends StatelessWidget {
  const BookmarkView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Bookmark', style: TextStyle(color: Colors.black, fontSize: 24.sp, fontWeight: FontWeight.bold)),
      ),
      body: BlocBuilder<BookmarkCubit, BookmarkState>(
        builder: (context, state) {
          if (state is BookmarkUpdated && state.bookmarks.isNotEmpty) {
            return ListView.builder(
              padding: REdgeInsets.all(24),
              itemCount: state.bookmarks.length,
              itemBuilder: (context, index) => BookmarkItem(article: state.bookmarks[index]),
            );
          }
          return const Center(child: Text('No Bookmarks Yet'));
        },
      ),
    );
  }
}