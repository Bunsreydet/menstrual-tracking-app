import 'package:flutter/material.dart';
import 'package:tracker/utils/config.dart';

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

enum FilterStatus {upcoming, complete, cancel}

class _AppointmentPageState extends State<AppointmentPage> {
  FilterStatus status = FilterStatus.upcoming;
  Alignment _alignment = Alignment.centerLeft;
  List<dynamic> schedules = [
    {
      "doctor_name":"Dr.Rachana Pheavy",
      "doctor_profile":"assets/doctor1.jpg",
      "category":"Gynecologist",
      "status": FilterStatus.upcoming,
    },
    {
      "doctor_name":"Dr.Rachana Pheavy",
      "doctor_profile":"assets/doctor1.jpg",
      "category":"Gynecologist",
      "status":FilterStatus.upcoming,
    },
    {
      "doctor_name":"Dr.Rachana Pheavy",
      "doctor_profile":"assets/doctor1.jpg",
      "category":"Gynecologist",
      "status":FilterStatus.complete,
    },
    {
      "doctor_name":"Dr.Rachana Pheavy",
      "doctor_profile":"assets/doctor1.jpg",
      "category":"Gynecologist",
      "status":FilterStatus.complete,
    },
    {
      "doctor_name":"Dr.Rachana Pheavy",
      "doctor_profile":"assets/doctor1.jpg",
      "category":"Gynecologist",
      "status":FilterStatus.cancel,
    },
  ];
  @override
  Widget build(BuildContext context) {
    List<dynamic> filteredSchedules = schedules.where((var schedule) {
      return schedule['status'];
    }).toList();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          top: 20,
          right: 20
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Appointment Schedule',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Config.spaceSmall,
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for(FilterStatus filterStatus in FilterStatus.values)
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if(filterStatus == FilterStatus.upcoming) {
                                  status = FilterStatus.upcoming;
                                  _alignment = Alignment.centerLeft;
                                }
                              });
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      )
    );
  }
}