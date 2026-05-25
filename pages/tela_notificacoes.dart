import 'package:flutter/material.dart';
import 'package:galo_att/widgets/card_icone.dart';

class TelaNotificacoes extends StatelessWidget {
  const TelaNotificacoes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Central de Alertas'),
        backgroundColor: const Color.fromARGB(255, 10, 192, 174),
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            const Icon(Icons.notifications_active, size: 70, color: Color.fromARGB(255, 10, 192, 174)),
            const SizedBox(height: 20),
            const Text(
              '1 Notificação não vista',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            CardIcone(
              icone: Icons.notifications,
              titulo: 'Notificação Youtube',
              descricao: 'Top 10 dribles do bruxo!!',
              textoBotao: 'Ver video',
              cor: const Color.fromARGB(255, 10, 192, 174),
              onPressed: () {
                
              },
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 10, 192, 174), foregroundColor: Colors.white),
              onPressed: () => Navigator.pop(context),
              child: const Text('Marcar todas como lidas e Sair'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Aluno: Caio Luis Lage de Assis - 3A1',
              style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
