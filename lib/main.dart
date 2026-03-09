import 'package:codeway_image_processing/dependency_injection.dart';
import 'package:codeway_image_processing/features/common/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setUpDependencyInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ImageFlow',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: HomeScreen(),
    );
  }
}
