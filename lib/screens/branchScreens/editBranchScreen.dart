import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/app_utils/helpers/textFormField.dart';
import 'package:flutter/material.dart';

import '../../app_utils/helpers/fontFamily.dart';
import '../../app_utils/helpers/text.dart';

class EditBranchScreen extends StatefulWidget {
  const EditBranchScreen({super.key});

  @override
  State<EditBranchScreen> createState() => _EditBranchScreenState();
}

class _EditBranchScreenState extends State<EditBranchScreen> {
  var branchNameController = TextEditingController();
  var branchCodeController = TextEditingController();
  var branchLocationController = TextEditingController();
  var branchAddressController = TextEditingController();
  var branchPhoneController = TextEditingController();
  var branchImageUrlController = TextEditingController();

  var blockNameController = TextEditingController();
  var blockFloorController = TextEditingController();

  // List for storing added blocks
  List<Map<String, dynamic>> blocks = [];

  void addBlock() {
    if (blockNameController.text.isEmpty ||
        blockFloorController.text.isEmpty) return;

    setState(() {
      blocks.add({
        "name": blockNameController.text.trim(),
        "floors": blockFloorController.text.trim(),
      });
    });

    blockNameController.clear();
    blockFloorController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundColor,
      appBar: AppBar(
        backgroundColor: appBackgroundColor,
        centerTitle: true,
        title: text(
          "Add Branch",
          fontSize: 20,
          fontWeight: FontWeight.w600,
          textColor: primaryColor,
          fontFamily: FontFamily.poppinsBold,
          isCentered: true,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Branch Name
              CustomTextFormField(
                  controller: branchNameController,
                  hintText: "Branch Name"),
              SizedBox(height: 10),

              // Branch Code
              CustomTextFormField(
                  controller: branchCodeController,
                  hintText: "Branch Code"),
              SizedBox(height: 10),

              // Branch Location
              CustomTextFormField(
                  controller: branchLocationController,
                  hintText: "Location"),
              SizedBox(height: 10),

              // Branch Address
              CustomTextFormField(
                  controller: branchAddressController,
                  hintText: "Address"),
              SizedBox(height: 10),

              // Phone
              CustomTextFormField(
                  controller: branchPhoneController,
                  hintText: "Phone"),
              SizedBox(height: 10),

              // Image URL
              CustomTextFormField(
                  controller: branchImageUrlController,
                  hintText: "Image URL"),
              SizedBox(height: 15),

              // Block Code
              text("Block",
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  textColor: primaryColor,
                  fontFamily: FontFamily.poppinsBold),

              SizedBox(height: 10),

              // BLOCK LIST VIEW
              if (blocks.isNotEmpty)
                Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.only(bottom: 12),
                  child: Wrap(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(blocks.length, (index) {
                      final b = blocks[index];

                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        margin: EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Color(0xfff3f4f6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Wrap(
                          children: [
                            Text(
                              "${b['name']} (${b['floors']} Floors)",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: primaryColor,
                              ),
                            ),

                            // Delete Button
                            InkWell(
                              onTap: () {
                                setState(() {
                                  blocks.removeAt(index);
                                });
                              },
                              child: Icon(
                                Icons.close,
                                color: greyColor,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),

              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xfff9fafb),
                  borderRadius: BorderRadius.circular(21),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: CustomTextFormField(
                          controller: blockNameController,
                          hintText: "Block Name"),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      flex: 1,
                      child: CustomTextFormField(
                          controller: blockFloorController,
                          hintText: "Floors",
                          keyboardType: TextInputType.number),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      flex: 1,
                      child: CommonButton(
                        text: "Add",
                        onPressed: addBlock,
                        fontFamily: FontFamily.poppinsMedium,
                        fontWeight: FontWeight.w600,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Save & Cancel Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CommonButton(
                    text: "Save",
                    onPressed: () {},
                    fontFamily: FontFamily.poppinsMedium,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                  SizedBox(width: 10),
                  CommonButton(
                    text: "Cancel",
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    fontFamily: FontFamily.poppinsMedium,
                    fontWeight: FontWeight.w600,
                    color: greyColor,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
