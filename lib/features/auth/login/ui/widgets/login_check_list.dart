import 'package:flutter/material.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/generated/l10n.dart';

class LoginCheckList extends StatelessWidget {
  const LoginCheckList({super.key});

  @override
  Widget build(BuildContext context) {
    ///final loginCubit = LoginCubit.get(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              /*ValueListenableBuilder(
                valueListenable: loginCubit.rememberMe,
                builder: (context, value, child) {
                  return Checkbox(
                    activeColor: AppColors.primaryColor,
                    value: value,
                    onChanged: (bool? value) {
                      if (value != null) {
                        loginCubit.changeRememberMe(value);
                        CacheHelper.setData(CacheConstants.rememberMe, true);
                      }
                    },
                    visualDensity: VisualDensity.compact,
                  );
                },
              ),*/
              Text(
                S.of(context).rememberMe,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: Dimensions.w300Light,
                  color: const Color.fromARGB(255, 84, 84, 84),
                  overflow: TextOverflow.visible,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => context.pushNamed(forgotPassPageRoute),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: context.queryWidth / 3),
            child: Text(
              S.of(context).forgotPasswordQuestion,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                fontWeight: Dimensions.w300Light,
                color: const Color.fromARGB(255, 84, 84, 84),
                overflow: TextOverflow.visible,
              ),
              softWrap: true,
            ),
          ),
        ),
      ],
    );
  }
}
