// import 'dart:io';
// import 'package:curfox/infrastructure/models/data/order.dart';
// import 'package:curfox/infrastructure/services/apiService.dart';
// import 'package:curfox/infrastructure/models/data/orderReview.dart';

// class OrderService {
//   static String _orderPath = "/admin/order";
//   static String _riderOrderPath = "/rider/order";

//   static Future<dynamic> fetchOrders(filterQuery,
//       {page = 1,
//       perPage = 10,
//       noPagination = false,
//       riderOrderSortEnabled = false}) async {
//     return await ApiService.get(
//         '$_riderOrderPath?$filterQuery&page=$page&paginate=$perPage&sort=${riderOrderSortEnabled == true ? 'rider_sort_index' : '-id'}${noPagination ? '&noPagination' : ''}',
//         200);
//   }

//   static Future<Order> fetchOrderByID(String orderID) async {
//     final response = await ApiService.get('$_riderOrderPath/$orderID', 200);
//     try {
//       return Order.fromJson(response["data"]);
//     } catch (e) {
//       return response;
//     }
//   }

//   static Future<dynamic> fetchQR(String orderID) async {
//     final response = await ApiService.get('/checkout/payhere/qr/$orderID', 200);
//     try {
//       return response["qr_code"];
//     } catch (e) {
//       return response;
//     }
//   }

//   static Future<String?> updateStatus(List<String> waybillNumbers,
//       String statusKey, dynamic otherDetails) async {
//     try {
//       Map payload = {

//         "waybill_numbers": waybillNumbers,
//         "status_key": statusKey,
//         "other_details": otherDetails
//       };
//       return await ApiService.post('$_orderPath/status-update', 202, payload,
//           onSuccess: () => 'Success');
//     } catch (e){

//     }

//   }

//   static Future<String?> deliverOrder(List<String> waybillNumbers,
//       String statusKey, dynamic otherDetails, File signature) async {
//     try{
//       Map payload = {
//         'status_key': statusKey,
//         'other_details[receiver_name]': otherDetails['receiver_name'],
//         'other_details[receiver_id]': otherDetails['receiver_id'],
//         'other_details[weight]': otherDetails['weight'],
//         'waybill_numbers[]': waybillNumbers[0]
//       };
//       return await ApiService.post('$_orderPath/status-update', 202, payload,
//           onSuccess: () => 'Success', formData: true, file: signature);
//     } catch (e){

//     }

//   }

//   static Future<List<OrderRemark>> getRemarks(String orderID) async {
//     final response = await ApiService.get('$_orderPath/$orderID/remark', 200);
//     try {
//       List data = response["data"];
//       return data.map((data) => OrderRemark.fromJson(data)).toList();
//     } catch (e) {
//       return response;
//     }
//   }

//   static Future<dynamic> markRemarkAsRead(String orderId) async {
//     return await ApiService.post(
//         '$_orderPath/$orderId/remark/mark-as-read', 200, {});
//   }

//   static Future<String?> addRemark(
//       String orderID, String remark, List<String> selectedTags) async {
//     Map payload = {'remark': remark, 'tags': selectedTags};
//     return await ApiService.post('$_orderPath/$orderID/remark', 201, payload,
//         onSuccess: () => 'Success');
//   }

//   static Future<dynamic> fetchOrderSummary() async {
//     print("🚀 Fetching order summary for tenant: ${ApiConfig.tenant}");
//     print("🌐 API URL: ${ApiConfig.baseUrl}$_riderOrderPath/summary");
//     final response = await ApiService.get('$_riderOrderPath/summary', 200);
//     print("📥 Order summary response: $response");
//     try {
//       return response["data"];
//     } catch (e) {
//       print("❌ Error parsing order summary: $e");
//       return response;
//     }
//   }

//   static Future<String?> updateRiderSortIndex(
//       int orderId, int oldIndex, int newIndex) async {
//     Map payload = {"old_index": oldIndex, "new_index": newIndex};
//     return await ApiService.put(
//         '$_riderOrderPath/$orderId/sort-index', 200, payload,
//         onSuccess: () => 'Success');
//   }

//   static Future<String?> resetRiderSortIndex() async {
//     return await ApiService.post('$_riderOrderPath/sort-index/reset', 200, {},
//         onSuccess: () => 'Success');
//   }
// }



// import 'dart:io';
// import 'package:curfox/infrastructure/models/data/order.dart';
// import 'package:curfox/infrastructure/models/data/orderReview.dart';
// import 'package:curfox/infrastructure/services/apiService.dart';
// import 'package:curfox/infrastructure/services/apiConfig.dart';


// class OrderService {
//   static String _orderPath = "/admin/order";
//   static String _riderOrderPath = "/rider/order";


//   /// Fetch paginated orders with optional filters
//   static Future<dynamic> fetchOrders(
//     filterQuery, {
//     page = 1,
//     perPage = 10,
//     noPagination = false,
//     riderOrderSortEnabled = false,
//   }) async {
//     String url = '$_riderOrderPath?$filterQuery&page=$page&paginate=$perPage&sort=${riderOrderSortEnabled == true ? 'rider_sort_index' : '-id'}${noPagination ? '&noPagination' : ''}';
//     print('🚚 OrderService.fetchOrders - URL: $url');
//     dynamic result = await ApiService.get(url, 200);
//     // print('📦 OrderService.fetchOrders - Response: ${result is String ? result : "Data received (${result is Map ? result.length : "unknown length"})"}');
//     print('📦 OrderService.fetchOrders - Response: $result');
//     return result;
//   }

