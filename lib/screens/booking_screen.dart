import 'package:flutter/material.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/models/appointment.dart';
import 'package:medibook/screens/appointments_screen.dart';
import 'package:medibook/theme.dart';
import '../contract/keys.dart';
import '../utils/validators.dart';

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
    return _BookingScreenState();
  }
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _date = TextEditingController();
  final _time = TextEditingController();


  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _date.dispose();
    _time.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context, 
      initialDate: now, 
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 1) // a year from now ?
    );
    if (picked == null) return;

    final y = picked.year.toString();
    final m = picked.month.toString().padLeft(2,'0');
    final d = picked.day.toString().padLeft(2, '0');
    setState(() {
      _date.text = '$y-$m-$d';
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context, 
      initialTime: TimeOfDay.now());
    if (picked == null) return;

    final h = picked.hour.toString().padLeft(2, '0');
    final m = picked.minute.toString().padLeft(2, '0');
    setState(() {
      _time.text = '$h:$m';
    });
  }

  Future<void> _confirm() async {
    if (!_formKey.currentState!.validate()) return;
    final services = ServiceScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    await services.store.insert(Appointment(
      doctorId: widget.doctorId, 
      doctorName: widget.doctorName, 
      patientName: _name.text.trim(), 
      phone: _phone.text.trim(), 
      date: _date.text, 
      time: _time.text, 
      userEmail: ServiceScope.of(context).auth.currentEmail?? ''));

      if (!mounted) return;

      messenger.showSnackBar(const SnackBar(content: Text("Booking Saved")));
      navigator.pushReplacement(
        MaterialPageRoute(builder: (_) => AppointmentsScreen())
      );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                key: K.bookingDoctorCard,
                color: tColor,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.doctorName, style: nameStyle),
                      Text(widget.city, style: secondaryStyle),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: K.patientName,
                controller: _name,
                decoration: InputDecoration(labelText: "Patient Name *"),
                validator: validatePatientName,
              ),
              const SizedBox(height: 14),
              TextFormField(
                key: K.phone,
                controller: _phone,
                decoration: InputDecoration(labelText: "Phone *"),
                validator: validatePhone,
              ),
              const SizedBox(height: 14),
              TextFormField(
                key: K.date,
                controller: _date,
                decoration: InputDecoration(labelText: "Date *"),
                validator: validateDate,
                readOnly: true,
                onTap: _pickDate,
              ),
              const SizedBox(height: 14),
              TextFormField(
                key: K.time,
                controller: _time,
                decoration: InputDecoration(labelText: "Time *"),
                validator: validateTime,
                readOnly: true,
                onTap: _pickTime,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                key: K.confirm,
                onPressed: _confirm, 
                child: const Text("Confirm booking"
                ),
              )
            ],
          )
        ),
      ),
    );
  }
}