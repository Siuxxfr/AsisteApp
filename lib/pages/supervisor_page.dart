import 'package:flutter/material.dart';
import '../services/db_service.dart';
import '../models/justification.dart';

class SupervisorPage extends StatefulWidget {
  @override
  _SupervisorPageState createState() => _SupervisorPageState();
}

class _SupervisorPageState extends State<SupervisorPage> {
  List<Justification> _list = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final l = await DBService.instance.getJustifications(status: 'pending');
    setState(() => _list = l);
  }

  Future<void> _action(int id, String status) async {
    await DBService.instance.updateJustificationStatus(id, status);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supervisor — Justificaciones')),
      body: ListView.builder(
        itemCount: _list.length,
        itemBuilder: (c, i) {
          final j = _list[i];
          return ListTile(
            title: Text(j.reason),
            subtitle: Text('Usuario: ${j.user} — ${j.createdAt}'),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(icon: Icon(Icons.check, color: Colors.green), onPressed: () => _action(j.id!, 'approved')),
              IconButton(icon: Icon(Icons.close, color: Colors.red), onPressed: () => _action(j.id!, 'denied')),
            ]),
          );
        },
      ),
    );
  }
}
