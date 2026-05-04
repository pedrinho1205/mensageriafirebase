import 'package:flutter/material.dart';

Widget InputTextos(
    TextEditingController controller,
    String valorInicial,
    String labelText) {
  controller.text = valorInicial;
  return TextField(
    controller: controller,
    decoration: InputDecoration(
      labelText: labelText,
    ),
  );
}