//   /// Fetch a single order by ID
//   static Future<Order> fetchOrderByID(String orderID) async {
//     final response = await ApiService.get('$_riderOrderPath/$orderID', 200);
//     try {
//       return Order.fromJson(response["data"]);
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Fetch QR code for order checkout
//   static Future<dynamic> fetchQR(String orderID) async {
//     final response = await ApiService.get('/checkout/payhere/qr/$orderID', 200);
//     try {
//       return response["qr_code"];
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Update order status without files
//   static Future<String?> updateStatus(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//   ) async {
//     try {
//       print("🔄 OrderService.updateStatus (fallback) called");
//       print("  - Waybill numbers: $waybillNumbers");
//       print("  - Status key: $statusKey");
//       print("  - Other details: $otherDetails");
      
//       Map payload = {
//         "waybill_numbers": waybillNumbers,
//         "status_key": statusKey,
//         "other_details": otherDetails,
//       };
      
//       print("  - Payload: $payload");
//       print("🌐 Making regular API call (no files)...");
      
//       String? result = await ApiService.post(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         onSuccess: () => 'Success',
//       );
      
//       print("📝 Fallback API result: '$result'");
//       return result;
//     } catch (e) {
//       print("❌ Error in updateStatus (fallback): $e");
//       return e.toString();
//     }
//   }

//   /// Deliver order with receiver signature file AND proof images
//   static Future<String?> deliverOrderWithProofImages(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     File signature,
//     List<File> proofImages,
//   ) async {
//     try {
//       print("🚚 OrderService.deliverOrderWithProofImages called");
//       print("  - Waybill numbers: $waybillNumbers");
//       print("  - Status key: $statusKey");
//       print("  - Signature file: ${signature.path}");
//       print("  - Number of proof images: ${proofImages.length}");
      
//       // Build payload
//       Map<String, String> payload = {
//         'status_key': statusKey,
//         'other_details[receiver_name]': otherDetails['receiver_name']?.toString() ?? '',
//         'other_details[receiver_id]': otherDetails['receiver_id']?.toString() ?? '',
//         'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
//         'waybill_numbers[]': waybillNumbers[0],
//       };
      
//       print("  - Payload: $payload");
      
//       // Log each proof image
//       for (int i = 0; i < proofImages.length; i++) {
//         print("  - Proof image $i: ${proofImages[i].path} (${await proofImages[i].length()} bytes)");
//       }
      
//       // Use new multipart upload method that handles both signature and proof images
//       String? result = await ApiService.postWithSignatureAndMultipleFiles(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         signature,
//         proofImages,
//         onSuccess: () => 'Success',
//       );
      
//       print("📡 Delivery with signature and images result: $result");
//       return result;
//     } catch (e) {
//       print("❌ Error in deliverOrderWithProofImages: $e");
//       return e.toString();
//     }
//   }

//   /// Deliver order with receiver signature file
//   static Future<String?> deliverOrder(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     File signature,
//   ) async {
//     try {
//       Map<String, String> payload = {
//         'status_key': statusKey,
//         'other_details[receiver_name]': otherDetails['receiver_name']?.toString() ?? '',
//         'other_details[receiver_id]': otherDetails['receiver_id']?.toString() ?? '',
//         'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
//         'waybill_numbers[]': waybillNumbers[0],
//       };
//       return await ApiService.post(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         onSuccess: () => 'Success',
//         formData: true,
//         file: signature,
//       );
//     } catch (e) {
//       print("Error in deliverOrder: $e");
//       return e.toString();
//     }
//   }

//   /// Update order status with multiple proof images
//   static Future<String?> updateStatusWithProofImages(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     List<File> proofImages,
//   ) async {
//     try {
//       print("🚚 OrderService.updateStatusWithProofImages called");
//       print("  - Waybill numbers: $waybillNumbers");
//       print("  - Status key: $statusKey");
//       print("  - Number of proof images: ${proofImages.length}");
      
//       // Build payload
//       Map<String, String> payload = {
//         'status_key': statusKey,
//       };

//       // Add waybill numbers
//       for (int i = 0; i < waybillNumbers.length; i++) {
//         payload['waybill_numbers[$i]'] = waybillNumbers[i];
//       }

//       // Add other details except proofImages
//       otherDetails.forEach((key, value) {
//         if (key != 'proofImages' && value != null) {
//           payload['other_details[$key]'] = value.toString();
//         }
//       });
      
//       print("  - Payload: $payload");
      
//       // Log each proof image
//       for (int i = 0; i < proofImages.length; i++) {
//         print("  - Proof image $i: ${proofImages[i].path} (${await proofImages[i].length()} bytes)");
//       }

//       // Use multipart upload with multiple images
//       String? result = await ApiService.postWithMultipleFiles(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         proofImages,
//         onSuccess: () => 'Success',
//       );
      
