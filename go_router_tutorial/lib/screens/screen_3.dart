import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Screen 3"),
        TextButton(
          onPressed: () => {context.go("/s1")},
          child: Text("To Screen 1"),
        ),
      ],
    );
  }
}