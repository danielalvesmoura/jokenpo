import 'package:flutter/material.dart';
import 'package:jokenpo/pages/inicio.dart';
import 'package:jokenpo/pages/tela_game.dart';
import 'package:go_router/go_router.dart';
import 'package:jokenpo/pages/tela_resultado.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final GoRouter _routes = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder:(context, state) => Inicio(),
      ),

      GoRoute(
        path: '/game',
        builder:(context, state) {
          return TelaGame();
        },
      ),

      GoRoute(
        path: '/game/resultado/:escolha',
        builder: (context, state) {
          final escolha = state.pathParameters['escolha'];
          return TelaResultado(escolha: escolha,);
        },
      ),
    ]
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _routes,
    );
  }
}
