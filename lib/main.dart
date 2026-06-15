import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const MoodApp(),
    ),
  );
}

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: const MoodPage(),
    );
  }
}

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});

  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  Color cor = const Color.fromARGB(255, 200, 208, 255);
  double tamanho = 150;
  IconData icone = Icons.sentiment_neutral;
  String texto = "Escolha um humor:";
  String mensagem = "";
  double borda = 20;
  double opacidade = 0;

  void mudarHumor(String humor) {
    setState(() {
      opacidade = 1;

      switch (humor) {
        case "Feliz":
          cor = const Color.fromARGB(255, 223, 214, 133);
          tamanho = 180;
          icone = Icons.sentiment_very_satisfied;
          texto = "Estou feliz!";
          mensagem = "Que bom ver você feliz!";
          borda = 50;
          break;

        case "Calmo":
          cor = const Color.fromARGB(255, 174, 214, 247);
          tamanho = 170;
          icone = Icons.cloud;
          texto = "Tranquilidade por hoje.";
          mensagem = "Aproveite a paz.";
          borda = 30;
          break;

        case "Animado":
          cor = const Color.fromARGB(255, 255, 201, 120);
          tamanho = 190;
          icone = Icons.flash_on;
          texto = "Disposição!";
          mensagem = "Aproveite a sua energia!";
          borda = 10;
          break;
      }
    });
  }

  Widget cenaHumor() {
    if (texto == "Hoje estou feliz!") {
      return TweenAnimationBuilder(
        tween: Tween(begin: 0.8, end: 1.2),
        duration: const Duration(seconds: 1),
        builder: (context, value, child) {
          return Transform.scale(
            scale: value,
            child: const Icon(
              Icons.wb_sunny,
              size: 80,
              color: Color.fromARGB(255, 255, 192, 98),
            ),
          );
        },
      );
    }

    if (texto == "Tranquilidade por hoje.") {
      return const Icon(
        Icons.cloud,
        size: 80,
        color: Color.fromARGB(255, 160, 225, 255),
      );
    }

    if (texto == "Disposição!") {
      return TweenAnimationBuilder(
        tween: Tween(begin: 0.0, end: 20.0),
        duration: const Duration(seconds: 1),
        builder: (context, value, child) {
          return Transform.translate(
            offset: Offset(0, value),
            child: const Icon(
              Icons.bolt,
              size: 80,
              color: Color.fromARGB(255, 255, 154, 123),
            ),
          );
        },
      );
    }

    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mood App"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 20),

                const Text(
                  "Escolha seu humor do dia!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => mudarHumor("Feliz"),
                      child: const Text("Feliz"),
                    ),
                    ElevatedButton(
                      onPressed: () => mudarHumor("Calmo"),
                      child: const Text("Calmo"),
                    ),
                    ElevatedButton(
                      onPressed: () => mudarHumor("Animado"),
                      child: const Text("Animado"),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                AnimatedContainer(
                  duration: const Duration(seconds: 1),
                  width: tamanho,
                  height: tamanho,
                  decoration: BoxDecoration(
                    color: cor,
                    borderRadius: BorderRadius.circular(borda),
                  ),
                  child: Icon(
                    icone,
                    size: 80,
                    color: const Color.fromARGB(255, 255, 138, 216),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  texto,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20),
                ),

                const SizedBox(height: 20),

                AnimatedOpacity(
                  opacity: opacidade,
                  duration: const Duration(seconds: 1),
                  child: Text(
                    mensagem,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),

                const SizedBox(height: 20),

                AnimatedOpacity(
                  opacity: opacidade,
                  duration: const Duration(seconds: 1),
                  child: cenaHumor(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