//       print("📸 Upload result: $result");
      
//       // Add specific debugging for authorization issues
//       if (result != null && (result.contains("Forbidden") || result.contains("Unauthorized"))) {
//         print("❌ Authorization failure detected:");
//         print("  - Status Key: $statusKey");
//         print("  - Waybill Numbers: $waybillNumbers");
//         print("  - File Count: ${proofImages.length}");
//         print("  - Backend Response: $result");
//       }
      
//       return result;
//     } catch (e) {
//       print("❌ Error in updateStatusWithProofImages: $e");
//       return e.toString();
//     }
//   }

//   /// Fetch order remarks
//   static Future<List<OrderRemark>> getRemarks(String orderID) async {
//     final response = await ApiService.get('$_orderPath/$orderID/remark', 200);
//     try {
//       List data = response["data"];
//       return data.map((data) => OrderRemark.fromJson(data)).toList();
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Mark order remarks as read
//   static Future<dynamic> markRemarkAsRead(String orderId) async {
//     return await ApiService.post(
//       '$_orderPath/$orderId/remark/mark-as-read',
//       200,
//       {},
//     );
//   }

//   /// Add a new remark with tags
//   static Future<String?> addRemark(
//     String orderID,
//     String remark,
//     List<String> selectedTags,
//   ) async {
//     Map payload = {'remark': remark, 'tags': selectedTags};
//     return await ApiService.post(
//       '$_orderPath/$orderID/remark',
//       201,
//       payload,
//       onSuccess: () => 'Success',
//     );
//   }

//   /// Fetch summary of rider orders
//   static Future<dynamic> fetchOrderSummary() async {
//     print("🚀 Fetching order summary for tenant: ${ApiConfig.tenant}");
//     print("🌐 API URL: ${ApiConfig.baseUrl}$_riderOrderPath/summary");
//     final response = await ApiService.get('$_riderOrderPath/summary', 200);
//     print("📥 Order summary response: $response");
//     try {
//       return response["data"];
//     } catch (e) {
//       print("❌ Error parsing order summary: $e");
//       return response;
//     }
//   }

//   /// Update rider sort index
//   static Future<String?> updateRiderSortIndex(
//     int orderId,
//     int oldIndex,
//     int newIndex,
//   ) async {
//     Map payload = {"old_index": oldIndex, "new_index": newIndex};
//     return await ApiService.put(
//       '$_riderOrderPath/$orderId/sort-index',
//       200,
//       payload,
//       onSuccess: () => 'Success',
//     );
//   }

//   /// Reset rider sort index
//   static Future<String?> resetRiderSortIndex() async {
//     return await ApiService.post(
//       '$_riderOrderPath/sort-index/reset',
//       200,
//       {},
//       onSuccess: () => 'Success',
//     );
//   }
// }






// import 'dart:io';
// import 'package:curfox/infrastructure/models/data/order.dart';
// import 'package:curfox/infrastructure/models/data/orderReview.dart';
// import 'package:curfox/infrastructure/services/apiService.dart';
// import 'package:curfox/infrastructure/services/apiConfig.dart';


// class OrderService {
//   static String _orderPath = "/admin/order";
//   static String _riderOrderPath = "/rider/order";


//   /// Fetch paginated orders with optional filters
//   static Future<dynamic> fetchOrders(
//     filterQuery, {
//     page = 1,
//     perPage = 10,
//     noPagination = false,
//     riderOrderSortEnabled = false,
//   }) async {
//     String url = '$_riderOrderPath?$filterQuery&page=$page&paginate=$perPage&sort=${riderOrderSortEnabled == true ? 'rider_sort_index' : '-id'}${noPagination ? '&noPagination' : ''}';
//     print('🚚 OrderService.fetchOrders - URL: $url');
//     dynamic result = await ApiService.get(url, 200);
//     // print('📦 OrderService.fetchOrders - Response: ${result is String ? result : "Data received (${result is Map ? result.length : "unknown length"})"}');
//     print('📦 OrderService.fetchOrders - Response: $result');
//     return result;
//   }

//   /// Fetch a single order by ID
//   static Future<Order> fetchOrderByID(String orderID) async {
//     final response = await ApiService.get('$_riderOrderPath/$orderID', 200);
//     try {
//       return Order.fromJson(response["data"]);
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Fetch QR code for order checkout
//   static Future<dynamic> fetchQR(String orderID) async {
//     final response = await ApiService.get('/checkout/payhere/qr/$orderID', 200);
//     try {
//       return response["qr_code"];
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Update order status without files
//   static Future<String?> updateStatus(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//   ) async {
//     try {
//       print("🔄 OrderService.updateStatus (fallback) called");
//       print("  - Waybill numbers: $waybillNumbers");
//       print("  - Status key: $statusKey");
//       print("  - Other details: $otherDetails");
      
//       Map payload = {
//         "waybill_numbers": waybillNumbers,
//         "status_key": statusKey,
//         "other_details": otherDetails,
//       };
      
//       print("  - Payload: $payload");
//       print("🌐 Making regular API call (no files)...");
      
//       String? result = await ApiService.post(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         onSuccess: () => 'Success',
//       );
      
