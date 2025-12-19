import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/app_utils/helpers/fontFamily.dart';
import 'package:NG.APP.Property/app_utils/helpers/text.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/core/apiUtils/apiHelper.dart';
import '../features/core/apiUtils/appUrls.dart';
import '../features/core/sharedPrefs/spUtils.dart';

class RoomViewScreen extends StatefulWidget {
  final int branchId;
  final dynamic blockId;
  RoomViewScreen({super.key, required this.branchId, required this.blockId});

  @override
  State<RoomViewScreen> createState() => _RoomViewScreenState();
}

class _RoomViewScreenState extends State<RoomViewScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffff7f7),
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 4,
        leading: const Icon(Icons.arrow_back),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            text('Sunrise PG', fontSize: 16, textColor: whiteColor),
            text('🏠 Room Management', fontSize: 11, textColor: whiteColor),
          ],
        ),
        actions: const [
          Padding(padding: EdgeInsets.only(right: 12), child: Icon(Icons.menu)),
        ],
      ),
      body: Column(
        children: [
          const _FilterBar(),
          Expanded(
            child: GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width < 600 ? 1 : 2,
              childAspectRatio: 1.05,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: const [
                RoomCard(
                  room: 'Room A101',
                  floor: '1',
                  type: 'Deluxe',
                  price: '₹15,000 / Month',
                  statusText: 'Available',
                  statusColor: green,
                ),
                RoomCard(
                  room: 'Room B202',
                  floor: '2',
                  type: 'Single',
                  price: '₹15,000 / Month',
                  statusText: 'Occupied',
                  statusColor: red,
                ),
                RoomCard(
                  room: 'Room C303',
                  floor: '3',
                  type: 'Deluxe',
                  price: '₹15,000 / Month',
                  statusText: 'Maintenance',
                  statusColor: amber,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
      ),
      child: GridView.count(
        shrinkWrap: true,
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 3.5,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          _DropDown(hint: 'All Floors'),
          _DropDown(hint: 'Room Status'),
          _DropDown(hint: 'Room Type'),
          _DropDown(hint: 'Bed Status'),
        ],
      ),
    );
  }
}

class _DropDown extends StatelessWidget {
  final String hint;

  const _DropDown({required this.hint});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      items: [
        DropdownMenuItem(value: '1', child: text('Floor 1')),
        DropdownMenuItem(value: '2', child: text('Floor 2')),
        DropdownMenuItem(value: '3', child: text('Floor 3')),
      ],
      onChanged: (_) {},
    );
  }
}

class RoomCard extends StatelessWidget {
  final String room;
  final String floor;
  final String type;
  final String price;
  final String statusText;
  final Color statusColor;

  const RoomCard({
    super.key,
    required this.room,
    required this.floor,
    required this.type,
    required this.price,
    required this.statusText,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 16)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              text(
                room,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: text(
                  statusText, fontSize: 12, textColor: whiteColor
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Image.network("https://img.icons8.com/ios-filled/50/floor-plan.png", width: 20, height: 20, fit: BoxFit.cover,),
              SizedBox(width: 10,),
              text('Floor No: $floor'),  
            ],
          ),
          Row(
            children: [
              Image.network("https://img.icons8.com/ios-filled/50/bed.png", width: 20, height: 20, fit: BoxFit.cover,),
              SizedBox(width: 10,),
              Image.network("https://img.icons8.com/fluency/48/bed.png", width: 20, height: 20, fit: BoxFit.cover,),
              SizedBox(width: 5,),
              Image.network("https://img.icons8.com/fluency/48/bed.png", width: 20, height: 20, fit: BoxFit.cover,),
            ],
          ),
          Row(
            children: [
              Image.network("https://img.icons8.com/ios-filled/50/room.png", width: 20, height: 20, fit: BoxFit.cover,),
              SizedBox(width: 10,),
              text('Type: $type'),
            ],
          ),
          SizedBox(height: 10,),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _featureBadge(
                icon:
                "https://img.icons8.com/ios-filled/50/air-conditioner.png",
                textValue: "AC",
              ),
              _featureBadge(
                icon:
                "https://img.icons8.com/ios-filled/50/sofa.png",
                textValue: "Fully Furnished",
              ),
            ],
          ),

          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xfffee2e2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: text(
              price, fontWeight: FontWeight.w600
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: CommonButton(
                  text: "Edit",
                  textColor: whiteColor,
                  onPressed: () {},
                  fontFamily: FontFamily.poppins,
                  fontWeight: FontWeight.w500,
                  color: primaryColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CommonButton(
                  text: "Delete",
                  textColor: blackColor,
                  onPressed: () {},
                  fontFamily: FontFamily.poppins,
                  fontWeight: FontWeight.w500,
                  color: whiteColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureBadge({
    required String icon,
    required String textValue,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(icon, width: 16, height: 16),
          const SizedBox(width: 6),
          text(textValue),
        ],
      ),
    );
  }

}
