import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: [
            const Text("Screen 1"),
            const Text("Screen 2"),
            const Text("Screen 3"),
          ][currentIndex],
        ),
        body: Row(
          children: [
            NavigationRail(
              onDestinationSelected: (int index) {
                setState(() {
                  currentIndex = index;
                });
              },
              selectedIndex: currentIndex,
              destinations: const <NavigationRailDestination>[
                NavigationRailDestination(
                  icon: Icon(Icons.people),
                  selectedIcon: Icon(Icons.people_outline),
                  label: Text("S1"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.people),
                  selectedIcon: Icon(Icons.people_outline),
                  label: Text("S2"),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.people),
                  selectedIcon: Icon(Icons.people_outline),
                  label: Text("S3"),
                ),
              ],
            ),
            <Widget>[
              Center(child: Screen1()),
              Center(child: Screen2()),
              Center(child: Screen3())
            ][currentIndex]
          ],
        ),
      ),
    );
  }
}

class Screen1 extends StatelessWidget{
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Text("1");
  }
}

class Screen2 extends StatelessWidget{
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Text("2");
  }
}

class Screen3 extends StatefulWidget {
  const Screen3({super.key});

  @override
  State<Screen3> createState() => _Screen3State();
}

class _Screen3State extends State<Screen3> {
  String? resultado;

  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        const Text("3"),
        Text(resultado ?? 'Joaquín todavía no ha dicho ningún número'),
        ElevatedButton(
          onPressed: () {
            Future<String?> response = showDialog<String?>(
              context: context,
              builder: (context) {
                TextEditingController controller = TextEditingController();
                return AlertDialog(
                  title: const Text("Introduce un número"),
                  content: TextField(controller: controller),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, controller.text),
                      child: const Text("Salir"),
                    ),
                  ],
                );
              },
            );
            response.then(
              (v) => setState(() {
                if (int.parse(v!) % 2 == 0) {
                  resultado = "$v es un número par";
                } else {
                  resultado = "$v no es un número par";
                }
              }),
            );
          },
          child: const Text("Introducción de valores"),
        ),
      ],
    );
  }
}