//       print("📝 Fallback API result: '$result'");
//       return result;
//     } catch (e) {
//       print("❌ Error in updateStatus (fallback): $e");
//       return e.toString();
//     }
//   }

//   /// Deliver order with receiver signature file AND proof images
//   static Future<String?> deliverOrderWithProofImages(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     File signature,
//     List<File> proofImages,
//   ) async {
//     try {
//       print("🚚 OrderService.deliverOrderWithProofImages called");
//       print("  - Waybill numbers: $waybillNumbers");
//       print("  - Status key: $statusKey");
//       print("  - Signature file: ${signature.path}");
//       print("  - Number of proof images: ${proofImages.length}");
      
//       // Build payload
//       Map<String, String> payload = {
//         'status_key': statusKey,
//         'other_details[receiver_name]': otherDetails['receiver_name']?.toString() ?? '',
//         'other_details[receiver_id]': otherDetails['receiver_id']?.toString() ?? '',
//         'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
//         'waybill_numbers[]': waybillNumbers[0],
//       };
      
//       print("  - Payload: $payload");
      
//       // Log each proof image
//       for (int i = 0; i < proofImages.length; i++) {
//         print("  - Proof image $i: ${proofImages[i].path} (${await proofImages[i].length()} bytes)");
//       }
      
//       // Use new multipart upload method that handles both signature and proof images
//       String? result = await ApiService.postWithSignatureAndMultipleFiles(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         signature,
//         proofImages,
//         onSuccess: () => 'Success',
//       );
      
//       print("📡 Delivery with signature and images result: $result");
//       return result;
//     } catch (e) {
//       print("❌ Error in deliverOrderWithProofImages: $e");
//       return e.toString();
//     }
//   }

//   /// Deliver order with receiver signature file
//   static Future<String?> deliverOrder(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     File signature,
//   ) async {
//     try {
//       Map<String, String> payload = {
//         'status_key': statusKey,
//         'other_details[receiver_name]': otherDetails['receiver_name']?.toString() ?? '',
//         'other_details[receiver_id]': otherDetails['receiver_id']?.toString() ?? '',
//         'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
//         'waybill_numbers[]': waybillNumbers[0],
//       };
//       return await ApiService.post(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         onSuccess: () => 'Success',
//         formData: true,
//         file: signature,
//       );
//     } catch (e) {
//       print("Error in deliverOrder: $e");
//       return e.toString();
//     }
//   }

//   /// Update order status with multiple proof images
//   static Future<String?> updateStatusWithProofImages(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     List<File> proofImages,
//   ) async {
//     try {
//       print("🚚 OrderService.updateStatusWithProofImages called");
//       print("  - Waybill numbers: $waybillNumbers");
//       print("  - Status key: $statusKey");
//       print("  - Number of proof images: ${proofImages.length}");
      
//       // Build payload
//       Map<String, String> payload = {
//         'status_key': statusKey,
//       };

//       // Add waybill numbers
//       for (int i = 0; i < waybillNumbers.length; i++) {
//         payload['waybill_numbers[$i]'] = waybillNumbers[i];
//       }

//       // Add other details except proofImages
//       otherDetails.forEach((key, value) {
//         if (key != 'proofImages' && value != null) {
//           payload['other_details[$key]'] = value.toString();
//         }
//       });
      
//       print("  - Payload: $payload");
      
//       // Log each proof image
//       for (int i = 0; i < proofImages.length; i++) {
//         print("  - Proof image $i: ${proofImages[i].path} (${await proofImages[i].length()} bytes)");
//       }

//       // Use multipart upload with multiple images
//       String? result = await ApiService.postWithMultipleFiles(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         proofImages,
//         onSuccess: () => 'Success',
//       );
      
//       print("📸 Upload result: $result");
      
//       // Add specific debugging for authorization issues
//       if (result != null && (result.contains("Forbidden") || result.contains("Unauthorized"))) {
//         print("❌ Authorization failure detected:");
//         print("  - Status Key: $statusKey");
//         print("  - Waybill Numbers: $waybillNumbers");
//         print("  - File Count: ${proofImages.length}");
//         print("  - Backend Response: $result");
//       }
      
//       return result;
//     } catch (e) {
//       print("❌ Error in updateStatusWithProofImages: $e");
//       return e.toString();
//     }
//   }

//   /// Fetch order remarks
//   static Future<List<OrderRemark>> getRemarks(String orderID) async {
//     final response = await ApiService.get('$_orderPath/$orderID/remark', 200);
//     try {
//       List data = response["data"];
//       return data.map((data) => OrderRemark.fromJson(data)).toList();
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Mark order remarks as read
//   static Future<dynamic> markRemarkAsRead(String orderId) async {
//     return await ApiService.post(
//       '$_orderPath/$orderId/remark/mark-as-read',
//       200,
//       {},
//     );
//   }

//   /// Add a new remark with tags
//   static Future<String?> addRemark(
//     String orderID,
//     String remark,
//     List<String> selectedTags,
//   ) async {
//     Map payload = {'remark': remark, 'tags': selectedTags};
//     return await ApiService.post(
//       '$_orderPath/$orderID/remark',
//       201,
//       payload,
//       onSuccess: () => 'Success',
//     );
//   }

