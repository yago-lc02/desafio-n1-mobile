import 'package:desafio/detalhes_gabriel.dart';
import 'package:flutter/material.dart';

class TelaAzul extends StatefulWidget {
  final int indexAbaPadrao;

  const TelaAzul({super.key, required this.indexAbaPadrao});

  @override
  State<TelaAzul> createState() => _TelaAzulState();
}

class _TelaAzulState extends State<TelaAzul> {
  
  late int indexTab;
  bool verDetalhesGabriel = false;

  @override
  void initState() {
    super.initState();
    indexTab = widget.indexAbaPadrao;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        onTap: (int index) {
          setState(() {
            indexTab = index;
            verDetalhesGabriel = false;
          });
        },
        currentIndex: indexTab,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.menu),label: 'Gabriel',),
          BottomNavigationBarItem(icon: Icon(Icons.build),label: 'Rafael',),
          BottomNavigationBarItem(icon: Icon(Icons.contact_page),label: 'Yago',),
        ],
    ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (indexTab == 0)
              if (!verDetalhesGabriel)
                ElevatedButton(
                  onPressed: (){
                    setState(() {
                      verDetalhesGabriel = true;
                    });
                  },
                  child: Text('Ir para tela de Detalhes de Gabriel'),
                )
              else
                const DetalhesGabriel(),
            if (indexTab == 1) Icon(Icons.build,),
            if (indexTab == 2) Icon(Icons.contact_page,),
          ],
        ),
      ),
    );
  }
}