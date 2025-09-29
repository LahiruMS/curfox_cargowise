import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/stateHelpers.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/orders/orderList.dart';
import 'package:curfox/screens/orders/statusUpdate/delivery.dart';
import 'package:curfox/screens/orders/statusUpdate/partialDelivery.dart';
import 'package:curfox/screens/orders/statusUpdate/return.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class DeliveryPending extends StatelessWidget {
  const DeliveryPending({Key? key, required this.waybillNo, required this.refresh, this.progress, required this.orderStatusKey}) : super(key: key);
  final String waybillNo;
  final Function refresh;
  final dynamic progress;
  final String orderStatusKey;

  @override
  Widget build(BuildContext context) {
    // Check if RECEIVED BY DESTINATION RIDER is enabled
    bool isReceivedDestinationRiderEnabled = StateHelpers.statusSettings?.isActive ?? false;
    // bool isReceivedDestinationRiderEnabled = true;
    
    // For PENDING orders (key_12), show conditional actions based on isReceivedDestinationRiderEnabled
    if (orderStatusKey == Constants.orderKeys['deliveryPending']) { // key_12
      return Container(
        child: Column(
          children: [
            Text(
              "PENDING",
              style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.w900),
            ),
            if (isReceivedDestinationRiderEnabled)
              // Show only RECEIVED BY DESTINATION RIDER button when enabled
              RoundedButton(
                text: 'RECEIVED BY DESTINATION RIDER',
                buttonColor: AppColors.success,
                onPressed: () {
                  // Update order status to cus_1 (RECEIVED)
                  print('🔄 Initiating status update for waybill: $waybillNo');
                  print('🔄 Target status key: ${Constants.orderKeys['receivedByDestinationRider']}');
                  updateOrderStatus(
                    context,
                    [waybillNo],
                    Constants.orderKeys['receivedByDestinationRider']!, // cus_1
                    "Order received by destination rider",
                    progress,
                    refresh: refresh,
                    otherDetails: {},
                    onSuccess: () {
                      print('✅ Status update successful for waybill: $waybillNo');
                      // Set the correct order type and tab index
                      StateHelpers.selectedOrderType = 'Delivery';
                      StateHelpers.selectedTabIndex = 1; // Index of RECEIVED tab
                      print('🔍 Navigating to OrderList with selectedTabIndex: ${StateHelpers.selectedTabIndex}');
                      
                      // Call refresh to ensure the current screen is updated
                      refresh();
                      
                      // Navigate to OrderList
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderList(),
                        ),
                        (route) => route.isFirst,
                      );
                    },
                  );
                },
              )
            else
              // Show PARTIAL DELIVERY, RETURN, and DELIVERY buttons when not enabled
              Column(
                children: [
                  RoundedButton(
                    text: 'PARTIAL DELIVERY',
                    buttonColor: AppColors.orange['light']!,
                    onPressed: () {
                      Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDeliveryPartial(waybillNos: [waybillNo], refresh: refresh)));
                    },
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RoundedButton(
                        text: 'RETURN',
                        buttonColor: AppColors.red['light']!,
                        onPressed: () {
                          Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderReturn(waybillNos: [waybillNo], refresh: refresh)));
                        },
                      ),
                      RoundedButton(
                        text: 'DELIVERY',
                        buttonColor: AppColors.primary,
                        onPressed: () {
                          Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDelivery(waybillNos: [waybillNo], refresh: refresh, deliveryKey: Constants.orderKeys['delivered']!)));
                        },
                      )
                    ],
                  )
                ],
              )
          ],
        ),
      );
    } 
    // For RECEIVED orders (cus_1), show PARTIAL DELIVERY, RETURN, and DELIVERY buttons
    else if (orderStatusKey == Constants.orderKeys['receivedByDestinationRider']) { // cus_1
      return Container(
        child: Column(
          children: [
            Text(
              "RECEIVED",
              style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.w900),
            ),
            RoundedButton(
              text: 'PARTIAL DELIVERY',
              buttonColor: AppColors.orange['light']!,
              onPressed: () {
                Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDeliveryPartial(waybillNos: [waybillNo], refresh: refresh)));
              },
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RoundedButton(
                  text: 'RETURN',
                  buttonColor: AppColors.red['light']!,
                  onPressed: () {
                    Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderReturn(waybillNos: [waybillNo], refresh: refresh)));
                  },
                ),
                RoundedButton(
                  text: 'DELIVERY',
                  buttonColor: AppColors.primary,
                  onPressed: () {
                    Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDelivery(waybillNos: [waybillNo], refresh: refresh, deliveryKey: Constants.orderKeys['delivered']!)));
                  },
                )
              ],
            )
          ],
        ),
      );
    }
    // Fallback for any other status
    else {
      return Container(
        child: Column(
          children: [
            Text(
              "UNKNOWN STATUS",
              style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.w900),
            ),
          ],
        ),
      );
    }
  }
}