//   /// Fetch summary of rider orders
//   static Future<dynamic> fetchOrderSummary() async {
//     print("🚀 Fetching order summary for tenant: ${ApiConfig.tenant}");
//     print("🌐 API URL: ${ApiConfig.baseUrl}$_riderOrderPath/summary");
//     final response = await ApiService.get('$_riderOrderPath/summary', 200);
//     print("📥 Order summary response: $response");
//     try {
//       return response["data"];
//     } catch (e) {
//       print("❌ Error parsing order summary: $e");
//       return response;
//     }
//   }

//   /// Update rider sort index
//   static Future<String?> updateRiderSortIndex(
//     int orderId,
//     int oldIndex,
//     int newIndex,
//   ) async {
//     Map payload = {"old_index": oldIndex, "new_index": newIndex};
//     return await ApiService.put(
//       '$_riderOrderPath/$orderId/sort-index',
//       200,
//       payload,
//       onSuccess: () => 'Success',
//     );
//   }

//   /// Reset rider sort index
//   static Future<String?> resetRiderSortIndex() async {
//     return await ApiService.post(
//       '$_riderOrderPath/sort-index/reset',
//       200,
//       {},
//       onSuccess: () => 'Success',
//     );
//   }
// }





// import 'dart:io';
// import 'package:curfox/infrastructure/models/data/order.dart';
// import 'package:curfox/infrastructure/models/data/orderReview.dart';
// import 'package:curfox/infrastructure/services/apiService.dart';
// import 'package:curfox/infrastructure/services/apiConfig.dart';

// class OrderService {
//   static String _orderPath = "/admin/order";
//   static String _riderOrderPath = "/rider/order";

//   /// Fetch paginated orders with optional filters
//   static Future<dynamic> fetchOrders(
//     filterQuery, {
//     page = 1,
//     perPage = 10,
//     noPagination = false,
//     riderOrderSortEnabled = false,
//   }) async {
//     String url =
//         '$_riderOrderPath?$filterQuery&page=$page&paginate=$perPage&sort=${riderOrderSortEnabled == true ? 'rider_sort_index' : '-id'}${noPagination ? '&noPagination' : ''}';
//     print('🚚 OrderService.fetchOrders - URL: $url');
//     dynamic result = await ApiService.get(url, 200);
//     print('📦 OrderService.fetchOrders - Response: $result');
//     return result;
//   }

//   /// Fetch a single order by ID
//   static Future<Order> fetchOrderByID(String orderID) async {
//     final response = await ApiService.get('$_riderOrderPath/$orderID', 200);
//     try {
//       return Order.fromJson(response["data"]);
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Fetch QR code for order checkout
//   static Future<dynamic> fetchQR(String orderID) async {
//     final response =
//         await ApiService.get('/checkout/payhere/qr/$orderID', 200);
//     try {
//       return response["qr_code"];
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Update order status without files
//   // static Future<String?> updateStatus(
//   //   List<String> waybillNumbers,
//   //   String statusKey,
//   //   dynamic otherDetails,
//   // ) async {
//   //   try {
//   //     print("🔄 OrderService.updateStatus called");

//   //     Map payload = {
//   //       "waybill_numbers": waybillNumbers,
//   //       "status_key": statusKey,
//   //       "other_details": otherDetails,
//   //     };

//   //     print("  - Payload: $payload");

//   //     String? result = await ApiService.post(
//   //       '$_orderPath/status-update',
//   //       202,
//   //       payload,
//   //       onSuccess: (data) {
//   //         if (data is Map && data.containsKey("message")) {
//   //           return data["message"];
//   //         }
//   //         return "Order status updated successfully!";
//   //       },
//   //     );

//   //     print("📝 API result: '$result'");
//   //     return result;
//   //   } catch (e) {
//   //     print("❌ Error in updateStatus: $e");
//   //     return e.toString();
//   //   }
//   // }

//     /// Update order status without files
//   static Future<String?> updateStatus(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//   ) async {
//     try {
//       print("🔄 OrderService.updateStatus (fallback) called");
//       print("  - Waybill numbers: $waybillNumbers");
//       print("  - Status key: $statusKey");
//       print("  - Other details: $otherDetails");
      
//       Map payload = {
//         "waybill_numbers": waybillNumbers,
//         "status_key": statusKey,
//         "other_details": otherDetails,
//       };
      
//       print("  - Payload: $payload");
//       print("🌐 Making regular API call (no files)...");
      
//       String? result = await ApiService.post(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         onSuccess: () => 'Success',
//       );
      
//       print("📝 Fallback API result: '$result'");
//       return result;
//     } catch (e) {
//       print("❌ Error in updateStatus (fallback): $e");
//       return e.toString();
//     }
//   }


//   /// Deliver order with receiver signature file AND proof images
//   static Future<String?> deliverOrderWithProofImages(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     File signature,
//     List<File> proofImages,
//   ) async {
//     try {
//       print("🚚 OrderService.deliverOrderWithProofImages called");

