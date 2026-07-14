import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_patient/bookings/data/models/get_orders_response_model.dart';
import 'package:qr_flutter/qr_flutter.dart';

class OrderItemWidget extends StatelessWidget {
  const OrderItemWidget({
    required this.order,
    required this.isCurrent,
    super.key,
  });

  final OrderData order;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: isCurrent
            ? AppColors.primaryColor.withValues(alpha: 0.15)
            : AppColors.grey.shade400.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${context.tr.address}\t${order.shippingAddress?.address ?? ""}",
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        fontWeight: FontWeight.w400,
                        color: isCurrent
                            ? AppColors.primaryColor
                            : AppColors.grey.shade400,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    hGap8,
                    Text(
                      "${context.tr.order_code}\t${order.orderNumber}",
                      style: CustomTextStyle.kTextStyleF10.copyWith(
                        fontWeight: FontWeight.w400,
                        color: isCurrent
                            ? AppColors.primaryColor
                            : AppColors.grey.shade400,
                      ),
                    ),
                    hGap8,
                    Text(
                      "${context.tr.grandTotal}\t${order.totalAmount}  ريال",
                      style: CustomTextStyle.kTextStyleF10.copyWith(
                        fontWeight: FontWeight.w400,
                        color: isCurrent
                            ? AppColors.primaryColor
                            : AppColors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
              wGap8,
              QrImageView(
                data: order.orderNumber ?? "",
                size: 70.sp,
              ),
            ],
          ),
          hGap15,
          SizedBox(
            height: 50.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                side: BorderSide(
                  color: isCurrent
                      ? AppColors.primaryColor
                      : AppColors.grey.shade400,
                ),
                backgroundColor: isCurrent
                    ? AppColors.primaryColor
                    : AppColors.grey.shade400,
              ),
              onPressed: () {
                if (order.id == null) {
                  // Show error message if order ID is null
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.tr.common_error),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                // Pass order ID as String argument for fetching order details
                context.pushNamed(
                  orderDetailsPageRoute,
                  arguments: order.id.toString(),
                );
              },
              child: Text(
                context.tr.order_details,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryWhite,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
