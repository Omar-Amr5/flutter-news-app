import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../Bookmark/cubit/bookmark_cubit.dart';
import '../../Bookmark/cubit/bookmark_state.dart';
import '../data/model/top_headlines_response.dart';


class NewsDetailsView extends StatelessWidget {
  final ArticlModel article;
  const NewsDetailsView({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 450.h,
            child: Image.network(
              article.urlToImage ?? 'https://via.placeholder.com/400',
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 380.h),
                  Container(
                    width: double.infinity,
                    padding: REdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40.r),
                        topRight: Radius.circular(40.r),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.arrow_back),
                            ),
                            Row(
                              children: [
                                BlocBuilder<BookmarkCubit, BookmarkState>(
                                  builder: (context, state) {
                                    bool isBookmarked = context.read<BookmarkCubit>().isBookmarked(article);
                                    return IconButton(
                                      onPressed: () {
                                        if (isBookmarked) {
                                          context.read<BookmarkCubit>().removeBookmark(article);
                                        } else {
                                          context.read<BookmarkCubit>().addBookmark(article);
                                        }
                                      },
                                      icon: Icon(
                                        isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                                        color: Colors.black,
                                      ),
                                    );
                                  },
                                ),
                                IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          article.title ?? '',
                          style: TextStyle(
                            fontSize: 28.sp,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 15.r,
                              backgroundImage: const NetworkImage('https://via.placeholder.com/150'),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              "${article.author ?? 'Unknown'} • ${article.publishedAt?.split('T')[0] ?? ''}",
                              style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.h),
                        Text(
                          article.content ?? article.description ?? 'No Content Available',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black87,
                            height: 1.8,
                          ),
                        ),
                        SizedBox(height: 100.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}