//       Map<String, String> payload = {
//         'status_key': statusKey,
//         'other_details[receiver_name]':
//             otherDetails['receiver_name']?.toString() ?? '',
//         'other_details[receiver_id]':
//             otherDetails['receiver_id']?.toString() ?? '',
//         'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
//         'waybill_numbers[]': waybillNumbers[0],
//       };

//       String? result = await ApiService.postWithSignatureAndMultipleFiles(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         signature,
//         proofImages,
//         onSuccess: (data) {
//           if (data is Map && data.containsKey("message")) {
//             return data["message"];
//           }
//           return "Order delivered successfully!";
//         },
//       );

//       print("📡 Delivery result: $result");
//       return result;
//     } catch (e) {
//       print("❌ Error in deliverOrderWithProofImages: $e");
//       return e.toString();
//     }
//   }

//   /// Deliver order with receiver signature file
//   static Future<String?> deliverOrder(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     File signature,
//   ) async {
//     try {
//       Map<String, String> payload = {
//         'status_key': statusKey,
//         'other_details[receiver_name]':
//             otherDetails['receiver_name']?.toString() ?? '',
//         'other_details[receiver_id]':
//             otherDetails['receiver_id']?.toString() ?? '',
//         'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
//         'waybill_numbers[]': waybillNumbers[0],
//       };

//       return await ApiService.post(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         formData: true,
//         file: signature,
//         onSuccess: (data) {
//           if (data is Map && data.containsKey("message")) {
//             return data["message"];
//           }
//           return "Order delivered successfully!";
//         },
//       );
//     } catch (e) {
//       print("❌ Error in deliverOrder: $e");
//       return e.toString();
//     }
//   }

//   /// Update order status with multiple proof images
//   static Future<String?> updateStatusWithProofImages(
//     List<String> waybillNumbers,
//     String statusKey,
//     dynamic otherDetails,
//     List<File> proofImages,
//   ) async {
//     try {
//       print("🚚 OrderService.updateStatusWithProofImages called");

//       Map<String, String> payload = {
//         'status_key': statusKey,
//       };

//       for (int i = 0; i < waybillNumbers.length; i++) {
//         payload['waybill_numbers[$i]'] = waybillNumbers[i];
//       }

//       otherDetails.forEach((key, value) {
//         if (key != 'proofImages' && value != null) {
//           payload['other_details[$key]'] = value.toString();
//         }
//       });

//       String? result = await ApiService.postWithMultipleFiles(
//         '$_orderPath/status-update',
//         202,
//         payload,
//         proofImages,
//         onSuccess: (data) {
//           if (data is Map && data.containsKey("message")) {
//             return data["message"];
//           }
//           return "Order status updated with proof images!";
//         },
//       );

//       print("📸 Upload result: $result");
//       return result;
//     } catch (e) {
//       print("❌ Error in updateStatusWithProofImages: $e");
//       return e.toString();
//     }
//   }

//   /// Fetch order remarks
//   static Future<List<OrderRemark>> getRemarks(String orderID) async {
//     final response =
//         await ApiService.get('$_orderPath/$orderID/remark', 200);
//     try {
//       List data = response["data"];
//       return data.map((data) => OrderRemark.fromJson(data)).toList();
//     } catch (e) {
//       return response;
//     }
//   }

//   /// Mark order remarks as read
//   static Future<dynamic> markRemarkAsRead(String orderId) async {
//     return await ApiService.post(
//       '$_orderPath/$orderId/remark/mark-as-read',
//       200,
//       {},
//     );
//   }

//   /// Add a new remark with tags
//   static Future<String?> addRemark(
//     String orderID,
//     String remark,
//     List<String> selectedTags,
//   ) async {
//     Map payload = {'remark': remark, 'tags': selectedTags};
//     return await ApiService.post(
//       '$_orderPath/$orderID/remark',
//       201,
//       payload,
//       onSuccess: (data) {
//         if (data is Map && data.containsKey("message")) {
//           return data["message"];
//         }
//         return "Remark added successfully!";
//       },
//     );
//   }

//   /// Fetch summary of rider orders
//   static Future<dynamic> fetchOrderSummary() async {
//     print("🚀 Fetching order summary for tenant: ${ApiConfig.tenant}");
//     print("🌐 API URL: ${ApiConfig.baseUrl}$_riderOrderPath/summary");
//     final response = await ApiService.get('$_riderOrderPath/summary', 200);
//     print("📥 Order summary response: $response");
//     try {
//       return response["data"];
//     } catch (e) {
//       print("❌ Error parsing order summary: $e");
//       return response;
//     }
//   }

//   /// Update rider sort index
//   static Future<String?> updateRiderSortIndex(
//     int orderId,
//     int oldIndex,
//     int newIndex,
//   ) async {
//     Map payload = {"old_index": oldIndex, "new_index": newIndex};
//     return await ApiService.put(
//       '$_riderOrderPath/$orderId/sort-index',
//       200,
//       payload,
//       onSuccess: (data) {
//         if (data is Map && data.containsKey("message")) {
//           return data["message"];
//         }
//         return "Sort index updated successfully!";
//       },
//     );
//   }

