
import 'package:flutter/material.dart';

class AcercaPage extends StatelessWidget {
  const AcercaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Acerca de mi aplicación Flutter',
        style: TextStyle(
          fontSize: 20,
        ),
      ),
    );
  }
}
