import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DJ Booth Mobile',
      home: HealthPage(),
    );
  }
}

class HealthPage extends StatefulWidget {
  @override
  _HealthPageState createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  String status = "Unknown";

  Future<void> pingBackend() async {
    try {
      final response =
          await http.get(Uri.parse('http://localhost:5287/api/health/ping'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          status = data['status'] ?? 'No status';
        });
      } else {
        setState(() {
          status = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        status = 'Failed: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Backend Health Check')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Backend status: $status'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: pingBackend,
              child: Text('Ping Backend'),
            ),
          ],
        ),
      ),
    );
  }
}
