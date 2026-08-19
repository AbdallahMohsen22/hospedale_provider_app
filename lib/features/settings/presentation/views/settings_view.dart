import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/cubits/language_cubit/language_cubit.dart';
import 'package:hospedale_provider_app/cubits/language_cubit/language_state.dart';
import 'package:hospedale_provider_app/features/settings/data/models/setting_option_model.dart';
import 'package:hospedale_provider_app/features/settings/presentation/widgets/settings_item.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView>
    with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    context.read<UserCubit>().loadUser();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        final categories = getSettingsCategories(context);
        return Scaffold(
          backgroundColor: context.customColors.surface,
          appBar: _buildAppBar(context),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                hGap16,
                ...categories.map(
                  (category) => _buildCategory(context, category),
                ),
                hGap100,
              ],
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: context.customColors.surface,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        context.tr.settings,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w800,
          color: context.customColors.textPrimary,
        ),
      ),
      /*actions: [
        Container(
          margin: EdgeInsets.only(right: 16.w),
          width: 32.r,
          height: 32.r,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Icon(Icons.search, color: AppColors.primaryColor, size: 18.sp),
          ),
        ),
      ],*/
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: context.customColors.border, height: 1),
      ),
    );
  }

  Widget _buildCategory(BuildContext context, SettingCategory category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
          child: Text(
            category.title,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textMuted,
              letterSpacing: 1,
            ),
          ),
        ),
        ...category.options.map(
          (option) => SettingsItem(
            title: option.title,
            subtitle: option.subtitle,
            icon: option.icon,
            onTap: option.onTap,
            trailing: option.trailing,
            iconColor: option.iconColor,
            textColor: option.textColor,
          ),
        ),
      ],
    );
  }
}
