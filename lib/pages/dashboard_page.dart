import 'package:flutter/material.dart';
import '../services/db_service.dart';
import '../models/attendance.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int total = 0;
  int today = 0;

  @override
  void initState() {
    super.initState();
    _calc();
  }

  Future<void> _calc() async {
    final list = await DBService.instance.getAttendances();
    final now = DateTime.now();
    total = list.length;
    today = list.where((a) => a.timestamp.year == now.year && a.timestamp.month == now.month && a.timestamp.day == now.day).length;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Total registros: $total'),
          SizedBox(height: 8),
          Text('Registros hoy: $today'),
        ]),
      ),
    );
  }
}
