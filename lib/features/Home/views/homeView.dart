import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/features/Home/views/widgets/most_popular_item.dart';
import 'package:newsapp/features/Home/views/widgets/slider_item_builder.dart';

import '../../../core/widgets/custom_carousal_slider.dart';
import '../cubit/home_cubit/home_cubit.dart';
import '../cubit/home_cubit/home_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..fetchTopHeadlines(),
      child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeTopHeadlinesLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HomeTopHeadlinesErrorState) {
              return Center(
                child: Text('Error occurred while fetching data',
                    style: TextStyle(fontSize: 18.sp)),
              );
            }

            if (HomeCubit.get(context).newsResponse != null) {
              var articles = HomeCubit.get(context).newsResponse!.articles!;

              return SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 24.h,),
                    Padding(
                        padding: REdgeInsets.symmetric(horizontal: 32),
                        child: CustomCarousalSlider(
                          items: List.generate(articles.length, (index) => SliderItemBuilder(
                              title: articles[index].title ?? 'No Title',
                              author: articles[index].author ?? 'Unknown Author',
                              imageUrl: articles[index].urlToImage ?? 'https://via.placeholder.com/150'
                          )),
                          onPageChanged: HomeCubit.get(context).onIndexChanged,
                        )
                    ),
                    DotsIndicator(
                      dotsCount: articles.length,
                      position: HomeCubit.get(context).currentIndex.toDouble(),
                      decorator: DotsDecorator(
                        color: Colors.black87,
                        activeColor: Colors.redAccent,
                      ),
                    ),
                    SizedBox(height: 16.h,),
                    Padding(
                      padding: REdgeInsets.symmetric(horizontal: 32),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text('Most Popular', style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w600,
                            ),),
                          ),
                          TextButton(onPressed: (){}, child: Text('See More',style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff2D5BD0)
                          ),)),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h,),
                    SizedBox(
                        height: 330.h,
                        child: ListView.builder(
                            padding: REdgeInsets.symmetric(horizontal: 32),
                            scrollDirection: Axis.horizontal,
                            itemCount: articles.length,
                            itemBuilder: (context, index) => MostPopularItem(
                                title: articles[index].title ?? 'No Title',
                                description: articles[index].description ?? 'No Description',
                                imageUrl: articles[index].urlToImage ?? 'https://via.placeholder.com/150'
                            ))
                    ),
                    SizedBox(height: 24.h,),
                  ],
                ),
              );
            }

            return const SizedBox();
          }
      ),
    );
  }
}