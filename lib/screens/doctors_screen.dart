import 'package:flutter/material.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/screens/appointments_screen.dart';
import 'package:medibook/screens/booking_screen.dart';
import 'package:medibook/screens/doctor_card.dart';
import 'package:medibook/screens/login_screen.dart';
import 'package:medibook/theme.dart';
import '../models/doctor.dart';
import '../contract/keys.dart';

class DoctorsScreen extends StatefulWidget{
  const DoctorsScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _DoctorsScreenState();
  }
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  late Future<List<Doctor>> _doctors;

  @override
  void initState() {
    super.initState();
    _doctors = ServiceScope.of(context).api.fetchDoctors();
  }

  void _retry() {
    setState(() {
      _doctors = ServiceScope.of(context).api.fetchDoctors();
    });
  }

  Future<void> _logOut() async {
    await ServiceScope.of(context).auth.signOut();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen())
    );
  }


  @override
  Widget build(BuildContext context) {
    final email = ServiceScope.of(context).auth.currentEmail ?? '';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctors'),
        actions: [
          IconButton(
            key: K.openAppointments,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
            ), 
            icon: const Icon(Icons.calendar_month_rounded)),
          IconButton(
            key: K.logout,
            onPressed: _logOut, 
            icon: const Icon(Icons.logout_rounded)),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16), 
            child: Text("Hello, $email", key: K.greeting, style: secondaryStyle),
            ),
          Expanded(
            child: FutureBuilder<List<Doctor>>(
              future: _doctors,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator(key: K.doctorsLoading));
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Could not load doctors ${snapshot.error}',
                            key: K.doctorsError,
                            textAlign: TextAlign.center,
                            style: errorStyle
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(onPressed: _retry, child: const Text('Retry'))
                        ],
                      ),
                    ),
                  );
                }

                final doctorsdata = snapshot.data!;
                return ListView.builder(
                  itemBuilder: (context, i) => DoctorCard(doctor: doctorsdata[i]),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: doctorsdata.length,
                );
              }
            )
          ),
        ],
      ),
    );
  }
}