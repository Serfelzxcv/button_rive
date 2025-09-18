import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rive Button Demo',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF2E3239), // fondo oscuro
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  SMIInput<bool>? _isOn;

  void _onInit(Artboard artboard) {
    // "State Machine 1" debe coincidir con el nombre en tu archivo Rive
    final controller = StateMachineController.fromArtboard(artboard, "State Machine 1");
    if (controller != null) {
      artboard.addController(controller);
      _isOn = controller.findInput<bool>("isOn"); // cambia según tu input en Rive
    }
  }

  void _toggleButton() {
    if (_isOn != null) {
      _isOn!.value = !_isOn!.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Botón ON/OFF"),
        backgroundColor: Colors.black87,
      ),
      body: Center(
        child: GestureDetector(
          onTap: _toggleButton,
          child: SizedBox(
            width: 150,
            height: 150,
            child: RiveAnimation.asset(
              "assets/rive/onoff_button.riv",
              fit: BoxFit.contain,
              onInit: _onInit,
            ),
          ),
        ),
      ),
    );
  }
}
