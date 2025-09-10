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

class OrderReturn extends StatefulWidget {
  const OrderReturn({Key? key, required this.waybillNos, required this.refresh})
      : super(key: key);
  final List<String> waybillNos;
  final Function refresh;

  @override
  _OrderReturnState createState() => _OrderReturnState();
}

class _OrderReturnState extends State<OrderReturn> {
  late Future<List<Reason>> future;
  dynamic progress;
  String selectedReason = "";

  List<File> proofImages = [];
  final int maxImages = 4;

  @override
  void initState() {
    super.initState();
    future = ResourceService.fetchReasonList('key_15');
  }

  void _addImage(File image) {
    if (proofImages.length < maxImages) {
      setState(() {
        proofImages.add(image);
      });
    }
  }

  void _removeImage(int index) {
    setState(() {
      proofImages.removeAt(index);
    });
  }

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

  void _showImagePickerOptions(BuildContext context, Function(File) setImage) {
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
              setImage(File(pickedFile.path));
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
              setImage(File(pickedFile.path));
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
            appBarTitle: "RETURN",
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
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Reason",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 25,
                                fontWeight: FontWeight.w800),
                          ),
                          SizedBox(height: 30),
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
                                    Icon(Icons.camera_alt_outlined,
                                        color: AppColors.primary, size: 20),
                                    SizedBox(width: 8),
                                    Text(
                                      "Add Proof Images (Optional)",
                                      style: TextStyle(
                                        fontSize: 16,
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
                          SizedBox(height: 20),
                          RoundedButton(
                            text: proofImages.isNotEmpty 
                                ? 'SUBMIT (${proofImages.length} images)' 
                                : 'SUBMIT',
                            buttonColor: AppColors.red['light']!,
                            onPressed: () {
                              Map<String, dynamic> otherDetails = {
                                "reason": selectedReason,
                              };

                              if (proofImages.isNotEmpty) {
                                otherDetails['proofImages'] = proofImages;
                              } 
                              updateOrderStatus(
                                context,
                                widget.waybillNos,
                                Constants.orderKeys['returned']!,
                                "Order returned",
                                progress,
                                refresh: widget.refresh,
                                otherDetails: otherDetails,
                                onSuccess: () {
                                  Navigator.of(context).pop();
                                },
                              );
                            },
                            horizontalPadding: 50,
                          )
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