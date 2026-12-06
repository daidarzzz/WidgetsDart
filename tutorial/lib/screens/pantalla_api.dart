import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PantallaApi extends StatelessWidget {
  final String? uri;
  const PantallaApi({this.uri, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("Estás viendo $uri"),
          FutureBuilder(
            future: http.get(Uri.parse('https://healthys-express-backend-production.up.railway.app$uri')),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              String text = "";
              if (snapshot.hasData) text = snapshot.data.body;
              return Text(text);
            },
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.maybePop(context);
            },
            child: const Text("volver"),
          ),
        ],
      ),
    );
  }
}