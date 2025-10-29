// Importa o arquivo que contém a tela principal (HomeScreen) do app.
import 'package:meuapp8/home_screen.dart';

// Importa o arquivo que contém a lógica (ViewModel) usada pela tela HomeScreen.
import 'package:meuapp8/home_view_model.dart';

// Importa o pacote principal do Flutter com widgets e temas prontos (Material Design).
import 'package:flutter/material.dart';

// Importa o pacote Provider, usado para gerenciar estado (compartilhar dados entre widgets).
import 'package:provider/provider.dart';

void main() {
  // Função principal que inicia o app.
  runApp(
    // Executa o aplicativo Flutter.
    MultiProvider(
      // Permite registrar múltiplos provedores de estado no app.
      providers: [ChangeNotifierProvider(create: (_) => HomeViewModel())],
      // Cria um provedor do tipo ChangeNotifier para o HomeViewModel (gerencia dados e atualizações da tela).
      child: const MyApp(),
      // Define o widget raiz (MyApp) como filho do provedor.
    ),
  );
}

// Define o widget principal do app, que não muda (StatelessWidget).
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // Construtor que aceita uma chave opcional (usada internamente pelo Flutter).

  @override
  Widget build(BuildContext context) {
    // Método que constrói a interface do app.
    return MaterialApp(
      // Cria o aplicativo Flutter com tema e rotas configuradas.
      title: 'Flutter Demo',
      // Define o título do app (aparece em alguns lugares como o título da janela).
      theme: ThemeData(
        // Define o tema visual do app.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        // Cria um esquema de cores baseado em uma cor principal (roxo escuro).
      ),
      //Opcao abaixo para usar um tema escuro:
      /*theme: ThemeData(
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
      background: Colors.lightBlue[100]!,
      surface: Colors.lightBlue[50]!,
      primary: Colors.deepPurple,
    ),
  ),
      darkTheme: ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
      background: Colors.grey[900]!,
      surface: Colors.grey[800]!,
      primary: Colors.deepPurple,
    ),
  ),*/
      home: const HomeScreen(title: 'Flutter Demo Home Page'),
      // Define a tela inicial do app (HomeScreen) com um título.
    );
  }
}
