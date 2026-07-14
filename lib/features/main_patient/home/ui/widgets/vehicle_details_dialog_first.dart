import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/core/helpers/spacing.dart';
import 'package:hospedale_provider_app/core/service/location_service.dart';
import 'package:hospedale_provider_app/core/shared/widgets/custom_btn.dart';
import 'package:hospedale_provider_app/features/main_patient/home/data/models/service_request_data.dart';
import 'package:toastification/toastification.dart';

class VehicleDetailsDialogFirst extends StatefulWidget {

  const VehicleDetailsDialogFirst({super.key, this.previousData});
  final ServiceRequestData? previousData;

  @override
  State<VehicleDetailsDialogFirst> createState() =>
      _VehicleDetailsDialogFirstState();
}

class _VehicleDetailsDialogFirstState extends State<VehicleDetailsDialogFirst> {
  final TextEditingController _vehicleTypeController = TextEditingController();
  final TextEditingController _vehiclePlateController = TextEditingController();
  final LocationService _locationService = di<LocationService>();
  bool _isLoadingLocation = false;
  double? _locationLat;
  double? _locationLong;

  @override
  void dispose() {
    _vehicleTypeController.dispose();
    _vehiclePlateController.dispose();
    super.dispose();
  }

  Future<void> _getLocation() async {
    setState(() => _isLoadingLocation = true);
    try {
      final locationData = await _locationService.getLocation();
      if (mounted) {
        setState(() {
          _locationLat = locationData.latitude;
          _locationLong = locationData.longitude;
          _isLoadingLocation = false;
        });
        if (_locationLat != null && _locationLong != null) {
          context.defaultSnackBar(
            title: context.tr.common_success,
            description: 'تم تحديد الموقع بنجاح',
            type: ToastificationType.success,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingLocation = false);

        context.defaultSnackBar(
          title: context.tr.common_error,
          description: 'فشل في تحديد الموقع: $e',
          type: ToastificationType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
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
            hGap20,

            // Type of Vehicle
            Text(
              'نوع المركبة',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap8,
            CustomFormField(
              controller: _vehicleTypeController,
              stream: const Stream.empty(),
              onChanged: (value) {},
              label: 'نوع المركبة',
              keyboardType: TextInputType.text,
              nextAction: TextInputAction.next,
            ),
            hGap20,

            // Vehicle Plate
            Text(
              'لوحة المركبة',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.greyColor,
              ),
            ),
            hGap8,
            CustomFormField(
              controller: _vehiclePlateController,
              stream: const Stream.empty(),
              onChanged: (value) {},
              label: 'لوحة المركبة',
              keyboardType: TextInputType.text,
              nextAction: TextInputAction.done,
            ),

            hGap30,

            // Location Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isLoadingLocation ? null : _getLocation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
                label: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_isLoadingLocation)
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    else ...[
                      Text(
                        _locationLat != null && _locationLong != null
                            ? 'تم تحديد الموقع'
                            : 'تحديد الموقع',
                        style: CustomTextStyle.kTextStyleF14.copyWith(
                          color: AppColors.primaryWhite,
                        ),
                      ),
                      horizontalSpace(5),
                      SvgPicture.asset(
                        "assets/svgs/location.svg",
                        color: AppColors.primaryWhite,
                        width: 25.w,
                        height: 25.h,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            hGap20,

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
                      if (_vehicleTypeController.text.trim().isEmpty) {
                        context.defaultSnackBar(
                          title: context.tr.common_error,
                          description: 'يرجى إدخال نوع المركبة',
                          type: ToastificationType.error,
                        );
                        return;
                      }
                      if (_vehiclePlateController.text.trim().isEmpty) {
                        context.defaultSnackBar(
                          title: context.tr.common_error,
                          description: 'يرجى إدخال لوحة المركبة',
                          type: ToastificationType.error,
                        );
                        return;
                      }
                      if (_locationLat == null || _locationLong == null) {
                        context.defaultSnackBar(
                          title: context.tr.common_error,
                          description: 'يرجى تحديد الموقع اولا',
                          type: ToastificationType.error,
                        );
                        return;
                      }
                      final data = widget.previousData ?? ServiceRequestData()
                        ..vehicleType = _vehicleTypeController.text.trim()
                        ..vehiclePlate = _vehiclePlateController.text.trim()
                        ..locationLat = _locationLat
                        ..locationLong = _locationLong;
                      Navigator.pop(context, data);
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
