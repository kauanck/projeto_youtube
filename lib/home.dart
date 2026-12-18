import 'package:material_ui/material_ui.dart';
import 'package:projeto_youtube/custom_search.dart';
import 'package:projeto_youtube/telas/biblioteca.dart';
import 'package:projeto_youtube/telas/em_alta.dart';
import 'package:projeto_youtube/telas/inicio.dart';
import 'package:projeto_youtube/telas/inscricoes.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _indiceAtual = 0;
  String _resultado = "";

  @override
  Widget build(BuildContext context) {

    List<Widget> telas = [
      Inicio(pesquisa: _resultado),
      EmAlta(),
      Inscricoes(),
      Biblioteca(),
    ];

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.black,
        ), 
        backgroundColor: Colors.white,
        title: Image.asset(
          "images/youtube.png",
          width: 100,
          height: 25,
          ), 
        actions: [

          IconButton(
            icon: Icon(Icons.search),
              onPressed: () async {
                String? res = await showSearch(
                  context: context,
                  delegate: CustomSearch(),
                );
                setState(() {
                  _resultado = res ?? "";
                });
              },
            ),
        //   //   icon: Icon(Icons.search),
        //   //   onPressed: () {
        //   //     print("acao: pesquisa");
        //   //   }
        //   // ),
        //   IconButton(
        //     icon: Icon(Icons.videocam),
        //     onPressed: () {
        //       print("acao: videocam");
        //     }
        //   ),
        //   // IconButton(
        //   //   icon: Icon(Icons.search),
        //   //   onPressed: () {
        //   //     print("acao: pesquisa");
        //   //   }
        //   // ),
        //   IconButton(
        //     icon: Icon(Icons.account_circle),
        //     onPressed: () {
        //       print("acao: conta");
        //     }
        //   ),
         ],
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: telas[_indiceAtual],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (indice) {
          setState(() {
            _indiceAtual = indice;
          });
        },
        type: BottomNavigationBarType.fixed,
        fixedColor: Colors.red,
        items: [
          BottomNavigationBarItem(
            //backgroundColor: Colors.white,
            label: "Início",
            icon: Icon(Icons.home)
          ),
          BottomNavigationBarItem(
            //backgroundColor: Colors.white,
            label: "Em Alta",
            icon: Icon(Icons.whatshot)
          ),
          BottomNavigationBarItem(
            //backgroundColor: Colors.white,
            label: "Inscrições",
            icon: Icon(Icons.subscriptions)
          ),
          BottomNavigationBarItem(
            //backgroundColor: Colors.white,
            label: "Biblioteca",
            icon: Icon(Icons.folder)
          ),
        ]
      ),
    );
  }
}