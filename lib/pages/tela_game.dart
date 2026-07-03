import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TelaGame extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Jokenpo"),
        leading: IconButton(
          onPressed: () {
            context.go('/');
          }, 
          icon: Icon(Icons.arrow_back)
        ),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Escolha uma opção para jogar:",
            style: TextStyle(
              decoration: TextDecoration.none,
              color: Colors.black,
            ),
          ),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  context.go('/game/resultado/pedra');
                },
                child: SizedBox(
                  width: 150,
                  height:150,
                  child: Image.asset('images/pedra.png')
                ),
              ),

              InkWell(
                onTap: () {
                  context.go('/game/resultado/tesoura');
                },
                child: SizedBox(
                  width: 150,
                  height: 150,
                  child: Image.network(
                    "https://images.tcdn.com.br/img/img_prod/406359/tesoura_escolar_multiuso_13cm_lamina_de_aco_inox_e_corpo_plastico_masterprint_mp502_3741_1_bbda60f9f34b62fcca20c6dbea7787e7_20220707124956.jpg",
                  ),
                ),
              ),

              InkWell(
                onTap: () {
                  context.go('/game/resultado/papel');
                },
                child: SizedBox(
                  width: 150,
                  height: 150,
                  child: Image.network(
                    "https://images.tcdn.com.br/img/img_prod/1173379/papel_cartao_ap_40_120_grs_1x50_a4_18170_2_5e035952ca9a7a15cb6df56c8a82803a.jpg",
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ); 
  }
}