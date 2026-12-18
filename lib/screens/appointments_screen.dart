import 'package:flutter/material.dart';
import 'package:medibook/contract/service_scope.dart';
import 'package:medibook/models/appointment.dart';
import 'package:medibook/theme.dart';
import '../contract/keys.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() {
    return _AppointmentsScreenState();
  }
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  List<Appointment>? _items;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async{
    final items = await ServiceScope.of(context).store.getAll();

    if(!mounted) return;
    setState(() {
      _items = items;
    });
  }

  Future<void> _confirmDelete(Appointment a) async {
    final store = ServiceScope.of(context).store;

    final ok = await showDialog<bool>(
      context: context, 
      builder: (ctx) => AlertDialog(
        title: const Text('Delete booking?'),
        content: Text('Delete the booking for ${a.patientName}?'),
        actions: [
          TextButton(
            key: K.cancelDelete,
            onPressed: () => Navigator.pop(ctx, false), 
            child: const Text('Cancel')),
          TextButton(
            key: K.confirmDelete,
            onPressed: () => Navigator.pop(ctx, true), 
            child: const Text('Delete', style: TextStyle(color: Colors.red),))
        ],
      ),
    );

    if (ok != true) return;
    await store.delete(a.id!);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    Widget body;
    if (items == null) {
      body = const Center(child: CircularProgressIndicator());
    } else if (items.isEmpty) {
      body = const Center(
        key: K.emptyAppointments,
        child: Text('No bookings yet.', style: secondaryStyle),
        );
    } else {
      body = ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Total: ${items.length}', style: secondaryStyle),
          const SizedBox(height: 10),
          for (final a in items)
            Card(
              key: K.appointmentCard(a.id!),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.patientName, style: nameStyle),
                          Text(a.doctorName, style: secondaryStyle),
                          Text('${a.date} . ${a.time}', style: secondaryStyle),
                      ],
                    ),
                  ),
                  IconButton(
                    key: K.appointmentDelete(a.id!),
                    onPressed: () => _confirmDelete(a), 
                    icon: const Icon(Icons.delete, color: Colors.red)
                  )
                ],
              ),
            ),
          )
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text('My appointments')),
      body: body,
    );
  }
}