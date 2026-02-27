import 'package:flutter/material.dart';
import 'package:todoapp/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/providers/task_provider.dart';
import 'package:todoapp/screens/dashboard.dart';

void main() {
  runApp(
 MultiProvider(providers:[
  ChangeNotifierProvider(create: (_)=> TaskProvider())
 ] ,
 child:MyApp(),
 ),
 
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:"Smart Task Manager",
      debugShowCheckedModeBanner: false,
      home: Dashboard()
    );
  }
}

