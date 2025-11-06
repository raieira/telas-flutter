import 'package:flutter/material.dart';
import 'tela_02.dart';
import 'tela_01.dart';
import 'tela_03.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'telas visuais',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MenuInicial(),
    );
  }
}

class MenuInicial extends StatelessWidget {
  const MenuInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('telas em flutter'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "escolha uma tela para visualizar:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 40),

              _botaoTela(
                context,
                titulo: "tela 01",
                cor: Colors.blue,
                destino: const TelaPresenca(),
              ),

             
              _botaoTela(
                context,
                titulo: "tela 02",
                cor: Colors.green,
                destino: const TelaPlantas(),
              ),

            
              _botaoTela(
                context,
                titulo: "tela 03",
                cor: Colors.black,
                destino: const TelaRegistro(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _botaoTela(BuildContext context,
      {required String titulo,
      required Color cor,
      required Widget destino}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: cor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => destino),
            );
          },
          child: Text(
            titulo,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
