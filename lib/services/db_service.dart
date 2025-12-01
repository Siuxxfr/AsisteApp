import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/attendance.dart';
import '../models/justification.dart';

class DBService {
  DBService._private();
  static final DBService instance = DBService._private();
  Database? _db;

  Future<void> init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'asisteapp.db');
    _db = await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE attendance (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT,
        timestamp TEXT,
        lat REAL,
        lng REAL,
        note TEXT
      );
    ''');
    await db.execute('''
      CREATE TABLE justification (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user TEXT,
        reason TEXT,
        attachmentPath TEXT,
        status TEXT,
        createdAt TEXT
      );
    ''');
  }

  Future<int> insertAttendance(Attendance a) async {
    return await _db!.insert('attendance', a.toMap());
  }

  Future<List<Attendance>> getAttendances() async {
    final rows = await _db!.query('attendance', orderBy: 'timestamp DESC');
    return rows.map((r) => Attendance.fromMap(r)).toList();
  }

  Future<int> insertJustification(Justification j) async {
    return await _db!.insert('justification', j.toMap());
  }

  Future<List<Justification>> getJustifications({String? status}) async {
    final rows = status == null
        ? await _db!.query('justification', orderBy: 'createdAt DESC')
        : await _db!.query('justification',
            where: 'status = ?', whereArgs: [status], orderBy: 'createdAt DESC');
    return rows.map((r) => Justification.fromMap(r)).toList();
  }

  Future<int> updateJustificationStatus(int id, String status) async {
    return await _db!.update('justification', {'status': status},
        where: 'id = ?', whereArgs: [id]);
  }
}
