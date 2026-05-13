class Item {
  int? id;
  String nome;
  String descricao;

  Item({this.id, required this.nome, required this.descricao});

  // Converte um Item para Map (para salvar no Banco de Dados)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'descricao': descricao,
    };
  }

  // Converte um Map para Item (para ler do Banco de Dados ou JSON)
  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'],
      nome: map['nome'],
      descricao: map['descricao'],
    );
  }
}