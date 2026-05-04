import 'package:flutter/material.dart';

Widget MeuTexto(String texto, [double tamanho = 16, Color cor = Colors.red]) {
  return Text(
    texto,
    style: TextStyle(fontSize: tamanho, color: cor),
  );
}
