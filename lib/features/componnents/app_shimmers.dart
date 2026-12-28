import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/features/componnents/search_bar.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../core/app_sized_box.dart';

class AppShimmer {
  // -------------------- CONFIG --------------------
  static const Duration duration = Duration(milliseconds: 1000);

  // -------------------- BASE --------------------
  static Widget wrapper({required Widget child}) {
    return Shimmer(
      period: duration,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.shimmerGradientColorStart,
          AppColors.shimmerGradientColorEnd,
        ],
      ),
      child: child,
    );
  }

  static Widget box({double? width, double? height, double radius = 10}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  static Widget placeholder({
    required double height,
    required double width,
    double radius = 8,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  // -------------------- SEARCH --------------------
  static Widget search() {
    return wrapper(
      child: AppSearchBar(
        controller: TextEditingController(),
        icon: AppAssets.addIcon,
        onTapIconButton: () {},
      ),
    );
  }

  // -------------------- GRID --------------------
  static Widget grid({int count = 2, double childAspectRatio = 0.85}) {
    return wrapper(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: count,
          childAspectRatio: childAspectRatio,
          crossAxisSpacing: 10,
          mainAxisSpacing: 15,
        ),
        padding: EdgeInsets.zero,
        itemCount: 10,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (_, _) => box(),
      ),
    );
  }

  // -------------------- SIMPLE GRID --------------------
  static Widget simpleGrid() {
    return wrapper(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: 10,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.4,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, _) => box(),
        ),
      ),
    );
  }

  // -------------------- SLIDER --------------------
  static Widget slider({
    double? width,
    double? height,
    double? viewportFraction,
  }) {
    return wrapper(
      child: CarouselSlider(
        options: CarouselOptions(
          height: height ?? 19.h,
          viewportFraction: viewportFraction ?? 0.8,
        ),
        items: List.generate(
          4,
          (_) => Container(
            width: width ?? 80.w,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }

  static Widget homeSlider({
    double? width,
    double? height,
    double? viewportFraction,
  }) {
    return wrapper(
      child: CarouselSlider(
        options: CarouselOptions(
          height: height ?? 15.h,
          viewportFraction: viewportFraction ?? 1,
        ),
        items: List.generate(
          4,
          (_) => Container(width: width ?? 100.w, color: Colors.grey),
        ),
      ),
    );
  }

  // -------------------- BRANDS SLIDER --------------------
  static Widget brandsSlider() {
    return wrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(width: double.infinity),
          placeholder(height: 2.h, width: 50.w),
          AppSizedBox.h07,
          placeholder(height: 2.h, width: 30.w),
          AppSizedBox.h2,
          CarouselSlider.builder(
            itemCount: 5,
            options: CarouselOptions(height: 15.h, viewportFraction: 0.3),
            itemBuilder: (_, _, _) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  children: [
                    Container(
                      height: 15.w,
                      width: 15.w,
                      decoration: const BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    AppSizedBox.h1,
                    placeholder(height: 1.5.h, width: 20.w),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // -------------------- OFFERS SLIDER --------------------
  static Widget offersSlider() {
    return wrapper(
      child: Column(
        children: [
          placeholder(height: 2.h, width: 30.w),
          AppSizedBox.h2,
          slider(viewportFraction: 0.72, height: 26.h),
        ],
      ),
    );
  }

  // -------------------- HORIZONTAL LIST --------------------
  static Widget horizontalList({
    double? width,
    double? height,
    double? listHeight,
    String? title,
  }) {
    return wrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) Text(title),
          SizedBox(
            height: listHeight ?? 20.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, _) =>
                  box(width: width ?? 45.w, height: height ?? 275),
              separatorBuilder: (_, _) => SizedBox(width: 5.w),
              itemCount: 5,
            ),
          ),
        ],
      ),
    );
  }

  // -------------------- VERTICAL LIST --------------------
  static Widget verticalList({double? width, double? height}) {
    return wrapper(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (_, _) =>
            box(width: width ?? double.infinity, height: height ?? 12.h),
        separatorBuilder: (_, _) => SizedBox(height: 2.h),
        itemCount: 10,
      ),
    );
  }

  // -------------------- BODY SHAPES --------------------
}
