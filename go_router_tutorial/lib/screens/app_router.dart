import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_tutorial/screens/screen_1.dart';
import 'package:go_router_tutorial/screens/screen_2.dart';
import 'package:go_router_tutorial/screens/screen_3.dart';
import 'package:go_router_tutorial/screens/screen_4.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: "/s1",
  routes: [
    ShellRoute(
      routes: [
        GoRoute(path: "/s1", builder: (context, state) => const Screen1()),
        GoRoute(path: "/s2", builder: (context, state) => const Screen2()),
      ],
      builder: (context, state, child) {
        return Scaffold(
          body: child,
        );
      }, 
    ),
    GoRoute(path: "/screen/:number", builder:(context, state){
      final String? number = state.pathParameters['number'];
      switch(number){
        case '3':
          return Screen3();
        case '4':
          return Screen4();
        default:
          return Text("Pantalla no encontrada");
      }
    })
  ],
);