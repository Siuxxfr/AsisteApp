import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:csv/csv.dart';
import '../services/db_service.dart';

class ExportPage extends StatefulWidget {
  @override
  _ExportPageState createState() => _ExportPageState();
}

class _ExportPageState extends State<ExportPage> {
  bool _busy = false;

  Future<void> _export() async {
    setState(() => _busy = true);
    final rows = await DBService.instance.getAttendances();
    final data = [
      ['id', 'type', 'timestamp', 'lat', 'lng', 'note'],
      ...rows.map((r) => [r.id, r.type, r.timestamp.toIso8601String(), r.lat, r.lng, r.note])
    ];
    final csv = const ListToCsvConverter().convert(data);
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/attendance_export_${DateTime.now().millisecondsSinceEpoch}.csv');
    await file.writeAsString(csv);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Exportado: ${file.path}')));
    setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exportar')),
      body: Center(
        child: _busy ? CircularProgressIndicator() : ElevatedButton(onPressed: _export, child: Text('Export CSV')),
      ),
    );
  }
}
