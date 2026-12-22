
import 'package:flutter/material.dart';
import 'calculadora_page.dart';
import 'acerca_page.dart';

class InicioPage extends StatefulWidget {
  const InicioPage({super.key, required this.title});

  final String title;

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  int paginaSeleccionada = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 45),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    Icons.calculate,
                    size: 35,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Menú principal',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Principal'),
              selected: paginaSeleccionada == 0,
              selectedColor: Colors.blue,
              onTap: () {
                setState(() {
                  paginaSeleccionada = 0;
                });
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.calculate),
              title: const Text('Calculadora'),
              selected: paginaSeleccionada == 1,
              selectedColor: Colors.blue,
              onTap: () {
                setState(() {
                  paginaSeleccionada = 1;
                });
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Acerca de'),
              selected: paginaSeleccionada == 2,
              selectedColor: Colors.blue,
              onTap: () {
                setState(() {
                  paginaSeleccionada = 2;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: _mostrarPagina(),
    );
  }

  Widget _mostrarPagina() {
    switch (paginaSeleccionada) {
      case 1:
        return const CalculadoraPage();

      case 2:
        return const AcercaPage();

      default:
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.school,
                size: 65,
                color: Colors.blueGrey,
              ),
              SizedBox(height: 20),
              Text(
                'Bienvenidos a Flutter',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Abre el menú para usar la calculadora.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blueGrey,
                ),
              ),
            ],
          ),
        );
    }
  }
}
