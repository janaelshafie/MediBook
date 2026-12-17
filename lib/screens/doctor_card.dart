import 'package:flutter/material.dart';
import 'package:medibook/screens/booking_screen.dart';
import '../theme.dart';
import '../contract/keys.dart';
import '../models/doctor.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({super.key,required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: K.doctorCard(doctor.id),
      child: ListTile(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => BookingScreen(
              doctorId: doctor.id, 
              doctorName: doctor.name, 
              city: doctor.city
              ),
            ),
          );
        },
        leading: CircleAvatar(
          backgroundColor: pColor,
          foregroundColor: Colors.white,
          child: Text(doctor.name[0]),
        ),
        title: Text(doctor.name, style: nameStyle),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(doctor.city, style: secondaryStyle),
            Text(doctor.phone, style: secondaryStyle),
          ],
        ),
      ),
    );
  }
}