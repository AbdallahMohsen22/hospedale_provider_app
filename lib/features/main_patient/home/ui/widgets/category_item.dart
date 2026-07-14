import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/theme/app_colors.dart';
import 'package:hospedale_provider_app/core/theme/app_text_styles.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/category_model.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/get_service_categories_response_model.dart';
import 'package:hospedale_provider_app/generated/assets.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    this.category,
    this.serviceCategory,
    super.key,
  }) : assert(
         category != null || serviceCategory != null,
         'Either category or serviceCategory must be provided',
       );

  final CategoryModel? category;
  final ServiceCategory? serviceCategory;

  String _getName(BuildContext context) {
    if (category != null) return category!.name;
    if (serviceCategory != null) {
      final locale = Localizations.localeOf(context);
      return locale.languageCode == 'ar'
          ? (serviceCategory!.nameAr ?? '')
          : (serviceCategory!.nameEn ?? '');
    }
    return '';
  }

  String get _image {
    if (category != null) return category!.image;
    // Use placeholder image for service categories until backend returns images
    return Assets.imagesPlaceholder;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.greyColor.withValues(alpha: 0.1),
          width: 1.w,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            _image,
            width: double.infinity,
            height: 80.w,
            fit: BoxFit.fill,
          ),
          SizedBox(height: 30.h),
          Text(
            _getName(context),
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
