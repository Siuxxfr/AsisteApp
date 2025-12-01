import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/db_service.dart';
import '../models/attendance.dart';

class HistoryPage extends StatefulWidget {
  @override
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<Attendance> _list = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final l = await DBService.instance.getAttendances();
    setState(() => _list = l);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historial')),
      body: ListView.builder(
        itemCount: _list.length,
        itemBuilder: (c, i) {
          final a = _list[i];
          return ListTile(
            title: Text('${a.type} — ${DateFormat('yyyy-MM-dd HH:mm').format(a.timestamp)}'),
            subtitle: Text('Lat:${a.lat ?? '-'} Lng:${a.lng ?? '-'} Note:${a.note ?? '-'}'),
          );
        },
      ),
    );
  }
}
