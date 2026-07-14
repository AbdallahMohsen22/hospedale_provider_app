import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CarouselServiceWidget extends StatefulWidget {
  const CarouselServiceWidget({super.key});

  @override
  State<CarouselServiceWidget> createState() => _CarouselServiceWidgetState();
}

class _CarouselServiceWidgetState extends State<CarouselServiceWidget> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: 1,
          options: CarouselOptions(
            height: 160.h,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            onPageChanged: (index, reason) {
              setState(() => activeIndex = index);
            },
          ),
          itemBuilder: (context, index, realIndex) {
            //final slider = sliders[index];
            //final imageUrl = slider.slider != null
            //    ? '${ApiConstants.imageUrl}${slider.slider}'
            //    : '';

            return const SizedBox.shrink();
          },
        ),
        SizedBox(height: 12.h),
        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: 1,
          effect: ExpandingDotsEffect(
            dotHeight: 8.h,
            dotWidth: 16.w,
            activeDotColor: AppColors.primaryColor,
            dotColor: AppColors.greyColor.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }
}
