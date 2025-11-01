import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  final String flavor;
  const MyApp({super.key, required this.flavor});

  @override
  Widget build(BuildContext context) {
    final bool isStaging = flavor == "staging";
    return MaterialApp(
      title: isStaging ? "Flavor Staging" : "Flavor Production",
      theme: ThemeData(primarySwatch: isStaging ? Colors.orange : Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: Text("Running: $flavor")),
        body: Center(
          child: Text(
            isStaging
                ? "API Endpoint: https://api.staging.example.com"
                : "API Endpoint: https://api.production.example.com",
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
