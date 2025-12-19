import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_utils/helpers/fontFamily.dart';
import '../app_utils/helpers/text.dart';

class RoomCreationScreen extends StatefulWidget {
  const RoomCreationScreen({super.key});

  @override
  State<RoomCreationScreen> createState() => _RoomCreationScreenState();
}

class _RoomCreationScreenState extends State<RoomCreationScreen> {
  final TextEditingController floorCtrl = TextEditingController();
  final TextEditingController roomNameCtrl = TextEditingController();
  final TextEditingController bedsCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController maintenanceCtrl = TextEditingController();

  String roomType = 'Single';
  String furnishing = 'Unfurnished';
  bool isAC = false;
  bool withMaintenance = false;

  final List<String> roomTypes = ['Single', 'Double', 'Triple', 'Four', 'Five', 'Six'];
  final List<String> furnishingTypes = ['Unfurnished', 'Semi-furnished', 'Fully furnished'];

  @override
  void dispose() {
    floorCtrl.dispose();
    roomNameCtrl.dispose();
    bedsCtrl.dispose();
    priceCtrl.dispose();
    maintenanceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 4,
        leading: const Icon(Icons.arrow_back),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sunrise PG', style: TextStyle(fontSize: 16)),
            Text('🏠 Room Creation', style: TextStyle(fontSize: 11)),
          ],
        ),
        actions: const [Padding(padding: EdgeInsets.only(right: 12), child: Icon(Icons.menu))],
      ),
      bottomNavigationBar: _bottomNav(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
        child: Container(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 14)],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _input(Icons.layers, 'Floor No', floorCtrl, isNumber: true),
              _input(Icons.meeting_room, 'Room Name', roomNameCtrl),
              const SizedBox(height: 10),
              const Text('Room Type', style: TextStyle(fontWeight: FontWeight.w600)),
              Wrap(
                spacing: 8,
                children: roomTypes.map((e) => _chip(e, roomType, (v) => setState(() => roomType = v))).toList(),
              ),
              _input(Icons.bed, 'No. of Beds', bedsCtrl, isNumber: true),
              _input(Icons.currency_rupee, 'Room Pricing (₹)', priceCtrl, formatter: _commaFormatter()),
              _toggle('Is AC', isAC, (v) => setState(() => isAC = v)),
              const SizedBox(height: 6),
              const Text('Furnishing Type', style: TextStyle(fontWeight: FontWeight.w600)),
              Wrap(
                spacing: 8,
                children: furnishingTypes
                    .map((e) => _chip(e, furnishing, (v) => setState(() => furnishing = v)))
                    .toList(),
              ),
              _toggle('With Maintenance', withMaintenance, (v) => setState(() => withMaintenance = v)),
              if (withMaintenance)
                _input(Icons.payments, 'Maintenance Amount (₹)', maintenanceCtrl,
                    formatter: _commaFormatter()),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: CommonButton(
                      text: "Delete",
                      textColor: blackColor,
                      onPressed: () {
                        _save;
                      },
                      fontFamily: FontFamily.poppins,
                      fontWeight: FontWeight.w500,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CommonButton(
                      text: "Cancel",
                      textColor: blackColor,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      fontFamily: FontFamily.poppins,
                      fontWeight: FontWeight.w500,
                      color: whiteColor,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _input(IconData icon, String hint, TextEditingController c,
      {bool isNumber = false, TextInputFormatter? formatter}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: TextField(
        controller: c,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        inputFormatters: formatter != null ? [formatter] : null,
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.grey),
          border: InputBorder.none,
          hintText: hint,
        ),
      ),
    );
  }

  Widget _chip(String text, String selected, Function(String) onTap) {
    final bool active = text == selected;
    return ChoiceChip(
      label: Text(text),
      selected: active,
      selectedColor: const Color(0xffdc2626),
      labelStyle: TextStyle(color: active ? Colors.white : Colors.black),
      onSelected: (_) => onTap(text),
    );
  }

  Widget _toggle(String text, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(text), Switch(value: value, activeColor: const Color(0xffdc2626), onChanged: onChanged)],
      ),
    );
  }

  TextInputFormatter _commaFormatter() {
    return TextInputFormatter.withFunction((oldValue, newValue) {
      final text = newValue.text.replaceAll(',', '');
      if (text.isEmpty) return newValue;
      final number = int.tryParse(text);
      if (number == null) return oldValue;
      final formatted = number.toString().replaceAllMapped(RegExp(r'(?=(\d{3})+(?!\d))'), (m) => ',');
      return TextEditingValue(text: formatted, selection: TextSelection.collapsed(offset: formatted.length));
    });
  }

  Widget _bottomNav() {
    return BottomNavigationBar(
      backgroundColor: const Color(0xffdc2626),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
      type: BottomNavigationBarType.fixed,
      currentIndex: 1,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Property'),
        BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Call Us'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
      ],
    );
  }

  void _save() {
    debugPrint('Floor: ${floorCtrl.text}');
    debugPrint('Room: ${roomNameCtrl.text}');
    debugPrint('Type: $roomType | Beds: ${bedsCtrl.text}');
    debugPrint('Price: ${priceCtrl.text} | AC: $isAC');
    debugPrint('Furnishing: $furnishing | Maintenance: ${maintenanceCtrl.text}');
  }
}
