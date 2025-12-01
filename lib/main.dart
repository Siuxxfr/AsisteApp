import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/history_page.dart';
import 'pages/justification_page.dart';
import 'pages/supervisor_page.dart';
import 'pages/admin_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/export_page.dart';
import 'services/db_service.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBService.instance.init();
  await NotificationService().init();
  runApp(AsisteApp());
}

class AsisteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AsisteApp',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (_) => HomePage(),
        '/history': (_) => HistoryPage(),
        '/justification': (_) => JustificationPage(),
        '/supervisor': (_) => SupervisorPage(),
        '/admin': (_) => AdminPage(),
        '/dashboard': (_) => DashboardPage(),
        '/export': (_) => ExportPage(),
      },
    );
  }
}
