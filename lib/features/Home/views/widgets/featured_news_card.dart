import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/model/top_headlines_response.dart';


class FeaturedNewsCard extends StatelessWidget {
  final ArticlModel article;
  const FeaturedNewsCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.network(
              article.urlToImage ?? 'https://via.placeholder.com/400x200',
              height: 220.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            article.title ?? '',
            maxLines: 2,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              CircleAvatar(
                radius: 14.r,
                backgroundColor: Colors.blue[100],
                child: const Icon(Icons.person, size: 16),
              ),
              SizedBox(width: 8.w),
              Text(
                article.author ?? 'Unknown Author',
                style: TextStyle(color: Colors.black54, fontSize: 14.sp),
              ),
              const Spacer(),
              Text(
                article.publishedAt?.split('T')[0] ?? '',
                style: TextStyle(color: Colors.grey, fontSize: 13.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }
}