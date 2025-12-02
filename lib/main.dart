import 'package:bank_epreuve_2/monterapp/myApp.dart';
import 'package:bank_epreuve_2/di/injection_container.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDependencies();

  runApp(const MyApp());
}
