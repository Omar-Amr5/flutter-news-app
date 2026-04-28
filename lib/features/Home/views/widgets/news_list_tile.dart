import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/model/top_headlines_response.dart';

class NewsListTile extends StatelessWidget {
  final ArticlModel article;
  const NewsListTile({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title ?? 'No Title',
                    maxLines: 2,
                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, overflow: TextOverflow.ellipsis),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      const Icon(Icons.person, size: 14, color: Colors.grey),
                      SizedBox(width: 4.w),
                      Expanded(child: Text(article.author ?? 'Unknown', style: const TextStyle(color: Colors.grey), overflow: TextOverflow.ellipsis)),
                      Text(" • ${article.publishedAt?.split('T')[0] ?? ''}", style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 16.w),
            Container(
              width: 100.w,
              height: 80.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                image: DecorationImage(
                  image: NetworkImage(article.urlToImage ?? 'https://via.placeholder.com/150'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}