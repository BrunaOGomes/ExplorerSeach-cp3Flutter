// Importa o arquivo que contém a classe Explorer (modelo de dados usado na aplicação).
import 'package:meuapp8/explorer.dart';

// Importa o pacote principal do Flutter com widgets e funcionalidades básicas.
import 'package:flutter/material.dart';

// CAMADA DE REGRAS DE NEGÓCIO
// Classe responsável pela lógica e manipulação dos dados (sem interface visual).
class HomeViewModel extends ChangeNotifier {
  // Cria uma lista vazia que vai armazenar objetos do tipo Explorer.
  final List<Explorer> listExplorers = [];

  // Método para adicionar um novo Explorer à lista.
  void add(String name, String age) {
    // Cria um novo objeto Explorer com os valores recebidos (converte 'age' de texto para número).
    final patient = Explorer(name: name, age: int.parse(age));
    // Adiciona o objeto criado à lista.
    listExplorers.add(patient);
    // Notifica os widgets que usam esses dados para atualizarem a tela.
    notifyListeners();
  }

  // Método para remover um Explorer específico da lista.
  void remove(Explorer value) {
    // Remove o objeto passado como parâmetro da lista.
    listExplorers.remove(value);
    // Notifica os widgets que usam esses dados para atualizarem a tela.
    notifyListeners();
  }
}
