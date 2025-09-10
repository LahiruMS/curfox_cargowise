import 'dart:io';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/infrastructure/models/app/callbacks.dart';
import 'package:curfox/infrastructure/models/app/menuItem.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../widgets/modalBottomSheet.dart';

class ConfirmPickup extends StatefulWidget {
  const ConfirmPickup({Key? key, required this.waybillNo, required this.refresh, this.progress}) : super(key: key);
  
  final String waybillNo;
  final Function refresh;
  final dynamic progress;

  @override
  _ConfirmPickupState createState() => _ConfirmPickupState();
}

class _ConfirmPickupState extends State<ConfirmPickup> {
  List<File> proofImages = [];
  final int maxImages = 4;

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
            final pickedFile = await picker.getImage(source: ImageSource.camera);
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
            final pickedFile = await picker.getImage(source: ImageSource.gallery);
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
    return Container(
      child: Column(
        children: [
          Text(
            "PENDING",
            style: TextStyle(
              color: Colors.black, 
              fontSize: 30, 
              fontWeight: FontWeight.w900
            ),
          ),

          SizedBox(height: 20),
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
                    Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.primary,
                      size: 20,
                    ),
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
                SizedBox(height: 8),

                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.orange[200]!),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Colors.orange[700],
                        size: 16,
                      ),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          "Note: Backend may not support images for pickup. Will fallback gracefully.",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 12),

                if (proofImages.isNotEmpty || proofImages.length < maxImages)
                  Container(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: proofImages.length + (proofImages.length < maxImages ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == proofImages.length && proofImages.length < maxImages) {
                          return GestureDetector(
                            onTap: _showImagePicker,
                            child: Container(
                              width: 80,
                              margin: EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: AppColors.primary,
                                  style: BorderStyle.solid,
                                  width: 2,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo,
                                    color: AppColors.primary,
                                    size: 30,
                                  ),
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
                                borderRadius: BorderRadius.circular(8),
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
                                  onTap: () => _removeImage(index),
                                  child: Container(
                                    padding: EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.close,
                                      color: Colors.white,
                                      size: 16,
                                    ),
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
                ? 'CONFIRM PICKUP (${proofImages.length} images)' 
                : 'CONFIRM PICKUP',
            buttonColor: AppColors.primary,
            onPressed: () async {
              Map<String, dynamic> otherDetails = {};
              if (proofImages.isNotEmpty) {
                otherDetails['proofImages'] = proofImages;
              } else {
              }

              updateOrderStatus(
                context, 
                [widget.waybillNo], 
                Constants.orderKeys['pickedUp']!, 
                "Order picked up", 
                widget.progress, 
                refresh: widget.refresh, 
                otherDetails: otherDetails, 
                onSuccess: () {
                }
              );
            }
          ),

        ],
      ),
    );
  }
}