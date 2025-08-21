import 'package:flutter/material.dart';

Widget screenCirculeProgression(BuildContext context, String mensaje) {
  return AlertDialog(
    title: Text(mensaje),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Se esta redirigiendo a la página de este QR/Barra"),
        const SizedBox(height: 10),
        CircularProgressIndicator(color: Colors.redAccent),
      ],
    ),
  );
}
