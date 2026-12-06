import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Screen 4"),
        TextButton(
          onPressed: () => {context.go("/s1")},
          child: Text("To Screen 1"),
        ),
      ],
    );
  }
}