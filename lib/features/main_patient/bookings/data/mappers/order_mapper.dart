// import 'package:hospedale_provider_app/features/main_patient/orders/data/models/get_orders_response_model.dart';
// import 'package:hospedale_provider_app/features/main_patient/orders/data/order_model.dart';
//
// extension OrderDataMapper on OrderData {
//   OrderModel toOrderModel({required bool isCurrent}) {
//     // Build address string from shipping address
//     String address = '';
//     if (shippingAddress != null) {
//       final addr = shippingAddress!;
//       final parts = <String>[];
//       if (addr.address != null && addr.address!.isNotEmpty) {
//         parts.add(addr.address!);
//       }
//       if (addr.buildingNumber != null && addr.buildingNumber!.isNotEmpty) {
//         parts.add('مبنى ${addr.buildingNumber}');
//       }
//       if (addr.flotNumber != null && addr.flotNumber!.isNotEmpty) {
//         parts.add('شقة ${addr.flotNumber}');
//       }
//       if (addr.city != null && addr.city!.isNotEmpty) {
//         parts.add(addr.city!);
//       }
//       address = parts.join('، ');
//       if (address.isEmpty) {
//         address = 'لا يوجد عنوان';
//       }
//     } else {
//       address = 'لا يوجد عنوان';
//     }
//
//     // Use order number as QR data
//     final qrData = orderNumber ?? id?.toString() ?? '';
//
//     return OrderModel(
//       id: id?.toString() ?? '',
//       address: address,
//       orderCode: orderNumber ?? '#${id ?? ''}',
//       qrData: qrData,
//       isCurrent: isCurrent,
//       quantity: products?.length ?? 0,
//     );
//   }
// }
//
