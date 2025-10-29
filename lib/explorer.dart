// Classe que representa um explorador (modelo de dados usado na aplicação).
class Explorer {
  // Atributo opcional para o identificador do explorador.
  int? id;
  // Atributo opcional para o nome do explorador.
  String? name;
  // Atributo opcional para a idade do explorador.
  int? age;

  // Construtor da classe, que permite criar um objeto Explorer com valores opcionais.
  Explorer({this.id, this.name, this.age});

  // Construtor que cria um objeto Explorer a partir de um mapa JSON.
  Explorer.fromJson(Map<String, dynamic> json) {
    id = json['id']; // Lê o campo "id" do JSON e armazena em 'id'.
    name = json['name']; // Lê o campo "name" do JSON e armazena em 'name'.
    age = json['age']; // Lê o campo "age" do JSON e armazena em 'age'.
  }

  // Método que converte o objeto Explorer em um mapa JSON (para salvar ou enviar dados).
  Map<String, dynamic> toJson() {
    // Cria um mapa vazio para armazenar os dados.
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id; // Adiciona o id ao mapa.
    data['name'] = name; // Adiciona o nome ao mapa.
    data['age'] = age; // Adiciona a idade ao mapa.
    return data; // Retorna o mapa completo.
  }
}
