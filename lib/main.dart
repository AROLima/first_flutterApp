import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  // Construtor do App
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      initialRoute: '/', // raiz

      routes: {
        '/': (context) => const Home(),
      },
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //barra superior
      appBar: AppBar(
        //Título e estilo do título
        title: const Text(
          'Meu flutinho',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold
          ),
        ),
        backgroundColor: Colors.black, //cor de fundo da barra
        foregroundColor: Colors.white , // cor de texto da barra
        centerTitle: true, //centraliza o título
      ),

      // corpo da página com conteúdo centralizado
      body: const Center (
        //coluna com vários widgets empilhados
        child:Column(
          //centraliza o conteúdo da coluna
        crossAxisAlignment:  CrossAxisAlignment.center,
        //transforma os widgets em flexbox
        mainAxisSize:  MainAxisSize.max,
        //os widgets desse elemento
        children: [
          Text("Coisa"),
          Text("Treco"),
          Text("Mais alguma coisa"),
        ],
        ),
      ),

      //rodapé
      bottomNavigationBar: const Text('Rodapé de Hello World!'),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [

            //menu lateral (hamburger)
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.grey),
              child: Text('Meu Menu'),
            ),

            //itens do menu
            ListTile(
              leading: Icon(Icons.home), //ícone do item
              title: Text('Home'), //texto do item
            ),
            ListTile(
              leading: Icon(Icons.speaker_notes),
              title: Text('Contatos'),
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text('Sobre'),
            )
          ],
        ),
      ),
    );
  }
}
