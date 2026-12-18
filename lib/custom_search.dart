import 'package:material_ui/material_ui.dart';

class CustomSearch  extends SearchDelegate <String> {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = "";
        },
      ),
    ];
  }

 
  @override
    Widget? buildLeading(BuildContext context) {
     return IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
          close(context, "");
          },
        );
      }


  @override
Widget buildResults(BuildContext context) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    close(context, query);
  });

  return Container();
}

  
@override
Widget buildSuggestions(BuildContext context) {

  List<String> lista = [
    "Android",
    "Android navegacao",
    "IOS",
    "Jogos"
  ];

  lista = lista.where(
    (texto) => texto.toLowerCase().startsWith(query.toLowerCase())
  ).toList();

  if (lista.isEmpty) {
    return Center(
      child: Text("Nenhuma sugestão encontrada"),
    );
  }

  return ListView.builder(
    itemCount: lista.length,
    itemBuilder: (context, index) {
      return ListTile(
        title: Text(lista[index]),
        onTap: () {
          query = lista[index];
          showResults(context);
        },
      );
    },
  );
}

}
