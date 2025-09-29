// import 'package:curfox/helpers/colors.dart';
// import 'package:curfox/helpers/constants.dart';
// import 'package:curfox/infrastructure/models/data/reason.dart';
// import 'package:curfox/infrastructure/services/resourceService.dart';
// import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
// import 'package:curfox/screens/widgets/customDropdown.dart';
// import 'package:curfox/screens/widgets/loadingIndicator.dart';
// import 'package:curfox/screens/widgets/roundedButton.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_progress_hud/flutter_progress_hud.dart';
// import '../components/layout.dart';


// class OrderDeliveryPartial extends StatefulWidget {
//   const OrderDeliveryPartial({Key? key, required this.waybillNos, required this.refresh}) : super(key: key);
//   final List<String> waybillNos;
//   final Function refresh;

//   @override
//   _OrderDeliveryPartialState createState() => _OrderDeliveryPartialState();
// }

// class _OrderDeliveryPartialState extends State<OrderDeliveryPartial> {
//   TextEditingController _codController = new TextEditingController();
//   late Future<List<Reason>> future;
//   dynamic progress;
//   String selectedReason = "";

//   @override
//   void initState() {
//     super.initState();
//     future = ResourceService.fetchReasonList('key_14');
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     _codController.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ProgressHUD(
//       child: Builder(
//         builder: (context) {
//           progress = ProgressHUD.of(context);
//           return OrderDetailLayout(
//             appBarTitle: "PARTIAL DELIVERY",
//             imgFromTop: 280,
//             onBackPressed: () {
//               Navigator.of(context).pop();
//             },
//             child: FutureBuilder(
//                 future: future,
//                 builder: (BuildContext context, AsyncSnapshot<List<Reason>> snapshot) {
//                   if (snapshot.hasData) {
//                     return Container(
//                       height: 280,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(
//                             "COD(Rs.)",
//                             style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w800),
//                           ),
//                           SizedBox(
//                             height: 30,
//                           ),
//                           Container(
//                             width: MediaQuery.of(context).size.width * 0.65,
//                             child: TextField(
//                               controller: _codController,
//                               decoration: InputDecoration(
//                                 contentPadding: EdgeInsets.fromLTRB(25, 10, 25, 10),
//                                 enabledBorder: const OutlineInputBorder(
//                                   borderRadius: BorderRadius.all(Radius.circular(10)),
//                                   borderSide: const BorderSide(
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                                 focusedBorder: const OutlineInputBorder(
//                                   borderRadius: BorderRadius.all(Radius.circular(10)),
//                                   borderSide: const BorderSide(
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                                 hintStyle: TextStyle(color: Colors.black.withOpacity(0.67), fontSize: 16),
//                                 hintText: 'Enter collected COD',
//                               ),
//                               style: TextStyle(color: Colors.black.withOpacity(0.85), fontSize: 16),
//                             ),
//                           ),
//                           SizedBox(height: 30),
//                           CustomDropdown(
//                             selectedValue: selectedReason != "" ? selectedReason : null,
//                             itemList: snapshot.data?.map<DropdownMenuItem<String>>((Reason value) {
//                               return DropdownMenuItem<String>(
//                                 value: value.name,
//                                 child: Container(
//                                   width: 180,
//                                   child: Text(
//                                     value.name,
//                                     style: TextStyle(color: Colors.black, fontSize: 16),
//                                   ),
//                                 ),
//                               );
//                             }).toList(),
//                             hint: "Select Reason",
//                             onChanged: (value) {
//                               setState(() {
//                                 selectedReason = value!;
//                               });
//                             },
//                           ),
//                           RoundedButton(
//                             text: 'SUBMIT',
//                             buttonColor: AppColors.orange['light']!,
//                             onPressed: () {
//                               updateOrderStatus(
//                                 context,
//                                 widget.waybillNos,
//                                 Constants.orderKeys['partiallyDelivered']!,
//                                 "Order partially delivered",
//                                 progress,
//                                 refresh: widget.refresh,
//                                 otherDetails: {
//                                   "collected_cod": int.parse(_codController.text),
//                                   "reason": selectedReason,
//                                 },
//                                 onSuccess: () {
//                                   Navigator.of(context).pop();
//                                 },
//                               );
//                             },
//                             horizontalPadding: 50,
//                           )
//                         ],
//                       ),
//                     );
//                   } else {
//                     return LoadingIndicator();
//                   }
//                 }),
//           );
//         },
//       ),
//     );
//   }
// }





// import 'dart:io';
// import 'package:curfox/helpers/colors.dart';
// import 'package:curfox/helpers/constants.dart';
// import 'package:curfox/infrastructure/models/app/callbacks.dart';
// import 'package:curfox/infrastructure/models/app/menuItem.dart';
// import 'package:curfox/infrastructure/models/data/reason.dart';
// import 'package:curfox/infrastructure/services/resourceService.dart';
// import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
// import 'package:curfox/screens/widgets/customDropdown.dart';
// import 'package:curfox/screens/widgets/loadingIndicator.dart';
// import 'package:curfox/screens/widgets/roundedButton.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_progress_hud/flutter_progress_hud.dart';
// import 'package:image_picker/image_picker.dart';

// import '../components/layout.dart';
// import '../../widgets/modalBottomSheet.dart';

// class OrderDeliveryPartial extends StatefulWidget {
//   const OrderDeliveryPartial(
//       {Key? key, required this.waybillNos, required this.refresh})
//       : super(key: key);
//   final List<String> waybillNos;
//   final Function refresh;

//   @override
//   _OrderDeliveryPartialState createState() => _OrderDeliveryPartialState();
// }

// class _OrderDeliveryPartialState extends State<OrderDeliveryPartial> {
//   TextEditingController _codController = new TextEditingController();
//   late Future<List<Reason>> future;
//   dynamic progress;
//   String selectedReason = "";

//   // Proof Images
//   List<File> proofImages = [];
//   final int maxImages = 4;

//   @override
//   void initState() {
//     super.initState();
//     future = ResourceService.fetchReasonList('key_14');
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     _codController.dispose();
//   }

//   // Add image
//   void _addImage(File image) {
//     if (proofImages.length < maxImages) {
//       setState(() {
//         proofImages.add(image);
//       });
//     }
//   }

//   // Remove image
//   void _removeImage(int index) {
//     setState(() {
//       proofImages.removeAt(index);
//     });
//   }

//   // Open picker options
//   void _showImagePicker() {
//     if (proofImages.length >= maxImages) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Maximum $maxImages images allowed'),
//           backgroundColor: AppColors.primary,
//         ),
//       );
//       return;
//     }
//     _showImagePickerOptions(context, _addImage);
//   }

//   // Picker options
//   void _showImagePickerOptions(BuildContext context, FileCallback setImage) {
//     final picker = ImagePicker();
//     showModalSheet(
//       context,
//       [
//         MenuItem(
//           icon: Icons.camera_alt,
//           iconSize: 25,
//           itemName: "Camera",
//           color: AppColors.gray['darker'],
//           onTap: () async {
//             Navigator.of(context).pop();
//             final pickedFile =
//                 await picker.getImage(source: ImageSource.camera);
//             if (pickedFile != null) {
//               File imageFile = File(pickedFile.path);
//               // Check file size (5MB = 5 * 1024 * 1024 bytes)
//               int fileSize = await imageFile.length();
//               int maxFileSize = 5 * 1024 * 1024; // 5MB in bytes
              
//               if (fileSize > maxFileSize) {
//                 // Show error message with popup
//                 await showCoolAlert(context, false, 'File too large. Max 5 MB');
//                 return;
//               }
              
//               setImage(imageFile);
//             }
//           },
//         ),
//         MenuItem(
//           icon: Icons.storage,
//           iconSize: 25,
//           itemName: "Gallery",
//           color: AppColors.gray['darker'],
//           onTap: () async {
//             Navigator.of(context).pop();
//             final pickedFile =
//                 await picker.getImage(source: ImageSource.gallery);
//             if (pickedFile != null) {
//               File imageFile = File(pickedFile.path);
//               // Check file size (5MB = 5 * 1024 * 1024 bytes)
//               int fileSize = await imageFile.length();
//               int maxFileSize = 5 * 1024 * 1024; // 5MB in bytes
              
//               if (fileSize > maxFileSize) {
//                 // Show error message with popup
//                 await showCoolAlert(context, false, 'File too large. Max 5 MB');
//                 return;
//               }
              
//               setImage(imageFile);
//             }
//           },
//         ),
//       ],
//       200,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ProgressHUD(
//       child: Builder(
//         builder: (context) {
//           progress = ProgressHUD.of(context);
//           return OrderDetailLayout(
//             appBarTitle: "PARTIAL DELIVERY",
//             imgFromTop: 280,
//             onBackPressed: () {
//               Navigator.of(context).pop();
//             },
//             child: FutureBuilder(
//                 future: future,
//                 builder: (BuildContext context,
//                     AsyncSnapshot<List<Reason>> snapshot) {
//                   if (snapshot.hasData) {
//                     return SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Text(
//                             "COD(Rs.)",
//                             style: TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 25,
//                                 fontWeight: FontWeight.w800),
//                           ),
//                           SizedBox(height: 30),
//                           Container(
//                             width: MediaQuery.of(context).size.width * 0.65,
//                             child: TextField(
//                               controller: _codController,
//                               decoration: InputDecoration(
//                                 contentPadding:
//                                     EdgeInsets.fromLTRB(25, 10, 25, 10),
//                                 enabledBorder: const OutlineInputBorder(
//                                   borderRadius:
//                                       BorderRadius.all(Radius.circular(10)),
//                                   borderSide: const BorderSide(
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                                 focusedBorder: const OutlineInputBorder(
//                                   borderRadius:
//                                       BorderRadius.all(Radius.circular(10)),
//                                   borderSide: const BorderSide(
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                                 hintStyle: TextStyle(
//                                     color: Colors.black.withOpacity(0.67),
//                                     fontSize: 16),
//                                 hintText: 'Enter collected COD',
//                               ),
//                               style: TextStyle(
//                                   color: Colors.black.withOpacity(0.85),
//                                   fontSize: 16),
//                               keyboardType: TextInputType.number,
//                             ),
//                           ),
//                           SizedBox(height: 30),

//                           // Dropdown for Reason
//                           CustomDropdown(
//                             selectedValue:
//                                 selectedReason != "" ? selectedReason : null,
//                             itemList: snapshot.data
//                                 ?.map<DropdownMenuItem<String>>((Reason value) {
//                               return DropdownMenuItem<String>(
//                                 value: value.name,
//                                 child: Container(
//                                   width: 180,
//                                   child: Text(
//                                     value.name,
//                                     style: TextStyle(
//                                         color: Colors.black, fontSize: 16),
//                                   ),
//                                 ),
//                               );
//                             }).toList(),
//                             hint: "Select Reason",
//                             onChanged: (value) {
//                               setState(() {
//                                 selectedReason = value!;
//                               });
//                             },
//                           ),
//                           SizedBox(height: 30),

//                           // === Proof Images Section ===
//                           Container(
//                             padding: EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: Colors.grey[50],
//                               borderRadius: BorderRadius.circular(8),
//                               border: Border.all(color: Colors.grey[300]!),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Icon(Icons.camera_alt_outlined,
//                                         color: AppColors.primary, size: 20),
//                                     SizedBox(width: 8),
//                                     Text(
//                                       "Add Proof Images (Optional)",
//                                       style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w600,
//                                         color: Colors.black87,
//                                       ),
//                                     ),
//                                     Spacer(),
//                                     Text(
//                                       "${proofImages.length}/$maxImages",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         color: Colors.grey[600],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(height: 12),

//                                 Container(
//                                   height: 100,
//                                   child: ListView.builder(
//                                     scrollDirection: Axis.horizontal,
//                                     itemCount: proofImages.length +
//                                         (proofImages.length < maxImages ? 1 : 0),
//                                     itemBuilder: (context, index) {
//                                       if (index == proofImages.length &&
//                                           proofImages.length < maxImages) {
//                                         // Add button
//                                         return GestureDetector(
//                                           onTap: _showImagePicker,
//                                           child: Container(
//                                             width: 80,
//                                             margin: EdgeInsets.only(right: 8),
//                                             decoration: BoxDecoration(
//                                               color: Colors.white,
//                                               borderRadius:
//                                                   BorderRadius.circular(8),
//                                               border: Border.all(
//                                                 color: AppColors.primary,
//                                                 width: 2,
//                                               ),
//                                             ),
//                                             child: Column(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.center,
//                                               children: [
//                                                 Icon(Icons.add_a_photo,
//                                                     color: AppColors.primary,
//                                                     size: 30),
//                                                 SizedBox(height: 4),
//                                                 Text(
//                                                   "Add Photo",
//                                                   style: TextStyle(
//                                                     fontSize: 10,
//                                                     color: AppColors.primary,
//                                                     fontWeight: FontWeight.w500,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         );
//                                       }

//                                       // Display image
//                                       return Container(
//                                         width: 80,
//                                         margin: EdgeInsets.only(right: 8),
//                                         child: Stack(
//                                           children: [
//                                             ClipRRect(
//                                               borderRadius:
//                                                   BorderRadius.circular(8),
//                                               child: Image.file(
//                                                 proofImages[index],
//                                                 width: 80,
//                                                 height: 80,
//                                                 fit: BoxFit.cover,
//                                               ),
//                                             ),
//                                             Positioned(
//                                               top: 4,
//                                               right: 4,
//                                               child: GestureDetector(
//                                                 onTap: () =>
//                                                     _removeImage(index),
//                                                 child: Container(
//                                                   padding: EdgeInsets.all(2),
//                                                   decoration: BoxDecoration(
//                                                     color: Colors.red,
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             12),
//                                                   ),
//                                                   child: Icon(Icons.close,
//                                                       color: Colors.white,
//                                                       size: 16),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(height: 30),

//                           // Submit Button
//                           RoundedButton(
//                             text: 'SUBMIT',
//                             buttonColor: AppColors.orange['light']!,
//                             onPressed: () {
//                               Map<String, dynamic> otherDetails = {
//                                 "collected_cod":
//                                     int.tryParse(_codController.text) ?? 0,
//                                 "reason": selectedReason,
//                               };

//                               if (proofImages.isNotEmpty) {
//                                 otherDetails['proofImages'] = proofImages;
//                               }

//                               updateOrderStatus(
//                                 context,
//                                 widget.waybillNos,
//                                 Constants.orderKeys['partiallyDelivered']!,
//                                 "Order partially delivered",
//                                 progress,
//                                 refresh: widget.refresh,
//                                 otherDetails: otherDetails,
//                                 onSuccess: () {
//                                   Navigator.of(context).pop();
//                                 },
//                               );
//                             },
//                             horizontalPadding: 50,
//                           ),
//                         ],
//                       ),
//                     );
//                   } else {
//                     return LoadingIndicator();
//                   }
//                 }),
//           );
//         },
//       ),
//     );
//   }
// }



import 'dart:io';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/app/callbacks.dart';
import 'package:curfox/infrastructure/models/app/menuItem.dart';
import 'package:curfox/infrastructure/models/data/reason.dart';
import 'package:curfox/infrastructure/services/resourceService.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/widgets/customDropdown.dart';
import 'package:curfox/screens/widgets/loadingIndicator.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:image_picker/image_picker.dart';

import '../components/layout.dart';
import '../../widgets/modalBottomSheet.dart';
import '../../widgets/alertDialog.dart';

class OrderDeliveryPartial extends StatefulWidget {
  const OrderDeliveryPartial(
      {Key? key, required this.waybillNos, required this.refresh})
      : super(key: key);
  final List<String> waybillNos;
  final Function refresh;

  @override
  _OrderDeliveryPartialState createState() => _OrderDeliveryPartialState();
}

class _OrderDeliveryPartialState extends State<OrderDeliveryPartial> {
  TextEditingController _codController = new TextEditingController();
  late Future<List<Reason>> future;
  dynamic progress;
  String selectedReason = "";

  // Proof Images
  List<File> proofImages = [];
  final int maxImages = 4;

  @override
  void initState() {
    super.initState();
    future = ResourceService.fetchReasonList('key_14');
  }

  @override
  void dispose() {
    super.dispose();
    _codController.dispose();
  }

  // Add image
  void _addImage(File image) {
    if (proofImages.length < maxImages) {
      setState(() {
        proofImages.add(image);
      });
    }
  }

  // Remove image
  void _removeImage(int index) {
    setState(() {
      proofImages.removeAt(index);
    });
  }

  // Open picker options
  void _showImagePicker() {
    if (proofImages.length >= maxImages) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Maximum $maxImages images allowed'),
          backgroundColor: AppColors.primary,
        ),
      );
      return;
    }
    _showImagePickerOptions(context, _addImage);
  }

  // Picker options
  void _showImagePickerOptions(BuildContext context, FileCallback setImage) {
    final picker = ImagePicker();
    showModalSheet(
      context,
      [
        MenuItem(
          icon: Icons.camera_alt,
          iconSize: 25,
          itemName: "Camera",
          color: AppColors.gray['darker'],
          onTap: () async {
            Navigator.of(context).pop();
            final pickedFile =
                await picker.getImage(source: ImageSource.camera);
            if (pickedFile != null) {
              File imageFile = File(pickedFile.path);
              // Check file size (5MB = 5 * 1024 * 1024 bytes)
              int fileSize = await imageFile.length();
              int maxFileSize = 5 * 1024 * 1024; // 5MB in bytes
              
              if (fileSize > maxFileSize) {
                // Show error message with popup
                await showCoolAlert(context, false, 'File too large. Max 5 MB');
                return;
              }
              
              setImage(imageFile);
            }
          },
        ),
        MenuItem(
          icon: Icons.storage,
          iconSize: 25,
          itemName: "Gallery",
          color: AppColors.gray['darker'],
          onTap: () async {
            Navigator.of(context).pop();
            final pickedFile =
                await picker.getImage(source: ImageSource.gallery);
            if (pickedFile != null) {
              File imageFile = File(pickedFile.path);
              // Check file size (5MB = 5 * 1024 * 1024 bytes)
              int fileSize = await imageFile.length();
              int maxFileSize = 5 * 1024 * 1024; // 5MB in bytes
              
              if (fileSize > maxFileSize) {
                // Show error message with popup
                await showCoolAlert(context, false, 'File too large. Max 5 MB');
                return;
              }
              
              setImage(imageFile);
            }
          },
        ),
      ],
      200,
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isMaxImagesReached = proofImages.length >= maxImages;
    
    return ProgressHUD(
      child: Builder(
        builder: (context) {
          progress = ProgressHUD.of(context);
          return OrderDetailLayout(
            appBarTitle: "PARTIAL DELIVERY",
            imgFromTop: 280,
            onBackPressed: () {
              Navigator.of(context).pop();
            },
            child: FutureBuilder(
                future: future,
                builder: (BuildContext context,
                    AsyncSnapshot<List<Reason>> snapshot) {
                  if (snapshot.hasData) {
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "COD(Rs.)",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 25,
                                fontWeight: FontWeight.w800),
                          ),
                          SizedBox(height: 30),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.65,
                            child: TextField(
                              controller: _codController,
                              decoration: InputDecoration(
                                contentPadding:
                                    EdgeInsets.fromLTRB(25, 10, 25, 10),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  borderSide: const BorderSide(
                                    color: Colors.black,
                                  ),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  borderSide: const BorderSide(
                                    color: Colors.black,
                                  ),
                                ),
                                hintStyle: TextStyle(
                                    color: Colors.black.withOpacity(0.67),
                                    fontSize: 16),
                                hintText: 'Enter collected COD',
                              ),
                              style: TextStyle(
                                  color: Colors.black.withOpacity(0.85),
                                  fontSize: 16),
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          SizedBox(height: 30),

                          // Dropdown for Reason
                          CustomDropdown(
                            selectedValue:
                                selectedReason != "" ? selectedReason : null,
                            itemList: snapshot.data
                                ?.map<DropdownMenuItem<String>>((Reason value) {
                              return DropdownMenuItem<String>(
                                value: value.name,
                                child: Container(
                                  width: 180,
                                  child: Text(
                                    value.name,
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 16),
                                  ),
                                ),
                              );
                            }).toList(),
                            hint: "Select Reason",
                            onChanged: (value) {
                              setState(() {
                                selectedReason = value!;
                              });
                            },
                          ),
                          SizedBox(height: 30),

                          // === Proof Images Section with Visual Indicator ===
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    // Icon(Icons.camera_alt_outlined,
                                    //     color: AppColors.primary, size: 20),
                                    // SizedBox(width: 8),
                                    Text(
                                      "Upload Proof Images (Optional)",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    Spacer(),
                                    Text(
                                      "${proofImages.length}/$maxImages",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                                
                                // Show max limit reached message
                                if (isMaxImagesReached) ...[
                                  SizedBox(height: 8),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.red[100],
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: Colors.red[300]!),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.info_outline, 
                                            color: Colors.red[700], size: 16),
                                        SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            "Maximum image limit reached ($maxImages/$maxImages)",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.red[700],
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                
                                SizedBox(height: 12),

                                Container(
                                  height: 100,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: proofImages.length +
                                        (proofImages.length < maxImages ? 1 : 0),
                                    itemBuilder: (context, index) {
                                      if (index == proofImages.length &&
                                          proofImages.length < maxImages) {
                                        // Add button
                                        return GestureDetector(
                                          onTap: _showImagePicker,
                                          child: Container(
                                            width: 80,
                                            margin: EdgeInsets.only(right: 8),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                color: AppColors.primary,
                                                width: 2,
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(Icons.add_a_photo,
                                                    color: AppColors.primary,
                                                    size: 30),
                                                SizedBox(height: 4),
                                                Text(
                                                  "Add Photo",
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: AppColors.primary,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }

                                      // Display image
                                      return Container(
                                        width: 80,
                                        margin: EdgeInsets.only(right: 8),
                                        child: Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: Image.file(
                                                proofImages[index],
                                                width: 80,
                                                height: 80,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Positioned(
                                              top: 4,
                                              right: 4,
                                              child: GestureDetector(
                                                onTap: () =>
                                                    _removeImage(index),
                                                child: Container(
                                                  padding: EdgeInsets.all(2),
                                                  decoration: BoxDecoration(
                                                    color: Colors.red,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Icon(Icons.close,
                                                      color: Colors.white,
                                                      size: 16),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 30),

                          // Submit Button
                          RoundedButton(
                            text: proofImages.isNotEmpty 
                                ? 'SUBMIT' 
                                : 'SUBMIT',
                            buttonColor: AppColors.orange['light']!,
                            onPressed: () {
                              // Debug: Log partial delivery with images
                              print("=== PARTIAL DELIVERY DEBUG ===");
                              print("COD amount: ${_codController.text}");
                              print("Reason: $selectedReason");
                              print("Number of proof images: ${proofImages.length}");
                              
                              Map<String, dynamic> otherDetails = {
                                "collected_cod":
                                    int.tryParse(_codController.text) ?? 0,
                                "reason": selectedReason,
                              };

                              if (proofImages.isNotEmpty) {
                                otherDetails['proofImages'] = proofImages;
                                print("Added ${proofImages.length} proof images to otherDetails");
                              } else {
                                print("No proof images to upload");
                              }
                              
                              print("Calling updateOrderStatus for partial delivery...");
                              updateOrderStatus(
                                context,
                                widget.waybillNos,
                                Constants.orderKeys['partiallyDelivered']!,
                                "Order partially delivered",
                                progress,
                                refresh: widget.refresh,
                                otherDetails: otherDetails,
                                onSuccess: () {
                                  print("✅ Partial delivery completed successfully");
                                  Navigator.of(context).pop();
                                },
                              );
                            },
                            horizontalPadding: 50,
                          ),
                        ],
                      ),
                    );
                  } else {
                    return LoadingIndicator();
                  }
                }),
          );
        },
      ),
    );
  }
}