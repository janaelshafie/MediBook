import 'dart:convert';

import 'package:medibook/contract/services.dart';
import 'package:http/http.dart';
import '../models/doctor.dart';

class HttpDoctorApi implements DoctorApi{
  late Client _client;

  HttpDoctorApi({Client? client}) { // if we pass it through constructor we use that one
    if (client!= null) {
      _client = client;
    } else {
      _client = Client();
    }
  }

  @override
  Future<List<Doctor>> fetchDoctors() async {
    final response = await _client.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));

    if (response.statusCode != 200) {
      throw Exception("Server error ${response.statusCode}");
    }

    final list = jsonDecode(response.body) as List<dynamic>;
    return list.map((e) => Doctor.fromJson(e as Map<String,dynamic>)).toList();
  }
}