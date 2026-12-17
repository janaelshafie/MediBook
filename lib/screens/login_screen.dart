import 'package:flutter/material.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/contract/services.dart';
import 'package:medibook/screens/doctors_screen.dart';
import 'package:medibook/theme.dart';
import 'package:medibook/variant.dart';
import '../contract/keys.dart';

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  String? _error;
  bool _busy = false;
  bool _alreadySignedIn = false;

  void _openDoctors() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const DoctorsScreen()),
    );
  }
  Future<void> _submit({required bool reg}) async {
    final auth = ServiceScope.of(context).auth;

    setState(() {
      _busy = true;
      _error = null;
    });

    try {
      final email = _email.text.trim();
      final pass = _pass.text;
      if (reg) {
        await auth.register(email, pass);
      } else {
        await auth.signIn(email, pass);
      }
      if (!mounted) return;
      _openDoctors();
    } on AuthFailure catch (e) {
      if (mounted) setState (() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void initState() {
    super.initState();
    if(ServiceScope.of(context).auth.currentEmail != null) { // if another user was signed in we keep them signed in so they auto-login
      _alreadySignedIn = true;
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    if(_alreadySignedIn) { //we go to the screen immediately (auto login)
      return const DoctorsScreen();
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 180),
              const Icon(Icons.local_hospital_rounded, size: 84, color: pColor),
              const SizedBox(height: 10),
              const Text("MediBook", textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const Text('Student ID: $studentId', textAlign: TextAlign.center, style: secondaryStyle),
              const SizedBox(height: 30),
              TextField(
                key: K.email,
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 24),
              TextField(
                key: K.password,
                controller: _pass,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Password"),
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                key: K.signIn,
              onPressed: _busy ? null : () => _submit(reg: false), 
              child: const Text("Sign In")
              ),
              const SizedBox(height: 14),
              OutlinedButton(
                key: K.register,
                onPressed: _busy ? null : () => _submit(reg: true),
                child: const Text("Create Account")
              ),
              if (_error != null) const SizedBox(height: 14),
              if (_error != null)
                Text(_error!,key: K.loginError, textAlign: TextAlign.center, style: errorStyle),
            ],
          ),
        )
      ),
    );
  }
}