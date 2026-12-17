import 'package:flutter/material.dart';

class BookingScreen extends StatefulWidget{
  const BookingScreen({
  super.key,
  required this.doctorId, 
  required this.doctorName, 
  required this.city});

  final int doctorId;
  final String doctorName;
  final String city;

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    throw UnimplementedError();
  }
}