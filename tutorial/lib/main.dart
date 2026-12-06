import 'package:flutter/material.dart';
import 'package:tutorial/screens/pantalla_api.dart';
import 'package:tutorial/screens/pantalla_color.dart';
import 'package:tutorial/screens/utils/my_widget_async.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Color? fondo = Colors.white;

  Future<void> _irPantallaColor(BuildContext context) async {
    final Color? respuesta = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PantallaColor()),
    );
    setState(() => fondo = respuesta);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Material',
      home: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: fondo,
            appBar: AppBar(
              title: const Text('La vaca Lola'),

              backgroundColor: Colors.amber,
              leading: const Text('Joaquín'),
            ),
            body: Column(
              children: [
                ElevatedButton(
                  onPressed: () => _irPantallaColor(context),
                  child: const Text("cambiar el color"),
                ),
                Center(child: Counter()),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => setState(() {
                fondo = Colors.pink;
              }),
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Joaquín se ha comido $counter croquetas"),
        ElevatedButton(
          onPressed: () => setState(() {
            counter += 1;
          }),
          child: Icon(Icons.add),
        ),
        MyWidgetAsync(),
        ElevatedButton(
          child: const Text('ir a los entrantes'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PantallaApi(uri: '/api/entrants',)),
            );
          },
        ),
        ElevatedButton(
          child: const Text('ir a los principales'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PantallaApi(uri: '/api/principals',)),
            );
          },
        ),
        ElevatedButton(
          child: const Text('ir a las bebidas'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PantallaApi(uri: '/api/begudes',)),
            );
          },
        ),
      ],
    );
  }
}