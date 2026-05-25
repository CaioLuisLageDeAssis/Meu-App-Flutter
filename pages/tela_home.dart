import 'package:flutter/material.dart';
import 'package:galo_att/widgets/card_icone.dart';
import 'package:galo_att/pages/tela_perfil.dart';
import 'package:galo_att/pages/tela_notificacoes.dart';
import 'package:galo_att/pages/tela_favoritos.dart';
import 'package:galo_att/pages/tela_configuracoes.dart';

class TelaHome extends StatelessWidget {
  const TelaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu App Caio Luis - 3a1'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            
            CardIcone(
              icone: Icons.person,
              titulo: 'Perfil do Usuário',
              descricao: 'Gerencie seus dados pessoais, altere sua foto de perfil e veja suas estatísticas.',
              textoBotao: 'Acessar Perfil',
              cor: const Color.fromARGB(255, 13, 0, 199),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TelaPerfil()),
                );
              },
            ),

            CardIcone(
              icone: Icons.settings,
              titulo: 'Configurações',
              descricao: 'Ajuste preferências de privacidade, mude o tema visual e gerencie permissões.',
              textoBotao: 'Abrir Ajustes',
              cor: const Color.fromARGB(255, 71, 71, 71),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TelaConfiguracoes()),
                );
              },
            ),

            CardIcone(
              icone: Icons.favorite,
              titulo: 'Meus Favoritos',
              descricao: 'Visualize todos os itens marcados como favoritos e gerencie suas coleções.',
              textoBotao: 'Ver Favoritos',
              cor: Colors.red,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TelaFavoritos()),
                );
              },
            ),

           
            CardIcone(
              icone: Icons.notifications,
              titulo: 'Notificações',
              descricao: 'Fique por dentro de alertas importantes e mensagens de sistema urgentes.',
              textoBotao: 'Checar Alertas',
              cor: const Color.fromARGB(255, 10, 192, 174),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TelaNotificacoes()),
                );
              },
            ),

            
            CardIcone(
              icone: Icons.info_outline,
              titulo: 'Ajuda rápida & Suporte',
              descricao: 'Clique para abrir informações instantâneas sobre o funcionamento do app.',
              textoBotao: 'Ver Detalhes',
              cor: Colors.orange,
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (context) {
                    return Container(
                      padding: const EdgeInsets.all(20),
                      height: 220,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          const Text(
                            'ℹ️ Central de Informações',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange),
                          ),
                          const Text(
                            'Esse painel inferior traz respostas rápidas sem sair da tela home.',
                            textAlign: TextAlign.center,
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
                            onPressed: () {
                              Navigator.pop(context); 
                            },
                            icon: const Icon(Icons.close),
                            label: const Text('Fechar Painel'),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
