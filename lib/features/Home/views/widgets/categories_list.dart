import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../cubit/explore_cubit/explore_cubit.dart';


class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  final List<String> categories = const [
    'Travel', 'Technology', 'Business', 'Arts', 'Science'
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isSelected = context.watch<ExploreCubit>().selectedCategory == categories[index];
          return GestureDetector(
            onTap: () => context.read<ExploreCubit>().updateCategory(categories[index]),
            child: Container(
              margin: EdgeInsetsDirectional.only(end: 10.w),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xff2D5BD0) : Colors.grey[200],
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}