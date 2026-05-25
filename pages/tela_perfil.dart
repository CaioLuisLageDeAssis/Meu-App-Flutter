import 'package:flutter/material.dart';

class TelaPerfil extends StatelessWidget {
  const TelaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Perfil'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 10, 194, 148),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView( 
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 30), 
              const CircleAvatar(
                radius: 60,
                backgroundColor: Color.fromARGB(255, 10, 194, 148),
                child: Icon(
                  Icons.person,
                  size: 70,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Caio Luis',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Aluno Cotemig 3° ano',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.email),
                  title: const Text('Email'),
                  subtitle: const Text('12400246@aluno.cotemig.com'),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.phone),
                  title: const Text('Telefone'),
                  subtitle: const Text('(31) 99999-9999'),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.location_on),
                  title: const Text('Cidade'),
                  subtitle: const Text('Belo Horizonte - MG'),
                ),
              ),
              const SizedBox(height: 30),
              
              ElevatedButton.icon(
                onPressed: () {
                  print('Editar perfil');
                },
                icon: const Icon(Icons.edit),
                label: const Text('Editar Perfil'),
              ),
              
              const SizedBox(height: 12),

              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 10, 194, 148),
                  side: const BorderSide(color: Color.fromARGB(255, 10, 194, 148)),
                ),
                onPressed: () {
                  Navigator.pop(context); 
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Voltar para o Menu'),
              ),

              const SizedBox(height: 24),

              const Text(
                'Caio Luis Lage de Assis - 3A1',
                style: TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  color: Colors.black38,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
