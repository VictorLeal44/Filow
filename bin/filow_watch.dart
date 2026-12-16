// import 'package:filow_watch/filow_watch.dart' as filow_watch;
import 'package:filow_watch/filow_watch.dart';
import 'package:filow_watch/models.dart';

import 'dart:io';

void main(List<String> arguments) {
  final currentDir = Directory.current.path;
  final homeDir = Platform.environment['USER'];
  final dbfile = File('/home/$homeDir/.share/filow/filow.db');
  bool permiso = false;
  print('ubicacion actual: $currentDir');
  print('carpeta hogar: $homeDir');
  print('ubicacion de la db: $dbfile');

  final myModel = Models(dbPath: dbfile.path);

  try {
    myModel.initSchema();
    permiso = true; // necesito confirmar que la db se genero correctamente
  } catch (e) {
    myModel.dispose();
    permiso = false;
    print('Este es el error $e');
  }
  if (permiso == true) {
    List<Configuracion> myConfiguracion = myModel.obtenerConfiguraciones();
    int colision = myConfiguracion[0].colisiones;
    int procesoActivo = myConfiguracion[0].procesoActivo;
    int antiguedadMinima = myConfiguracion[0].antiguedadMinima;

    List<ListaNegra> myListaNegra = myModel.obtenerListaNegra();
    List<Movimientos> myHistorial = myModel.obtenerMovimientos();

    listarTodo(ruta: homeDir.toString());
  }
  // filow_watch.ensureDbFile('$homeDir');
}
