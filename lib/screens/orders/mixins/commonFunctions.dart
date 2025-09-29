// import 'package:flutter/material.dart';
// import 'package:curfox/infrastructure/services/orderService.dart';
// import 'package:curfox/screens/widgets/alertDialog.dart';

// void updateOrderStatus(BuildContext context, List<String> waybills, String orderKey, String successMessage, dynamic progress,
//     {dynamic refresh = false, required dynamic otherDetails, dynamic signature, required Function onSuccess}) async {
//   try {
//     try {
//       progress.show();
//     } catch (e) {
//       print("Error in oder: $e");
//     }
//     String? message;
//     if(signature == null){
//       message = await OrderService.updateStatus(waybills, orderKey, otherDetails);
//     }else{
//       message = await OrderService.deliverOrder(waybills, orderKey, otherDetails, signature);
//     }
//     try {
//       progress.dismiss();
//     } catch (e) {
//       print("Error in oder: $e");
//     }
//     if (message == "Success") {
//       await showCoolAlert(context, true, successMessage);
//       if (refresh != false) {
//         refresh();
//       }
//       onSuccess();
//     } else {
//       await showCoolAlert(context, false, message!);
//     }
//   } catch (e) {
//     print("Error in oder: $e");
//     try {
//       progress.dismiss();
//     } catch (e) {}
//     await showCoolAlert(context, false, e.toString());
//   }
// }




import 'package:flutter/material.dart';
import 'package:curfox/infrastructure/services/orderService.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'dart:io';

/// Updates order status with support for:
/// 1. Regular status updates
/// 2. Delivery with signature
/// 3. Status updates with proof images
void updateOrderStatus(
  BuildContext context,
  List<String> waybills,
  String orderKey,
  String successMessage,
  dynamic progress, {
  dynamic refresh = false,
  required dynamic otherDetails,
  dynamic signature,
  required Function onSuccess,
}) async {
  try {
    // Show progress loader
    try {
      progress.show();
    } catch (e) {
      print("Error in progress show: $e");
    }

    String? message;

    // Log the status update details
    print("🔄 Updating order status:");
    print("  - Waybill numbers: $waybills");
    print("  - Status key: $orderKey");
    print("  - Success message: $successMessage");
    print("  - Other details: $otherDetails");
    print("  - Has signature: ${signature != null}");
    print("  - Has refresh function: ${refresh != false}");

    // Extract proof images (if any) from otherDetails
    List<File>? proofImages;
    if (otherDetails.containsKey('proofImages') && otherDetails['proofImages'] is List<File>) {
      proofImages = List<File>.from(otherDetails['proofImages']);
      print("📸 Found ${proofImages.length} proof images in otherDetails");
      
      // Remove proofImages from otherDetails to avoid serialization issues
      otherDetails = Map<String, dynamic>.from(otherDetails);
      otherDetails.remove('proofImages');
      print("✅ Removed proofImages from otherDetails to avoid JSON serialization");
    } else {
      print("ℹ️ No proof images found in otherDetails");
    }

    // Decision making based on signature & proof images
    if (signature == null && (proofImages == null || proofImages!.isEmpty)) {
      // Case 1: Regular status update
      print("🔄 Using regular status update (no files)");
      message = await OrderService.updateStatus(
        waybills,
        orderKey,
        otherDetails,
      );
    } else if (signature != null && proofImages != null && proofImages!.isNotEmpty) {
      // Case 2: Delivery with both signature AND proof images
      print("📝📷 Using delivery with signature and ${proofImages!.length} proof images");
      message = await OrderService.deliverOrderWithProofImages(
        waybills,
        orderKey,
        otherDetails,
        signature,
        proofImages!,
      );
    } else if (signature != null) {
      // Case 3: Deliver order with signature only
      print("✍️ Using delivery with signature only");
      message = await OrderService.deliverOrder(
        waybills,
        orderKey,
        otherDetails,
        signature,
      );
    } else {
      // Case 4: Status update with proof images only
      print("📷 Using status update with ${proofImages?.length ?? 0} proof images");
      
      // Try with proof images first
      if (proofImages != null && proofImages.isNotEmpty) {
        message = await OrderService.updateStatusWithProofImages(
          waybills,
          orderKey,
          otherDetails,
          proofImages,
        );
        
        // Enhanced error handling for specific backend responses
        if (message != null) {
          print("🔍 Analyzing error response: '$message'");
          
          if (message.contains("Proof files are not allowed")) {
            print("⚠️ Proof images not supported for this status, falling back to regular update");
            message = await OrderService.updateStatus(
              waybills,
              orderKey,
              otherDetails,
            );
            
            // Show user-friendly message about images not being required
            if (message == "Success") {
              message = "Success - Status updated (images not supported for this status)";
            }
          } else if (message.contains("Forbidden") || message.contains("Unauthorized") || message.contains("Access denied")) {
            print("⚠️ Authorization failed with images, trying without images...");
            print("🔄 Attempting fallback: Status update without proof images");
            
            // Try without images in case the issue is with file upload permissions
            String? fallbackMessage = await OrderService.updateStatus(
              waybills,
              orderKey,
              otherDetails,
            );
            
            print("📝 Fallback result: '$fallbackMessage'");
            
            if (fallbackMessage == "Success") {
              message = "Success - Status updated (image upload not permitted for your role)";
              print("✅ Fallback successful: Status updated without images");
            } else if (fallbackMessage != null && (fallbackMessage.contains("Forbidden") || fallbackMessage.contains("Unauthorized"))) {
              print("❌ Both attempts failed: Authorization issue persists");
              message = "Access denied: You don't have permission to perform this action. Please contact your administrator.";
            } else {
              print("❌ Fallback failed with different error: $fallbackMessage");
              message = fallbackMessage ?? "Unknown error occurred";
            }
          } else if (message.contains("Order not assigned")) {
            print("❌ Assignment error: $message");
            message = "This order is not assigned to you. Please verify the order details.";
          }
        }
      } else {
        // Fallback to regular update if no proof images
        message = await OrderService.updateStatus(
          waybills,
          orderKey,
          otherDetails,
        );
      }
    }

    // Dismiss progress loader
    try {
      progress.dismiss();
    } catch (e) {
      print("Error in progress dismiss: $e");
    }

    // Handle response
    print("📝 Status update result: '$message'");
    if (message == "Success") {
      print("✅ Status update successful for waybills: $waybills");
      await showCoolAlert(context, true, successMessage);

      if (refresh != false) {
        print("🔄 Calling refresh function");
        refresh();
      }

      print("🚀 Calling onSuccess callback");
      onSuccess();
    } else {
      print("❌ Status update failed: $message");
      await showCoolAlert(context, false, message ?? "Unknown error");
    }
  } catch (e) {
    print("Error in updateOrderStatus: $e");

    // Dismiss loader on error
    try {
      progress.dismiss();
    } catch (e) {}

    // Show error alert
    await showCoolAlert(context, false, e.toString());
  }
}
