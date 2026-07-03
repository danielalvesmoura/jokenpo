import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class asdf extends StatefulWidget {
  @override
  asdfState createState() => asdfState();
}

class asdfState extends State<asdf> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "teste",
            style: TextStyle(
              decoration: TextDecoration.none,
              color: Colors.black,
            ),
          ),

          TextField(
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Digite seu nome",
            ),
          ),

          ElevatedButton(
            onPressed: () {
              String nome = controller.text;
              context.go('seguinte/$nome');
            },
            child: Text("proxima tela"),
          ),
        ],
      ),
    );
  }
}
