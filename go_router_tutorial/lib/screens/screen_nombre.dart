import 'package:flutter/material.dart';

class ScreenNombre extends StatelessWidget {
  final String? nombre;
  const ScreenNombre({this.nombre, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("${nombre ?? 'nadie'}"),
    );
  }
}