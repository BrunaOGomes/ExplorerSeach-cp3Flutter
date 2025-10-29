// Importa o arquivo que contém a lógica (ViewModel) usada para manipular os dados.
import 'package:meuapp8/home_view_model.dart';

// Importa o pacote principal do Flutter (widgets, temas, etc).
import 'package:flutter/material.dart';

// Importa o pacote Provider, usado para acessar e atualizar o estado gerenciado pelo ViewModel.
import 'package:provider/provider.dart';

// CAMADA DE APRESENTAÇÃO (TELA)
// Essa classe representa a tela principal do aplicativo.
class HomeScreen extends StatefulWidget {
  // Propriedade que armazena o título da tela.
  final String title;

  // Construtor da tela, exigindo que o título seja informado.
  const HomeScreen({super.key, required this.title});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// Classe que guarda o estado da tela (usada porque a tela muda dinamicamente).
class _HomeScreenState extends State<HomeScreen> {
  // Chave global usada para identificar o formulário.
  GlobalKey _formKey = GlobalKey<FormState>();

  // Controladores para capturar o texto digitado nos campos de nome e idade.
  late TextEditingController _nameController;
  late TextEditingController _ageController;

  // Objeto que representa a ViewModel (camada de regras de negócio).
  late HomeViewModel _homeViewModel;

  @override
  void initState() {
    // Inicializa os controladores de texto quando a tela é criada.
    _nameController = TextEditingController();
    _ageController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    // Libera os controladores de texto da memória quando a tela é fechada.
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  // Permite acessar a ViewModel (HomeViewModel) dentro da tela.
  @override
  void didChangeDependencies() {
    // Obtém a instância do HomeViewModel registrada no Provider.
    _homeViewModel = Provider.of<HomeViewModel>(context, listen: false);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    // Atualiza automaticamente a interface sempre que os dados da ViewModel mudarem.
    _homeViewModel = context.watch<HomeViewModel>();

    return Scaffold(
      // Estrutura básica da tela (com AppBar e corpo).
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          // Linha com os campos de entrada e o botão "Salvar".
          Row(
            children: [
              // Campo de texto para digitar o nome.
              Expanded(
                child: TextField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: "Informe o nome"),
                ),
              ),
              // Campo de texto para digitar a idade.
              Expanded(
                child: TextField(
                  controller: _ageController,
                  decoration: InputDecoration(labelText: "Informe a idade"),
                ),
              ),
              // Botão "Salvar" dentro de um container com tamanho fixo.
              Container(
                height: 50.0, // Define a altura do botão.
                width: 150.0, // Define a largura do botão.
                child: ElevatedButton(
                  onPressed: () {
                    // Pega o texto digitado nos campos.
                    final name = _nameController.text;
                    final age = _ageController.text;
                    // Chama o método 'add' da ViewModel para adicionar um novo explorador.
                    _homeViewModel.add(name, age);
                  },
                  child: Text("Salvar"), // Texto exibido no botão.
                ),
              ),
            ],
          ),
          // Lista que exibe todos os exploradores cadastrados.
          Expanded(
            flex:
                7, // Define a proporção de espaço que essa parte ocupa na tela.
            child: ListView.builder(
              // Quantidade de itens exibidos na lista.
              itemCount: _homeViewModel.listExplorers.length,
              // Constrói cada item da lista.
              itemBuilder: (context, index) {
                return ListTile(
                  // Exibe o nome do explorador.
                  title: Text("${_homeViewModel.listExplorers[index].name}"),
                  // Exibe a idade do explorador.
                  subtitle: Text("${_homeViewModel.listExplorers[index].age}"),
                  // Ícone de lixeira para remover o item da lista.
                  trailing: IconButton(
                    onPressed: () {
                      // Remove o item da lista chamando o método 'remove' da ViewModel.
                      _homeViewModel.remove(
                        _homeViewModel.listExplorers[index],
                      );
                    },
                    icon: Icon(Icons.delete), // Ícone de exclusão.
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
