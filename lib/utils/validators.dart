import '../variant.dart';

String? validatePatientName(String? value) {
  if(value == null || value.trim().isEmpty) {
    return 'Enter the patient name';
  }
  return null;
}

String? validatePhone(String? value) {
  if(value == null || value.trim().isEmpty) {
    return 'Enter a phone number';
  }
  final phone = value.trim();
  if(!RegExp(r'^\d{11}$').hasMatch(phone)) {
    return 'Phone must be exactly 11 digits';
  }
  if(!phone.startsWith(phonePrefix)) {
    return 'Phone must start with $phonePrefix';
  }

  return null;
}

String? validateDate(String? value) {
  if(value == null || value.trim().isEmpty) {
    return 'Please choose a date';
  }
  return null;
}

String? validateTime(String? value) {
  if(value == null || value.trim().isEmpty) {
    return 'Please choose a time';
  }
  return null;
}