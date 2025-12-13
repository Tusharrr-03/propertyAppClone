import 'package:NG.APP.Property/features/core/apiUtils/apiHelper.dart';
import 'package:NG.APP.Property/features/core/apiUtils/appUrls.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:NG.APP.Property/app_utils/helpers/text.dart';

import '../../app_utils/helpers/colors.dart';
import '../../app_utils/helpers/fontFamily.dart';

class Room {
  final String name;
  final int beds;
  final String statusType;
  final List<String> status;

  Room({required this.name, required this.beds, required this.status,required this.statusType});
}


class Floor {
  final String floorName;
  final List<Room> rooms;

  Floor({required this.floorName, required this.rooms});
}



class Hostelbuildingview extends StatefulWidget {
  const Hostelbuildingview({super.key});

  @override
  State<Hostelbuildingview> createState() => _HostelBuildingViewState();
}

class _HostelBuildingViewState extends State<Hostelbuildingview> {
  // ✅ Local list for now (later replace with API call)
  final List<Floor> floors = [
    Floor(
      floorName: 'Basement',
      rooms: [
        Room(name: 'B01', beds: 6, status: ['🟩', '⭐', '🟥', '🟥'],statusType:'available'),
        Room(name: 'B02', beds: 4, status: ['🟩', '🟥', '⭐'],statusType:'occupied'),
      ],
    ),
    Floor(
      floorName: 'Ground Floor',
      rooms: [
        Room(name: 'G01', beds: 5, status: ['🟩', '🟥', '🟥'],statusType:'available'),
        Room(name: 'G02', beds: 3, status: ['⭐', '🟩'],statusType:'maintenance'),
      ],
    ),
    Floor(
      floorName: '1st Floor',
      rooms: [
        Room(name: '101', beds: 4, status: ['🟩', '🟥'],statusType:'available'),
        Room(name: '102', beds: 6, status: ['⭐', '🟩', '🟥'],statusType:'maintenance'),
        Room(name: '104', beds: 6, status: ['⭐', '🟩', '🟥'],statusType:'occupied'),
      ],
    ),
  ];
  Color _getBackgroundColor(String statusType) {
    switch (statusType) {
      case "available":
        return Colors.green.shade100;
      case "occupied":
        return Colors.red.shade100;
      case "maintenance":
        return Colors.yellow.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color _getBorderColor(String statusType) {
    switch (statusType) {
      case "available":
        return Colors.green.shade700;
      case "occupied":
        return Colors.red.shade700;
      case "maintenance":
        return Colors.yellow.shade700;
      default:
        return Colors.grey.shade400;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 80, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Hostel Building',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: primaryColor,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              const SizedBox(height: 30),


              for (var floor in floors) _buildFloorSection(floor),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildFloorSection(Floor floor) {
    return Stack(
      clipBehavior: Clip.none,
      children: [

        Container(
          margin: const EdgeInsets.only(top: 12, bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Row(
                children: floor.rooms.map((room) {
                  return Expanded(
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: _getBorderColor(room.statusType),
                          width: 2,
                        ),
                      ),
                      color: _getBackgroundColor(room.statusType),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Text(room.name,
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text('${room.beds} Beds'),
                            const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: room.status
                              .map((icon) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(icon),
                          )).toList()


                        ),],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        Positioned(
          top: -6,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              floor.floorName,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}


