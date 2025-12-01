import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/db_service.dart';
import '../models/justification.dart';

class JustificationPage extends StatefulWidget {
  @override
  _JustificationPageState createState() => _JustificationPageState();
}

class _JustificationPageState extends State<JustificationPage> {
  final _ctrl = TextEditingController();
  XFile? _file;

  Future<void> _pick() async {
    final p = ImagePicker();
    final f = await p.pickImage(source: ImageSource.camera);
    if (f != null) setState(() => _file = f);
  }

  Future<void> _submit() async {
    final txt = _ctrl.text.trim();
    if (txt.isEmpty) return;
    final j = Justification(user: 'Usuario', reason: txt, attachmentPath: _file?.path);
    await DBService.instance.insertJustification(j);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Justificación enviada')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Solicitar justificación')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(children: [
          TextField(controller: _ctrl, decoration: InputDecoration(labelText: 'Motivo')),
          SizedBox(height: 8),
          Row(children: [
            ElevatedButton.icon(onPressed: _pick, icon: Icon(Icons.camera_alt), label: Text('Tomar foto')),
            SizedBox(width: 12),
            if (_file != null) Expanded(child: Text(_file!.name)),
          ]),
          Spacer(),
          ElevatedButton(onPressed: _submit, child: Text('Enviar')),
        ]),
      ),
    );
  }
}
