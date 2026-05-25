import 'package:flutter/material.dart';
import 'package:galo_att/widgets/card_icone.dart';

class TelaFavoritos extends StatelessWidget {
  const TelaFavoritos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Favoritos'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.favorite, size: 80, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Sua Lista de Favoritos',
              style: TextStyle(fontSize: 22, color: Colors.red, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            CardIcone(
              icone: Icons.favorite,
              titulo: 'Video favorito',
              descricao: 'Top 10 dribles do bruxo!!',
              textoBotao: 'Ver favorito',
              cor: const Color.fromARGB(255, 255, 0, 0),
              onPressed: () {
                
              },
            ),
            const SizedBox(height: 24),
            IconButton.filled(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close, color: Colors.white),
            )
          ],
        ),
      ),
    );
  }
}
