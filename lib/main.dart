import 'package:flutter/material.dart';
import 'models/item_model.dart';
import 'services/api_service.dart';

void main() => runApp(MaterialApp(home: TelaPrincipal()));

class TelaPrincipal extends StatefulWidget {
  @override
  _TelaPrincipalState createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  ApiService apiService = ApiService();
  late Future<List<Item>> futureItens;

  @override
  void initState() {
    super.initState();
    futureItens = apiService.buscarItens();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meu Catálogo Integrado")),
      body: FutureBuilder<List<Item>>(
        future: futureItens,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Item item = snapshot.data![index];
                return ListTile(
                  title: Text(item.nome),
                  subtitle: Text(item.descricao),
                  leading: CircleAvatar(child: Text(item.id.toString())),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("Erro ao carregar dados"));
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}