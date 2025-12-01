import 'package:flutter/material.dart';

class AdminPage extends StatefulWidget {
  @override
  _AdminPageState createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final _toleranceCtrl = TextEditingController(text: '10');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin — Configuración')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(children: [
          TextField(controller: _toleranceCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Tolerancia (minutos)')),
          SizedBox(height: 12),
          ElevatedButton(onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Configuración aplicada (mock)')));
          }, child: Text('Guardar')),
        ]),
      ),
    );
  }
}
