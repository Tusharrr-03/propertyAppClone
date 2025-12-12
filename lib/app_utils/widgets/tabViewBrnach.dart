import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/fontFamily.dart';
import '../helpers/text.dart';
import '../helpers/textFormField.dart';

class BranchForm extends StatefulWidget {
  final TextEditingController residentialController;
  final TextEditingController locationController;
  final TextEditingController addressController;
  final TextEditingController phoneController;
  final TextEditingController blockController;
  final TextEditingController floorController;
  final String buttonTitle;
  final List<Map<String, dynamic>> cityList;
  final String? selectedCity;
  final List<Map<String, dynamic>> propertyTypeList;
  final String? selectedPropertyType;
  final bool isPropertyTypeLoading;
  final ValueChanged<String?>? onPropertyTypeChanged;



  final bool isCityLoading;
  final ValueChanged<String?> onCityChanged;

  final bool showCityDropdown;
  final bool showHostelDropdown; // PG/Hostel
  final bool showImagesButton;
  final VoidCallback? onPressed;

  const BranchForm({
    super.key,
    required this.residentialController,
    required this.locationController,
    required this.addressController,
    required this.phoneController,
    required this.blockController,
    required this.floorController,
    required this.buttonTitle,

    required this.cityList,
    required this.selectedCity,
    required this.isCityLoading,
    required this.onCityChanged,

    this.propertyTypeList = const [],
    this.selectedPropertyType,
    this.isPropertyTypeLoading = false,
    this.onPropertyTypeChanged,


    this.showCityDropdown = true,
    this.showImagesButton = false,
    this.showHostelDropdown = false,
    this.onPressed,
  });

  @override
  State<BranchForm> createState() => _BranchFormState();
}

class _BranchFormState extends State<BranchForm> {
  List<Map<String, dynamic>> blocks = [];
  bool isChecked = false;

  String? hostelType;

  void addBlock() {
    if (widget.blockController.text.isEmpty ||
        widget.floorController.text.isEmpty) return;

    setState(() {
      blocks.add({
        "name": widget.blockController.text.trim(),
        "floors": widget.floorController.text.trim(),
      });
    });

    widget.blockController.clear();
    widget.floorController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dynamic Name Label Residential and Pg/Hostel Name
          text(
            widget.showHostelDropdown ? "PG / Hostel Name" : "Residential Name",
            fontFamily: FontFamily.poppinsBold,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 10),
          CustomTextFormField(
            controller: widget.residentialController,
            keyboardType: TextInputType.text,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Residential name is required";
              }
              return null;
            },

          ),
          const SizedBox(height: 15),

          // PG / Hostel Dropdown
          if (widget.showHostelDropdown) ...[
            text(
              "PG / Hostel Type",
              fontFamily: FontFamily.poppinsBold,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 10),
            widget.isPropertyTypeLoading
                ? const CircularProgressIndicator()
                : DropdownButtonFormField<String>(
              value: widget.selectedPropertyType,
              decoration: InputDecoration(
                labelText: "Select Type",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: [
                const DropdownMenuItem<String>(
                  value: null,
                  child: Text("Select Type"),
                ),
                ...widget.propertyTypeList.map((type) {
                  return DropdownMenuItem<String>(
                    value: type['value'],
                    child: Text(type['value']),
                  );
                }).toList(),
              ],
              onChanged: widget.onPropertyTypeChanged,
              validator: (value) => value == null ? "Type is required" : null,
            ),
            const SizedBox(height: 15),
          ],

          // City dropdown (optional)
          if (widget.showCityDropdown) ...[
            text(
              "City",
              fontFamily: FontFamily.poppinsBold,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 10),

            widget.isCityLoading
                ? const CircularProgressIndicator()
                : DropdownButtonFormField<String>(
              value: widget.selectedCity,
              decoration: InputDecoration(
                labelText: "Select City",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: [
                const DropdownMenuItem<String>(
                  value: null,
                  child: Text("Select City"),
                ),
                ...widget.cityList.map((city) {
                  return DropdownMenuItem<String>(
                    value: city['value'],
                    child: Text(city['value']),
                  );
                }).toList(),
              ],
              onChanged: widget.onCityChanged,
              validator: (value) => value == null ? "City is required" : null,
            ),
            const SizedBox(height: 15),
          ],

          // Location
          text(
            "Location",
            fontFamily: FontFamily.poppinsBold,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 10),
          CustomTextFormField(
            controller: widget.locationController,
            keyboardType: TextInputType.text,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Location is required";
              }
              return null;
            },
          ),
          const SizedBox(height: 15),

          // Address
          text(
            "Address",
            fontFamily: FontFamily.poppinsBold,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 10),
          CustomTextFormField(
            controller: widget.addressController,
            keyboardType: TextInputType.text,
            maxLines: 3,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Address is required";
              }
              if (value.trim().length < 10) {
                return "Address must be at least 10 characters";
              }
              return null;
            },
          ),
          const SizedBox(height: 15),

          // Phone
          text(
            "Phone",
            fontFamily: FontFamily.poppinsBold,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 10),
          CustomTextFormField(
            controller: widget.phoneController,
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Phone number is required";
              }
              if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                return "Phone must contain only digits";
              }
              if (value.length != 10) {
                return "Phone number must be 10 digits";
              }
              return null;
            },
          ),
          const SizedBox(height: 15),

          // Added blocks list
          if (blocks.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 12),
              child: Wrap(
                children: List.generate(blocks.length, (index) {
                  final b = blocks[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xfff3f4f6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${b['name']} (${b['floors']} Floors)",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(width: 6),
                        InkWell(
                          onTap: () {
                            setState(() => blocks.removeAt(index));
                          },
                          child: Icon(
                            Icons.close,
                            color: greyColor,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),

          const SizedBox(height: 10),

          // Add Block Input Section
          text(
            "Floor & Blocks",
            fontFamily: FontFamily.poppinsBold,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(21),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: isChecked,
                      activeColor: primaryColor,
                      checkColor: Colors.white,
                      onChanged: (value) =>
                          setState(() => isChecked = value!),
                    ),
                    Text(
                      "Add Blocks",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                isChecked
                    ? Container(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: CustomTextFormField(
                          controller: widget.blockController,
                          hintText: "Block Name",
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Floors are required";
                            }
                            final floors = int.tryParse(value);
                            if (floors == null || floors <= 0) {
                              return "Enter a valid Number of floors";
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        flex: 1,
                        child: CustomTextFormField(
                          controller: widget.floorController,
                          hintText: "Floors",
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 4),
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
                )
                    : CustomTextFormField(
                  controller: widget.floorController,
                  hintText: "Floors",
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Save Button
          Container(
            width: double.infinity,
            child: CommonButton(
              text: "${widget.buttonTitle}",
              onPressed: widget.onPressed ?? () {},
              fontFamily: FontFamily.poppinsBold,
              fontWeight: FontWeight.w600,
              color: primaryColor,
              borderRadius: BorderRadius.circular(21),
            ),
          ),
        ],
      ),
    );
  }
}
