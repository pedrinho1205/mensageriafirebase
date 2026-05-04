import 'package:flutter/material.dart';
import 'package:mensageria_firebase/widgets/botoes.dart';
import 'package:mensageria_firebase/widgets/input.dart';
import 'package:mensageria_firebase/widgets/meutexto.dart';
import 'mensagens/messagesFirestore.dart';


class MenuFirestore extends StatefulWidget {
  const MenuFirestore({Key? key}) : super(key: key);

  @override
  State<MenuFirestore> createState() => _MenuFirestoreState();
}

class _MenuFirestoreState extends State<MenuFirestore> {
  final _user = TextEditingController();
  final _friend = TextEditingController();

  void _irParaMensagens() {
    if (_user.text.trim().isEmpty || _friend.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Preencha seu usuário e o amigo!")),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MessagesFirestore(
          user: _user.text.trim(),
          friend: _friend.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Escolha a opção"),
        actions: const [
          Icon(Icons.person),
          SizedBox(width: 10),
          Icon(Icons.settings),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Botoes("Conversar", onPressed: _irParaMensagens),
          const SizedBox(height: 16),
          MeuTexto("Seu usuário:", 14, Colors.black),
          InputTextos(_user, "", "Digite seu nome"),
          const SizedBox(height: 20),
          MeuTexto("Com quem você quer conversar?", 14, Colors.black),
          InputTextos(_friend, "", "Nome do amigo"),
          const SizedBox(height: 20),
          Botoes("Histórico de mensagens", onPressed: _irParaMensagens),
        ],
      ),
    );
  }
}