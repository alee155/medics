import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medics/widgets/product_card.dart';
import 'package:medics/widgets/sale_product_card.dart';

class PharmacyScreen extends StatefulWidget {
  const PharmacyScreen({super.key});

  @override
  State<PharmacyScreen> createState() => _PharmacyScreenState();
}

class _PharmacyScreenState extends State<PharmacyScreen> {
  TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> products = [
    {
      "name": "Panadol",
      "quantity": "20pcs",
      "price": "\$50.00",
      "image": "assets/images/Product1.png",
    },
    {
      "name": "Vitamin C",
      "quantity": "15pcs",
      "price": "\$30.00",
      "image": "assets/images/Product2.png",
    },
    {
      "name": "Ibuprofen",
      "quantity": "10pcs",
      "price": "\$40.00",
      "image": "assets/images/Product3.png",
    },
  ];

  final List<Map<String, String>> saleProducts = [
    {
      "name": "Aspirin",
      "quantity": "10pcs",
      "originalPrice": "\$60.00",
      "salePrice": "\$45.00",
      "image": "assets/images/Product4.png",
    },
    {
      "name": "Omega 3",
      "quantity": "15pcs",
      "originalPrice": "\$40.00",
      "salePrice": "\$30.00",
      "image": "assets/images/Product2.png",
    },
    {
      "name": "Cough Syrup",
      "quantity": "1 bottle",
      "originalPrice": "\$25.00",
      "salePrice": "\$18.00",
      "image": "assets/images/Product3.png",
    },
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
              "Pharmacy",
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(
                "assets/icons/Buy.svg",
                width: 18.w,
                height: 18.h,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search
            Container(
              height: 40.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(29.r),
              ),
              child: TextField(
                controller: searchController,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  hintText: "Search drugs, category...",
                  hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: SvgPicture.asset(
                      "assets/icons/Search.svg",
                      width: 18.w,
                      height: 18.h,
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 0.h),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // Banner
            Container(
              height: 135.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.r),
                image: const DecorationImage(
                  image: AssetImage("assets/images/banner2.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // Popular Products
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular Products",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "See all",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF199A8E),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 165.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    name: product["name"]!,
                    quantity: product["quantity"]!,
                    price: product["price"]!,
                    image: product["image"]!,
                  );
                },
              ),
            ),

            SizedBox(height: 20.h),

            // Products on Sale
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Products on Sale",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "See all",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF199A8E),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            SizedBox(
              height: 165.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: saleProducts.length,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  final product = saleProducts[index];
                  return SaleProductCard(
                    name: product["name"]!,
                    quantity: product["quantity"]!,
                    originalPrice: product["originalPrice"]!,
                    salePrice: product["salePrice"]!,
                    image: product["image"]!,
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
