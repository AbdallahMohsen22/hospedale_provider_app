import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/extensions/localization_extension.dart';
import 'package:hospedale_provider_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:hospedale_provider_app/core/shared/widgets/gaps.dart';
import 'package:hospedale_provider_app/core/theme/app_colors.dart';
import 'package:hospedale_provider_app/core/theme/app_text_styles.dart';
import 'package:hospedale_provider_app/core/utils/dimensions.dart';

class AboutAppView extends StatelessWidget {
  const AboutAppView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const CustomSliverAppBar(),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        context.tr.about_app,
                        style: CustomTextStyle.kTextStyleF16.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    hGap35,
                    /*BlocBuilder<AboutCubit, AboutState>(
                      builder: (context, state) {
                        if (state is AboutLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is AboutLoaded) {
                          final localeCode = Localizations.localeOf(
                            context,
                          ).languageCode;
                          final isArabic = localeCode == 'ar';
                          final description = isArabic
                              ? state.aboutData.descriptionAr
                              : state.aboutData.descriptionEn;

                          return Text(
                            description ?? '',
                            textAlign: TextAlign.start,
                            style: CustomTextStyle.kTextStyleF14.copyWith(),
                          );
                        } else if (state is AboutError) {
                          return Text(
                            state.message,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: AppColors.errorColor,
                            ),
                          );
                        }
                        // Initial state
                        return const SizedBox.shrink();
                      },
                    ),*/
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
