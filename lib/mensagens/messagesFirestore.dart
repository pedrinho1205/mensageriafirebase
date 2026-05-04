import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mensageria_firebase/widgets/input.dart';
import 'package:mensageria_firebase/widgets/meutexto.dart';
import '../firebase_options.dart';
import '../models/mensagens.dart';
import '../widgets/input.dart';
import '../widgets/meutexto.dart';
import '../widgets/botoes.dart';
import 'messageList.dart';

class MessagesFirestore extends StatefulWidget {
  final String user;
  final String friend;

  const MessagesFirestore({Key? key, required this.user, required this.friend})
      : super(key: key);

  @override
  State<MessagesFirestore> createState() => _MessagesFirestoreState();
}

class _MessagesFirestoreState extends State<MessagesFirestore> {
  final _msg = TextEditingController();
  final _user = TextEditingController();
  final _friend = TextEditingController();

  List _resultsList = [];
  late QuerySnapshot result;

  // Inicializa a conexão com o Firebase
  Future<void> inicializarFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    Firebase.initializeApp().whenComplete(() => print("Conectado no Firebase"));
  }

  // Envia a mensagem para o Firestore
  void _clicksend(BuildContext ctx) {
    Mensagens ms = new Mensagens();
    ms.friend = _friend.text.toString().trim();
    ms.user = _user.text.toString().trim();
    ms.msg = _msg.text.toString().trim();
    ms.dt = DateTime.now();

    CollectionReference instanciaColecaoFirestore =
    FirebaseFirestore.instance.collection("msg");

    Future<void> addMsg() {
      return instanciaColecaoFirestore
          .doc(ms.dt.toString().trim())
          .set(ms.toJson())
          .then((value) => print("Mensagem adicionada"))
          .catchError((onError) => print("Erro ao gravar no banco $onError"));
    }

    addMsg();
  }

  // Busca mensagens do Firestore
  Future<void> _buscaRegistro() async {
    var banco = FirebaseFirestore.instance.collection("msg");
    var filtroColecao = banco;
    var consulta;

    consulta = await filtroColecao
        .where("friend", isEqualTo: _friend.text.trim())
        .where("user", isEqualTo: _user.text.trim())
        .limit(100);

    result = await consulta.get();
    setState(() {
      _resultsList = result.docs;
    });
  }

  // Monta a lista de mensagens na tela
  Widget ContainerOldMessages() {
    return Container(
      color: Colors.transparent,
      height: 270,
      width: double.maxFinite,
      margin: EdgeInsets.only(left: 3, right: 3, bottom: 0, top: 0),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: _resultsList.length == null ? 0 : _resultsList.length,
        itemBuilder: (BuildContext ctx, int index) =>
            buildMessageCard(ctx, _resultsList[index], widget.friend),
      ),
    );
  }

  Widget _body() {
    return ListView(
      padding: EdgeInsets.all(9),
      children: [
        MeuTexto("Conversas com seu amigo: " + _friend.text),
        MeuTexto(" ", 12, Colors.black),
        ContainerOldMessages(),
        InputTextos(_msg, "", "Digite a mensagem:"),
        const SizedBox(height: 10),
        Botoes("Enviar", onPressed: () {
          _clicksend(context);
        }),
        const SizedBox(height: 6),
        Botoes("Receber", onPressed: _buscaRegistro),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    inicializarFirebase();
    _user.text = widget.user.toString();
    _friend.text = widget.friend.toString();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mensagens"),
      ),
      body: _body(),
    );
  }
}