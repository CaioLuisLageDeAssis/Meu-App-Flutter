import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'pages/tela_home.dart'; 

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MeuAppDeIcones(),
    ),
  );
}

class MeuAppDeIcones extends StatelessWidget {
  const MeuAppDeIcones({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      
      debugShowCheckedModeBanner: false,
      title: 'Meu App de Ícones',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 162, 0, 255)),
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        useMaterial3: true,
      ),

      home: const TelaHome(),
    );
  }
}
