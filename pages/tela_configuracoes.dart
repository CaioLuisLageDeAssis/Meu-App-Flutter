import 'package:flutter/material.dart';
import 'package:galo_att/widgets/card_icone.dart'; 

class TelaConfiguracoes extends StatefulWidget {
  const TelaConfiguracoes({super.key});

  @override
  State<TelaConfiguracoes> createState() => _TelaConfiguracoesState();
}

class _TelaConfiguracoesState extends State<TelaConfiguracoes> {
  bool _notificacoesAtivas = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações Gerais'),
        backgroundColor: const Color.fromARGB(255, 71, 71, 71),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView( 
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.settings, size: 80, color: Color.fromARGB(255, 71, 71, 71)),
            const SizedBox(height: 16),
            const Text(
              'Painel de Ajustes',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Text(
                'Gerencie as preferências visuais, segurança e dados da sua conta.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
            ),
            
            const Divider(height: 32),

            CardIcone(
              icone: Icons.lock_outline,
              titulo: 'Privacidade da Conta',
              descricao: 'Altere suas senhas de acesso, gerencie a autenticação em duas etapas e dados salvos.',
              textoBotao: 'Gerenciar Conta',
              cor: const Color.fromARGB(255, 71, 71, 71),
              onPressed: () {
                print('Acessou gerenciamento de conta');
              },
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: SwitchListTile(
                secondary: const Icon(Icons.notifications_active, color: Color.fromARGB(255, 71, 71, 71)),
                title: const Text('Alertas Sonoros'),
                subtitle: const Text('Ativar sons para notificações urgentes'),
                value: _notificacoesAtivas,
                activeColor: const Color.fromARGB(255, 71, 71, 71),
                onChanged: (bool valor) {
                  setState(() {
                    _notificacoesAtivas = valor;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 71, 71, 71), 
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Confirmar & Voltar'),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
