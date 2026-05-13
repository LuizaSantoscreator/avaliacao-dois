import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/item_model.dart';

class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts"; // Exemplo de API pública

  Future<List<Item>> buscarItens() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      // Limitando a 10 itens para o exemplo
      return body.take(10).map((json) => Item(
        id: json['id'],
        nome: json['title'],
        descricao: json['body'],
      )).toList();
    } else {
      throw "Falha ao carregar dados da API";
    }
  }
  
  // Aqui você implementaria o POST, PUT e DELETE seguindo a mesma lógica
}