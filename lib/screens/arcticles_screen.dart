import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medics/widgets/relatedarticle_card.dart';
import 'package:medics/widgets/trending_article_card.dart';

class ArcticlesScreen extends StatefulWidget {
  const ArcticlesScreen({super.key});

  @override
  State<ArcticlesScreen> createState() => _ArcticlesScreenState();
}

class _ArcticlesScreenState extends State<ArcticlesScreen> {
  TextEditingController searchController = TextEditingController();

  final List<String> topics = [
    "Covid-19",
    "Diet",
    "Fitness",
    "Mental Health",
    "Heart Care",
    "Skin Care",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Arcticles",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(
                "assets/icons/3dot.svg",
                width: 4.w,
                height: 16.h,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.h.verticalSpace,
            Container(
              height: 50.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(29.r),
              ),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search articles, news...",
                  hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: SvgPicture.asset(
                      "assets/icons/search.svg",
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15.h),
                ),
              ),
            ),

            20.h.verticalSpace,

            Text(
              "Popular Articles",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),

            12.h.verticalSpace,

            SizedBox(
              height: 50.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: topics.length,
                separatorBuilder: (_, __) => SizedBox(width: 10.w),
                itemBuilder: (context, index) {
                  final topic = topics[index];
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF199A8E),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        topic,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            20.h.verticalSpace,

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Trending Articles",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "See all",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF199A8E),
                  ),
                ),
              ],
            ),
            5.h.verticalSpace,
            SizedBox(
              height: 219.h,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    TrendingArticleCard(
                      imagePath: "assets/images/article1.png",
                      topic: "Covid-19",
                      title: "What is Covid-19 and how to prevent it?",
                      date: "Jun 12, 2021",
                      readTime: "6 min read",
                    ),
                    SizedBox(width: 10.w),
                    TrendingArticleCard(
                      imagePath: "assets/images/article2.png",
                      topic: "Diet",
                      title: "10 Tips for a Healthy Diet",
                      date: "May 30, 2021",
                      readTime: "5 min read",
                    ),
                    SizedBox(width: 10.w),
                    TrendingArticleCard(
                      imagePath: "assets/images/article3.png",
                      topic: "Fitness",
                      title: "Daily Workouts for Beginners",
                      date: "Apr 18, 2021",
                      readTime: "7 min read",
                    ),
                    SizedBox(width: 10.w),
                    TrendingArticleCard(
                      imagePath: "assets/images/article4.png",
                      topic: "Mental Health",
                      title: "How to Reduce Stress in Daily Life",
                      date: "Mar 22, 2021",
                      readTime: "6 min read",
                    ),
                  ],
                ),
              ),
            ),

            20.h.verticalSpace,

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Related Articles",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "See all",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF199A8E),
                  ),
                ),
              ],
            ),
            5.h.verticalSpace,
            SizedBox(
              height: 200.h, // increased to accommodate spacing
              child: ListView.separated(
                itemCount: 4,
                separatorBuilder: (_, __) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  final articles = [
                    {
                      "imagePath": "assets/images/article1.png",
                      "title": "What is Covid-19 and how to prevent it?",
                      "date": "Jun 12, 2021",
                      "readTime": "6 min read",
                    },
                    {
                      "imagePath": "assets/images/article2.png",
                      "title": "10 Tips for a Healthy Diet",
                      "date": "May 30, 2021",
                      "readTime": "5 min read",
                    },
                    {
                      "imagePath": "assets/images/article3.png",
                      "title": "Daily Workouts for Beginners",
                      "date": "Apr 18, 2021",
                      "readTime": "7 min read",
                    },
                    {
                      "imagePath": "assets/images/article4.png",
                      "title": "How to Reduce Stress in Daily Life",
                      "date": "Mar 22, 2021",
                      "readTime": "6 min read",
                    },
                  ];

                  final article = articles[index];

                  return RelatedArticleCard(
                    imagePath: article["imagePath"]!,
                    title: article["title"]!,
                    date: article["date"]!,
                    readTime: article["readTime"]!,
                    onBookmarkTap: () {
                      // Handle bookmark tap
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