// import 'package:curfox/helpers/colors.dart';
// import 'package:curfox/helpers/constants.dart';
// import 'package:curfox/helpers/stateHelpers.dart';
// import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
// import 'package:curfox/screens/orders/orderList.dart';
// import 'package:curfox/screens/orders/statusUpdate/delivery.dart';
// import 'package:curfox/screens/orders/statusUpdate/partialDelivery.dart';
// import 'package:curfox/screens/orders/statusUpdate/return.dart';
// import 'package:curfox/screens/widgets/roundedButton.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_progress_hud/flutter_progress_hud.dart';

// class DeliveryPending extends StatelessWidget {
//   const DeliveryPending({Key? key, required this.waybillNo, required this.refresh, this.progress, required this.orderStatusKey}) : super(key: key);
//   final String waybillNo;
//   final Function refresh;
//   final dynamic progress;
//   final String orderStatusKey;

//   @override
//   Widget build(BuildContext context) {
//     // For PENDING orders (key_12), show only RETURN BY DESTINATION RIDER button
//     if (orderStatusKey == Constants.orderKeys['deliveryPending']) { // key_12
//       return Container(
//         child: Column(
//           children: [
//             Text(
//               "PENDING",
//               style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.w900),
//             ),
//             RoundedButton(
//               text: 'RECEIVED BY DESTINATION RIDER',
//               buttonColor: AppColors.success,
//               onPressed: () {
//                 // Update order status to cus_1 (RECEIVED)
//                 print('🔄 Initiating status update for waybill: $waybillNo');
//                 print('🔄 Target status key: ${Constants.orderKeys['receivedByDestinationRider']}');
//                 updateOrderStatus(
//                   context,
//                   [waybillNo],
//                   Constants.orderKeys['receivedByDestinationRider']!, // cus_1
//                   "Order received by destination rider",
//                   progress,
//                   refresh: refresh,
//                   otherDetails: {},
//                   onSuccess: () {
//                     print('✅ Status update successful for waybill: $waybillNo');
//                     // Set the correct order type and tab index
//                     StateHelpers.selectedOrderType = 'Delivery';
//                     StateHelpers.selectedTabIndex = 1; // Index of RECEIVED tab
//                     print('🔍 Navigating to OrderList with selectedTabIndex: ${StateHelpers.selectedTabIndex}');
                    
//                     // Call refresh to ensure the current screen is updated
//                     refresh();
                    
//                     // Navigate to OrderList
//                     Navigator.pushAndRemoveUntil(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => OrderList(),
//                       ),
//                       (route) => route.isFirst,
//                     );
//                   },
//                 );
//               },
//             )
//           ],
//         ),
//       );
//     } 
//     // For RECEIVED orders (cus_1), show PARTIAL DELIVERY, RETURN, and DELIVERY buttons
//     else if (orderStatusKey == Constants.orderKeys['receivedByDestinationRider']) { // cus_1
//       return Container(
//         child: Column(
//           children: [
//             Text(
//               "RECEIVED",
//               style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.w900),
//             ),
//             RoundedButton(
//               text: 'PARTIAL DELIVERY',
//               buttonColor: AppColors.orange['light']!,
//               onPressed: () {
//                 Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDeliveryPartial(waybillNos: [waybillNo], refresh: refresh)));
//               },
//             ),
//             SizedBox(
//               height: 10,
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 RoundedButton(
//                   text: 'RETURN',
//                   buttonColor: AppColors.red['light']!,
//                   onPressed: () {
//                     Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderReturn(waybillNos: [waybillNo], refresh: refresh)));
//                   },
//                 ),
//                 RoundedButton(
//                   text: 'DELIVERY',
//                   buttonColor: AppColors.primary,
//                   onPressed: () {
//                     Navigator.push(context, new MaterialPageRoute(builder: (context) => OrderDelivery(waybillNos: [waybillNo], refresh: refresh, deliveryKey: Constants.orderKeys['delivered']!)));
//                   },
//                 )
//               ],
//             )
//           ],
//         ),
//       );
//     }
//     // Fallback for any other status
//     else {
//       return Container(
//         child: Column(
//           children: [
//             Text(
//               "UNKNOWN STATUS",
//               style: TextStyle(color: Colors.black, fontSize: 35, fontWeight: FontWeight.w900),
//             ),
//           ],
//         ),
//       );
//     }
//   }
// }