// I, Jana Hany Mohamed AbdelFattah Elshafie (22P0235), did this exam alone, without help from other students,
// and used AI only as allowed in section 8.1 and declared in my AI chat history.

import 'package:flutter/widgets.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:medibook/app.dart';
import 'package:medibook/data/sqflite_appointment_store.dart';
import 'package:medibook/firebase_options.dart';
import 'package:medibook/services/firebase_auth_service.dart';
import 'package:medibook/services/http_doctor_api.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MediBookApp(auth: FirebaseAuthService(), 
    api: HttpDoctorApi(), 
    store: SqfliteAppointmentStore())
  );
}