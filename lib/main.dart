import 'package:escaner_qr_y_barras/app/ui/escaner_qr.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Escaner());
}

class Escaner extends StatelessWidget {
  const Escaner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: EscanerQR());
  }
}