//   /// Reset rider sort index
//   static Future<String?> resetRiderSortIndex() async {
//     return await ApiService.post(
//       '$_riderOrderPath/sort-index/reset',
//       200,
//       {},
//       onSuccess: (data) {
//         if (data is Map && data.containsKey("message")) {
//           return data["message"];
//         }
//         return "Sort index reset successfully!";
//       },
//     );
//   }
// }


import 'dart:io';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/infrastructure/models/data/orderReview.dart';
import 'package:curfox/infrastructure/services/apiService.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';

class OrderService {
  static String _orderPath = "/admin/order";
  static String _riderOrderPath = "/rider/order";

  /// Fetch paginated orders with optional filters
  static Future<dynamic> fetchOrders(
    filterQuery, {
    page = 1,
    perPage = 10,
    noPagination = false,
    riderOrderSortEnabled = false,
  }) async {
    String url = '$_riderOrderPath?$filterQuery&page=$page&paginate=$perPage&sort=${riderOrderSortEnabled == true ? 'rider_sort_index' : '-id'}${noPagination ? '&noPagination' : ''}';
    print('🚚 OrderService.fetchOrders - URL: $url');
    dynamic result = await ApiService.get(url, 200);
    print('📦 OrderService.fetchOrders - Response: ${result is String ? result : "Data received (${result is Map ? result.length : "unknown length"})"}');
    return result;
  }

  /// Fetch a single order by ID
  static Future<Order> fetchOrderByID(String orderID) async {
    final response = await ApiService.get('$_riderOrderPath/$orderID', 200);
    try {
      return Order.fromJson(response["data"]);
    } catch (e) {
      return response;
    }
  }

  /// Fetch QR code for order checkout
  static Future<dynamic> fetchQR(String orderID) async {
    final response = await ApiService.get('/checkout/payhere/qr/$orderID', 200);
    try {
      return response["qr_code"];
    } catch (e) {
      return response;
    }
  }

  /// Update order status without files
  // static Future<String?> updateStatus(
  //   List<String> waybillNumbers,
  //   String statusKey,
  //   dynamic otherDetails,
  // ) async {
  //   try {
  //     print("🔄 OrderService.updateStatus (fallback) called");
  //     print("  - Waybill numbers: $waybillNumbers");
  //     print("  - Status key: $statusKey");
  //     print("  - Other details: $otherDetails");
      
  //     Map payload = {
  //       "waybill_numbers": waybillNumbers,
  //       "status_key": statusKey,
  //       "other_details": otherDetails,
  //     };
      
  //     print("  - Payload: $payload");
  //     print("🌐 Making regular API call (no files)...");
      
  //     String? result = await ApiService.post(
  //       '$_orderPath/status-update',
  //       202,
  //       payload,
  //       onSuccess: () => 'Success',
  //     );
      
  //     print("📝 Fallback API result: '$result'");
  //     return result;
  //   } catch (e) {
  //     print("❌ Error in updateStatus (fallback): $e");
  //     return e.toString();
  //   }
  // }

  static Future<String?> updateStatus(
  List<String> waybillNumbers,
  String statusKey,
  dynamic otherDetails,
) async {
  try {
    print("🔄 OrderService.updateStatus (fallback) called");
    print("  - Waybill numbers: $waybillNumbers");
    print("  - Status key: $statusKey");
    print("  - Other details: $otherDetails");

    Map payload = {
      "waybill_numbers": waybillNumbers,
      "status_key": statusKey,
      "other_details": otherDetails,
    };

    print("  - Payload: $payload");
    print("🌐 Making regular API call (no files)...");

    String? result = await ApiService.post(
      '$_orderPath/status-update',
      202,
      payload,
      onSuccess: (data) {
        // if (data is Map && data.containsKey("message")) {
        //   return data["message"]; // ✅ shows your backend success message
        // }
        // return "Order status updated successfully!";
        return 'Success';
      },
    );

    print("📝 Fallback API result: '$result'");
    return result;
  } catch (e) {
    print("❌ Error in updateStatus (fallback): $e");
    return "Something went wrong, please try again!";
  }
}


  /// Deliver order with receiver signature file AND proof images
  static Future<String?> deliverOrderWithProofImages(
    List<String> waybillNumbers,
    String statusKey,
    dynamic otherDetails,
    File signature,
    List<File> proofImages,
  ) async {
    try {
      print("🚚 OrderService.deliverOrderWithProofImages called");
      print("  - Waybill numbers: $waybillNumbers");
      print("  - Status key: $statusKey");
      print("  - Signature file: ${signature.path}");
      print("  - Number of proof images: ${proofImages.length}");
      
      // Build payload
      Map<String, String> payload = {
        'status_key': statusKey,
        'other_details[receiver_name]': otherDetails['receiver_name']?.toString() ?? '',
        'other_details[receiver_id]': otherDetails['receiver_id']?.toString() ?? '',
        'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
        'waybill_numbers[]': waybillNumbers[0],
      };
      
      print("  - Payload: $payload");
      
      // Log each proof image
      for (int i = 0; i < proofImages.length; i++) {
        print("  - Proof image $i: ${proofImages[i].path} (${await proofImages[i].length()} bytes)");
      }
      
      // Use new multipart upload method that handles both signature and proof images
      String? result = await ApiService.postWithSignatureAndMultipleFiles(
        '$_orderPath/status-update',
        202,
        payload,
        signature,
        proofImages,
        onSuccess: (data) => 'Success',
      );
      
      print("📡 Delivery with signature and images result: $result");
      return result;
    } catch (e) {
      print("❌ Error in deliverOrderWithProofImages: $e");
      return e.toString();
    }
  }

