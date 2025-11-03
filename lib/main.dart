import 'package:flutter/material.dart';
import 'package:flutter_project/screens/employeescreen/employer_registration_screen.dart';
import 'package:flutter_project/screens/teenscreen/home_screenTeen.dart';
import 'screens/auth_screen.dart';
import 'screens/teenscreen/student_registration_screen.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
void main() {
  Gemini.init(apiKey: 'AIzaSyDUrMWkhieZmyG1eSoU8VO4liMZQhtn1x0'); 
  runApp(JobFinderApp());
}

class JobFinderApp extends StatelessWidget {
  const JobFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Finder',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const AuthScreen(),
      routes: {
        '/student_registration': (context) => StudentRegistrationScreen(),
        '/employer_registration': (context) => EmployerRegistrationScreen(),
        '/home_screenT':(context) => HomeScreenT(),
      }
    );
  }
}

