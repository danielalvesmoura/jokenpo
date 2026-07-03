import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TelaResultado extends StatelessWidget {
  final String? escolha;
  late String computador;
  late String resultado;

  TelaResultado({
    required this.escolha
  }) {
    final random = Random();
    int numero = random.nextInt(3) + 1;

    switch (numero) {
      case 1:
        computador = "pedra";
        break;

      case 2:
        computador = "tesoura";
        break;

      case 3:
        computador = "papel";
        break;

      default:
        computador = "pedra";
        break;
    }

    if(computador == escolha) {
      resultado = "Empatou";
    } else if(
      (computador == "pedra" && escolha == "tesoura")
      || (computador == "tesoura" && escolha == "papel")
      || (computador == "papel" && escolha == "pedra")
      ) {
      resultado = "Você perdeu";
    } else if(
      (escolha == "pedra" && computador == "tesoura")
      || (escolha == "tesoura" && computador == "papel")
      || (escolha == "papel" && computador == "pedra")
    ) {
      resultado = "Você ganhou";
    }

  }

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
          Text(
            resultado,
            style: TextStyle(
              decoration: TextDecoration.none,
              color: Colors.black,
            ),
          ),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text(
                    "Jogador",
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(
                    width: 150,
                    height: 150,
                    child: Image.asset('images/$escolha.png'),
                  ),


                ],
              ),

              SizedBox(width: 50,),

              Column(
                children: [
                  Text(
                    "Computador",
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(
                    width: 150,
                    height: 150,
                    child: Image.asset('images/$computador.png'),
                  ),
                ],
              ),

              
              
            ],
          ),

          ElevatedButton(
            onPressed: () {
              context.go('/game');
            },
            child: Text("Voltar"),
          ),
        ],
      ),
    ); 
  }
}
