// Importa o arquivo que contém a classe Patient (modelo de dados usado na aplicação).
import 'package:meuapp8/patient.dart';

// Importa o pacote principal do Flutter com widgets e ferramentas básicas.
import 'package:flutter/material.dart';

// CAMADA DE REGRAS DE NEGÓCIO
// Classe responsável pela lógica e manipulação dos dados dos pacientes (sem interface visual).
class HomeViewModelPatient extends ChangeNotifier {
  // Cria uma lista vazia que vai armazenar objetos do tipo Patient.
  final List<Patient> listPatients = [];

  // Método para adicionar um novo paciente à lista.
  void add(String name, String age) {
    // Cria um novo objeto Patient com os valores recebidos (converte 'age' de texto para número).
    final patient = Patient(name: name, age: int.parse(age));
    // Adiciona o objeto criado à lista de pacientes.
    listPatients.add(patient);
    // Notifica os widgets que usam esses dados para atualizarem a tela.
    notifyListeners();
  }

  // Método para remover um paciente específico da lista.
  void remover(Patient patient) {
    // Remove o paciente passado como parâmetro da lista.
    listPatients.remove(patient);
    // Notifica os widgets que usam esses dados para atualizarem a tela.
    notifyListeners();
  }
}
