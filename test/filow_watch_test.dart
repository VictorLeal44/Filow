import 'package:filow_watch/filow_watch.dart';
import 'package:filow_watch/models.dart';
import 'package:test/test.dart';

void main() {
  test('toHumanSize formats bytes', () {
    expect(0.toHumanSize(), '0 B');
    expect(1023.toHumanSize(), '1023 B');
    expect(1024.toHumanSize(), '1.00 KB');
    expect(1048576.toHumanSize(), '1.00 MB');
  });

  test('limpiarResultados filtra la lista negra sin duplicar', () async {
    final resultado = await limpiarResultados(
      listaActual: ['/a', '/b', '/c', '/d'],
      listaNegra: [ListaNegra(carpeta: '/b'), ListaNegra(carpeta: '/d')],
    );
    expect(resultado, ['/a', '/c']);
  });
}
