import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:curfox/helpers/colors.dart';
import 'package:curfox/screens/orders/components/layout.dart';
import 'package:curfox/screens/orders/mixins/commonFunctions.dart';
import 'package:curfox/screens/widgets/alertDialog.dart';
import 'package:curfox/screens/widgets/roundedButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:signature/signature.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../widgets/modalBottomSheet.dart';
import 'package:curfox/infrastructure/models/app/menuItem.dart';

class OrderDelivery extends StatefulWidget {
  const OrderDelivery({
    Key? key,
    required this.waybillNos,
    required this.refresh,
    required this.deliveryKey,
  }) : super(key: key);
  
  final List<String> waybillNos;
  final Function refresh;
  final String deliveryKey;

  @override
  _OrderDeliveryState createState() => _OrderDeliveryState();
}

class _OrderDeliveryState extends State<OrderDelivery> {
  dynamic progress;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _idController = TextEditingController();
  TextEditingController _weightController = TextEditingController();

  final SignatureController _controller = SignatureController(
    penStrokeWidth: 1,
    penColor: Colors.red,
    exportBackgroundColor: Colors.blue,
  );

  // Proof Images
  List<File> proofImages = [];
  final int maxImages = 4;

  Future<File> writeToFile(Uint8List? byteList) async {
    Directory tempDir = await getTemporaryDirectory();
    String tempPath = tempDir.path;
    var filePath = '$tempPath/file_01.png';
    File file = await File(filePath).writeAsBytes(byteList!);
    return file;
  }

  Widget buildTextField(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.fromLTRB(20, 5, 20, 5),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(5.0)),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(5.0)),
          borderSide: BorderSide(color: Colors.grey),
        ),
        hintText: hint,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => print('Signature updated'));
  }

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _idController.dispose();
    _weightController.dispose();
    _controller.dispose();
  }

  // === Proof Image Handlers ===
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
            final pickedFile = await picker.getImage(source: ImageSource.camera);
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
            final pickedFile = await picker.getImage(source: ImageSource.gallery);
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
      child: Builder(builder: (context) {
        progress = ProgressHUD.of(context);
        return OrderDetailLayout(
          appBarTitle: "DELIVERY",
          imgFromTop: widget.deliveryKey == 'key_7' ? 760 : 650,
          onBackPressed: () {
            Navigator.of(context).pop();
          },
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Receiver Name",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 20),
                buildTextField('Enter the name', _nameController),
                SizedBox(height: 20),
                Text(
                  "Receiver ID",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 20),
                buildTextField('Enter the ID', _idController),
                SizedBox(height: 20),
                
                // Conditional Weight Field
                widget.deliveryKey == 'key_7'
                    ? Column(
                        children: [
                          Text(
                            "Order Weights",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 20),
                          buildTextField('Enter the Weight', _weightController),
                          SizedBox(height: 20),
                        ],
                      )
                    : Container(),

                // Signature Section
                Text(
                  "Signature",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          topLeft: Radius.circular(10),
                        ),
                        child: Signature(
                          controller: _controller,
                          height: 150,
                          width: MediaQuery.of(context).size.width * 0.8,
                          backgroundColor: Colors.grey.shade400,
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          ),
                          color: Colors.black,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            TextButton(
                              child: Text("DONE"),
                              onPressed: () async {
                                if (_controller.isNotEmpty) {
                                  final Uint8List? data = await _controller.toPngBytes();
                                  if (data != null) {
                                    await Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (BuildContext context) {
                                          return Scaffold(
                                            appBar: AppBar(),
                                            body: Center(
                                              child: Container(
                                                color: Colors.grey[300],
                                                child: Image.memory(data),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                            TextButton(
                              child: Text("CLEAR"),
                              onPressed: () {
                                setState(() => _controller.clear());
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 20),
                
                // === Proof Images Section ===
                Container(
                  padding: EdgeInsets.all(16),
                  margin: EdgeInsets.only(bottom: 20),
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
                          // Icon(
                          //   Icons.camera_alt_outlined,
                          //   color: AppColors.primary,
                          //   size: 20,
                          // ),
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
                      SizedBox(height: 12),
                      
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
                      
                      // Image Grid
                      Container(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: proofImages.length + (proofImages.length < maxImages ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == proofImages.length && proofImages.length < maxImages) {
                              // Add button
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

                            // Display image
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
                
                SizedBox(height: 10),
                RoundedButton(
                  text: proofImages.isNotEmpty 
                      ? 'CONFIRM DELIVERY' 
                      : 'CONFIRM DELIVERY',
                  buttonColor: AppColors.primary,
                  onPressed: () async {
                    if (_nameController.text != "") {
                      // Debug: Log delivery confirmation with images
                      print("=== CONFIRM DELIVERY DEBUG ===");
                      print("Receiver name: ${_nameController.text}");
                      print("Number of proof images: ${proofImages.length}");
                      
                      for (int i = 0; i < proofImages.length; i++) {
                        print("Proof image $i: ${proofImages[i].path}");
                        print("File size: ${await proofImages[i].length()} bytes");
                        print("File exists: ${await proofImages[i].exists()}");
                      }
                      
                      Uint8List? pngBytes = await _controller.toPngBytes();
                      dynamic signature;
                      if (pngBytes != null) {
                        signature = await writeToFile(pngBytes);
                      }

                      Map<String, dynamic> otherDetails = {
                        "receiver_name": _nameController.text,
                        "receiver_id": _idController.text,
                        "weight": _weightController.text != ""
                            ? _weightController.text
                            : "1",
                      };
                      
                      if (proofImages.isNotEmpty) {
                        otherDetails['proofImages'] = proofImages;
                        print("Added ${proofImages.length} proof images to otherDetails");
                      } else {
                        print("No proof images to upload");
                      }
                      
                      print("Calling updateOrderStatus for delivery...");
                      updateOrderStatus(
                        context,
                        widget.waybillNos,
                        widget.deliveryKey,
                        "Order delivered",
                        progress,
                        refresh: widget.refresh,
                        otherDetails: otherDetails,
                        signature: signature,
                        onSuccess: () {
                          print("✅ Delivery confirmation completed successfully");
                          Navigator.of(context).pop();
                        },
                      );
                    } else {
                      await showCoolAlert(context, false,
                          "Please fill in the receiver's name");
                    }
                  },
                  horizontalPadding: 50,
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}