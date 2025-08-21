import 'package:flutter/material.dart';

Widget screenCirculeProgression(
  BuildContext context,
  String mensaje,
  Map<String, Object>? producto,
) {
  return AlertDialog(
    title: Text(mensaje),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (producto != null) ...[
          Text("${producto["nombre"]}"),
          Text("Precio: ${producto["precio"]}"),
        ] else ...[
          Text("Se esta redirigiendo a la página de este QR/Barra"),
          const SizedBox(height: 10),
          CircularProgressIndicator(color: Colors.redAccent),
        ],
      ],
    ),
    actions: [
      TextButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: const Text("Salir"),
      ),
    ],
  );
}
