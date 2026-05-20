import 'package:flutter/material.dart';

void main() {
  runApp(const Aplicativo());
}

class Aplicativo extends StatelessWidget {
  const Aplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contatos',
      theme: ThemeData.dark(),
      home: const PaginaContatos(),
    );
  }
}

class Contato {
  final String nome;
  final String mensagem;
  final String horario;

  const Contato({
    required this.nome,
    required this.mensagem,
    required this.horario,
  });
}

class PaginaContatos extends StatelessWidget {
  const PaginaContatos({super.key});

  final List<Contato> contatos = const [
    Contato(
      nome: 'Carlos',
      mensagem: 'Vamos jogar hoje?',
      horario: '09:15',
    ),
    Contato(
      nome: 'Fernanda',
      mensagem: 'Cheguei em casa!',
      horario: '10:42',
    ),
    Contato(
      nome: 'João',
      mensagem: 'Me manda o arquivo.',
      horario: '12:30',
    ),
    Contato(
      nome: 'Amanda',
      mensagem: 'Bom dia 😊',
      horario: '14:10',
    ),
    Contato(
      nome: 'Ricardo',
      mensagem: 'Partiu cinema?',
      horario: '18:55',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121B22),

      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        title: const Text('WhatsApp'),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.camera_alt_outlined),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.search),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.more_vert),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: contatos.length,

        itemBuilder: (contexto, indice) {
          final contato = contatos[indice];

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),

            leading: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.green,
              child: const Icon(
                Icons.person,
                color: Colors.white,
                size: 30,
              ),
            ),

            title: Text(
              contato.nome,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                contato.mensagem,
                style: TextStyle(
                  color: Colors.grey[400],
                ),
              ),
            ),

            trailing: Text(
              contato.horario,
              style: const TextStyle(
                color: Colors.green,
                fontSize: 12,
              ),
            ),
          );
        },
      ),
    );
  }
}