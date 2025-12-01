import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/db_service.dart';
import '../models/attendance.dart';
import '../services/location_service.dart';
import '../services/notification_service.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _last = '—';

  Future<void> _check(String type, {bool viaQR = false}) async {
    double? lat, lng;
    String note = viaQR ? 'via QR' : 'via GPS';
    if (!viaQR) {
      try {
        final pos = await LocationService.getCurrent();
        lat = pos.latitude;
        lng = pos.longitude;
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('GPS error: $e')));
      }
    } else {
      lat = 0.0;
      lng = 0.0;
    }
    final att = Attendance(type: type, timestamp: DateTime.now(), lat: lat, lng: lng, note: note);
    await DBService.instance.insertAttendance(att);
    setState(() {
      _last = '${type.toUpperCase()} at ${DateFormat('yyyy-MM-dd HH:mm').format(att.timestamp)}';
    });
    await NotificationService().show('Registro', '$type registrado');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AsisteApp — Home'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/history'), icon: Icon(Icons.history)),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/justification'), icon: Icon(Icons.note_add)),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'super') Navigator.pushNamed(context, '/supervisor');
              if (v == 'admin') Navigator.pushNamed(context, '/admin');
              if (v == 'dash') Navigator.pushNamed(context, '/dashboard');
              if (v == 'export') Navigator.pushNamed(context, '/export');
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'super', child: Text('Supervisor')),
              PopupMenuItem(value: 'admin', child: Text('Admin')),
              PopupMenuItem(value: 'dash', child: Text('Dashboard')),
              PopupMenuItem(value: 'export', child: Text('Export')),
            ],
          )
        ],
      ),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Último registro: $_last'),
          SizedBox(height: 16),
          ElevatedButton.icon(
            icon: Icon(Icons.login),
            label: Text('Check-in GPS'),
            onPressed: () => _check('checkin', viaQR: false),
          ),
          ElevatedButton.icon(
            icon: Icon(Icons.qr_code_scanner),
            label: Text('Check-in QR'),
            onPressed: () => _check('checkin', viaQR: true),
          ),
          ElevatedButton.icon(
            icon: Icon(Icons.logout),
            label: Text('Check-out GPS'),
            onPressed: () => _check('checkout', viaQR: false),
          ),
        ]),
      ),
    );
  }
}
