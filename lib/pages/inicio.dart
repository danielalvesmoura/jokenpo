import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Inicio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Jokenpo"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('images/pedra.png'),
          ElevatedButton(
            onPressed: () {
              context.go('/game');
            },
            child: Text("Jogar"),
          ),
        ],
      ),
    ); 
  }
}
