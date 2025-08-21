import 'package:escaner_qr_y_barras/app/fuction/data_base.dart';
import 'package:escaner_qr_y_barras/app/fuction/logger.dart';
import 'package:escaner_qr_y_barras/app/ui/screen_circul_progression.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

class EscanerQR extends StatefulWidget {
  const EscanerQR({super.key});

  @override
  State<EscanerQR> createState() => EscanerQRState();
}

class EscanerQRState extends State<EscanerQR> {
  final MobileScannerController controlador = MobileScannerController();
  String qrText = "";
  bool procesandoQr = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            MobileScanner(
              controller: controlador,
              onDetect: (barcodeCapture) async {
                final barcode = barcodeCapture.barcodes.first;
                final String code = barcode.rawValue ?? '';
                final tipo = barcode.format;
                String codigoBarras = code;
                Map<String, Object>? producto;

                if (code.isNotEmpty && qrText != code && !procesandoQr) {
                  setState(() {
                    qrText = code;
                    procesandoQr = true;
                  });

                  try {
                    String mensaje = (tipo == BarcodeFormat.qrCode)
                        ? "QR detectado"
                        : "Codigo de Barras Detectado";

                    if (productos.containsKey(codigoBarras)) {
                      producto = productos[codigoBarras];
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => screenCirculeProgression(
                          context,
                          mensaje,
                          producto,
                        ),
                      );
                      logger.i("Nombre: ${producto!["nombre"]}");
                    } else {
                      logger.e("Error");
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("No se a encontrado el producto"),
                          content: Text(
                            "El codigo: $codigoBarras no coincide con ningun producto en la base de datos",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text("Salir"),
                            ),
                          ],
                        ),
                      );
                    }

                    if (code.isNotEmpty) {
                      Clipboard.setData(ClipboardData(text: code));

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Codigo copiado al portapapeles"),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }

                    if (Uri.tryParse(code)?.isAbsolute ?? false) {
                      await launchUrl(
                        Uri.parse(code),
                        mode: LaunchMode.externalApplication,
                      ).whenComplete(() {
                        Navigator.of(context).pop();
                      });
                    }
                  } catch (error) {
                    logger.e("Error de tipo: $error");
                  } finally {
                    Future.delayed(Duration(milliseconds: 500), () {
                      setState(() {
                        procesandoQr = false;
                      });
                    });
                  }
                }
              },
            ),

            Center(
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 3),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                onPressed: () => controlador.switchCamera(),
                icon: Icon(Icons.cameraswitch, color: Colors.white, size: 30),
              ),
            ),
            Positioned(
              top: 40,
              right: 80,
              child: IconButton(
                onPressed: () => controlador.toggleTorch(),
                icon: Icon(Icons.flash_on, color: Colors.white, size: 30),
              ),
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(10),
                  color: Colors.black54,
                  child: Text(
                    "Resultado: $qrText",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
