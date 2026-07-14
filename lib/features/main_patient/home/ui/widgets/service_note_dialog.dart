import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/helpers/spacing.dart';
import 'package:hospedale_provider_app/core/shared/widgets/custom_btn.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_request_data.dart';
import 'package:toastification/toastification.dart';

class ServiceNotesDialog extends StatefulWidget {
  const ServiceNotesDialog({super.key});

  @override
  State<ServiceNotesDialog> createState() => _ServiceNotesDialogState();
}

class _ServiceNotesDialogState extends State<ServiceNotesDialog> {
  final TextEditingController _serviceNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _serviceNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'حدد بيانات مركبتك',
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w700,
                fontSize: Dimensions.f16,
              ),
            ),
            hGap15,

            // Subtitle - Service Name
            Text(
              'اكتب الخدمة المطلوبة',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap10,

            // Service Name Input Field
            CustomFormField(
              controller: _serviceNameController,
              stream: const Stream.empty(),
              onChanged: (value) {},
              label: 'اسم الخدمة',
              keyboardType: TextInputType.text,
              nextAction: TextInputAction.next,
            ),
            hGap20,

            // Description Label
            Text(
              'الوصف',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap10,

            // Description Input Field
            CustomFormField(
              maxLines: 5,
              controller: _descriptionController,
              stream: const Stream.empty(),
              onChanged: (value) {},
              label: 'الوصف',
              keyboardType: TextInputType.text,
              nextAction: TextInputAction.done,
            ),
            hGap30,

            // Action Buttons Row
            Row(
              children: [
                Expanded(
                  child: CustomBtn(
                    label: 'تأكيد',
                    textStyle: CustomTextStyle.kTextStyleF14.copyWith(
                      color: AppColors.primaryWhite,
                    ),
                    onPressed: () {
                      if (_serviceNameController.text.trim().isEmpty) {
                        context.defaultSnackBar(
                          title: context.tr.common_error,
                          description: 'يرجى إدخال الخدمة المطلوبة',
                          type: ToastificationType.error,
                        );
                        return;
                      }
                      if (_descriptionController.text.trim().isEmpty) {
                        context.defaultSnackBar(
                          title: context.tr.common_error,
                          description: 'يرجى إدخال الوصف',
                          type: ToastificationType.error,
                        );
                        return;
                      }
                      Navigator.pop(
                        context,
                        ServiceRequestData(
                          serviceName: _serviceNameController.text.trim(),
                          description: _descriptionController.text.trim(),
                        ),
                      );
                    },
                  ),
                ),

                horizontalSpace(16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: Text(
                      'الغاء',
                      style: CustomTextStyle.kBtnTextStyle,
                      // textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
