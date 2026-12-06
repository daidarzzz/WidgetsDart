import 'package:flutter/material.dart';

class PantallaColor extends StatelessWidget {
  const PantallaColor({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("Elige un color"),
          ElevatedButton(onPressed: ()=>Navigator.pop(context, Colors.pink), child: const Text("Rosa")),
          ElevatedButton(onPressed: ()=>Navigator.pop(context, Colors.green), child: const Text("Verde bonico")),
          ElevatedButton(onPressed: ()=>Navigator.pop(context, Colors.blue), child: const Text("Azul Joaquín")),
        ],
      ),
    );
  }
}