  /// Deliver order with receiver signature file
  static Future<String?> deliverOrder(
    List<String> waybillNumbers,
    String statusKey,
    dynamic otherDetails,
    File signature,
  ) async {
    try {
      Map<String, String> payload = {
        'status_key': statusKey,
        'other_details[receiver_name]': otherDetails['receiver_name']?.toString() ?? '',
        'other_details[receiver_id]': otherDetails['receiver_id']?.toString() ?? '',
        'other_details[weight]': otherDetails['weight']?.toString() ?? '1',
        'waybill_numbers[]': waybillNumbers[0],
      };
      return await ApiService.post(
        '$_orderPath/status-update',
        202,
        payload,
        onSuccess: (data) => 'Success',
        formData: true,
        file: signature,
      );
    } catch (e) {
      print("Error in deliverOrder: $e");
      return e.toString();
    }
  }

  /// Update order status with multiple proof images
  static Future<String?> updateStatusWithProofImages(
    List<String> waybillNumbers,
    String statusKey,
    dynamic otherDetails,
    List<File> proofImages,
  ) async {
    try {
      print("🚚 OrderService.updateStatusWithProofImages called");
      print("  - Waybill numbers: $waybillNumbers");
      print("  - Status key: $statusKey");
      print("  - Number of proof images: ${proofImages.length}");
      
      // Build payload
      Map<String, String> payload = {
        'status_key': statusKey,
      };

      // Add waybill numbers
      for (int i = 0; i < waybillNumbers.length; i++) {
        payload['waybill_numbers[$i]'] = waybillNumbers[i];
      }

      // Add other details except proofImages
      otherDetails.forEach((key, value) {
        if (key != 'proofImages' && value != null) {
          payload['other_details[$key]'] = value.toString();
        }
      });
      
      print("  - Payload: $payload");
      
      // Log each proof image
      for (int i = 0; i < proofImages.length; i++) {
        print("  - Proof image $i: ${proofImages[i].path} (${await proofImages[i].length()} bytes)");
      }

      // Use multipart upload with multiple images
      String? result = await ApiService.postWithMultipleFiles(
        '$_orderPath/status-update',
        202,
        payload,
        proofImages,
        onSuccess: (data) => 'Success',
      );
      
      print("📸 Upload result: $result");
      
      // Add specific debugging for authorization issues
      if (result != null && (result.contains("Forbidden") || result.contains("Unauthorized"))) {
        print("❌ Authorization failure detected:");
        print("  - Status Key: $statusKey");
        print("  - Waybill Numbers: $waybillNumbers");
        print("  - File Count: ${proofImages.length}");
        print("  - Backend Response: $result");
      }
      
      return result;
    } catch (e) {
      print("❌ Error in updateStatusWithProofImages: $e");
      return e.toString();
    }
  }

  /// Fetch order remarks
  static Future<List<OrderRemark>> getRemarks(String orderID) async {
    final response = await ApiService.get('$_orderPath/$orderID/remark', 200);
    try {
      List data = response["data"];
      return data.map((data) => OrderRemark.fromJson(data)).toList();
    } catch (e) {
      return response;
    }
  }

  /// Mark order remarks as read
  static Future<dynamic> markRemarkAsRead(String orderId) async {
    return await ApiService.post(
      '$_orderPath/$orderId/remark/mark-as-read',
      200,
      {},
    );
  }

  /// Add a new remark with tags
  static Future<String?> addRemark(
    String orderID,
    String remark,
    List<String> selectedTags,
  ) async {
    Map payload = {'remark': remark, 'tags': selectedTags};
    return await ApiService.post(
      '$_orderPath/$orderID/remark',
      201,
      payload,
      onSuccess: (data) => 'Success',
    );
  }

  /// Fetch summary of rider orders
  static Future<dynamic> fetchOrderSummary() async {
    print("🚀 Fetching order summary for tenant: ${ApiConfig.tenant}");
    print("🌐 API URL: ${ApiConfig.baseUrl}$_riderOrderPath/summary");
    final response = await ApiService.get('$_riderOrderPath/summary', 200);
    print("📥 Order summary response: $response");
    try {
      return response["data"];
    } catch (e) {
      print("❌ Error parsing order summary: $e");
      return response;
    }
  }

  /// Update rider sort index
  static Future<String?> updateRiderSortIndex(
    int orderId,
    int oldIndex,
    int newIndex,
  ) async {
    Map payload = {"old_index": oldIndex, "new_index": newIndex};
    return await ApiService.put(
      '$_riderOrderPath/$orderId/sort-index',
      200,
      payload,
      onSuccess: (data) => 'Success',
    );
  }

  /// Reset rider sort index
  static Future<String?> resetRiderSortIndex() async {
    return await ApiService.post(
      '$_riderOrderPath/sort-index/reset',
      200,
      {},
      onSuccess: (data) => 'Success',
    );
  }
}
