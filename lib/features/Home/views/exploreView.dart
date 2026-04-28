import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'widgets/categories_list.dart';
import 'widgets/news_list_tile.dart';
import 'widgets/featured_news_card.dart';
import '../cubit/explore_cubit/explore_cubit.dart';
import '../cubit/explore_cubit/explore_state.dart';
import 'news_details_view.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExploreCubit()..fetchNews(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            'Explore',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {
              },
            ),
          ],
        ),
        body: BlocBuilder<ExploreCubit, ExploreState>(
          builder: (context, state) {
            if (state is ExploreLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ExploreSuccess) {
              var articles = state.articles;
              if (articles.isEmpty) return const Center(child: Text('No News Found'));

              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: REdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16.h),
                          const CategoriesList(),
                          SizedBox(height: 24.h),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NewsDetailsView(article: articles[0]),
                                ),
                              );
                            },
                            child: FeaturedNewsCard(article: articles[0]),
                          ),
                          SizedBox(height: 24.h),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: REdgeInsets.symmetric(horizontal: 24),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          if (index + 1 < articles.length) {
                            var currentArticle = articles[index + 1];
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => NewsDetailsView(article: currentArticle),
                                  ),
                                );
                              },
                              child: NewsListTile(article: currentArticle),
                            );
                          }
                          return null;
                        },
                        childCount: articles.length - 1,
                      ),
                    ),
                  ),
                ],
              );
            }

            if (state is ExploreError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}