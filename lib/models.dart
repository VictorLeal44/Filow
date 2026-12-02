import 'dart:ffi';
import 'dart:io';

import 'package:sqlite3/sqlite3.dart';

class Historial {
  Historial({
    required this.nombre,
    required this.ubicacionAnterior,
    required this.ubicacionNueva,
    required this.peso,
    required this.extension,
    required this.fechaMovimiento,
    required this.estadoId,
    this.id,
  });
  int? id;
  String? nombre;
  String? ubicacionAnterior;
  String? ubicacionNueva;
  String? peso;
  String? extension;
  String? fechaMovimiento;
  int estadoId;
  @override
  String toString() {
    return 'Historial(id: $id, nombre: $nombre, '
        'ubicacionAnterior: $ubicacionAnterior, ubicacionNueva: $ubicacionNueva, '
        'peso: $peso, extension: $extension, '
        'fechaMovimiento: $fechaMovimiento, estadoId: $estadoId)';
  }

  // List<dynamic> resultados() {
  //   return [
  //     id,
  //     nombre,
  //     ubicacionAnterior,
  //     ubicacionNueva,
  //     peso,
  //     extension,
  //     fechaMovimiento,
  //     estadoId,
  //   ];
  // }
}

class Archivo {
  Archivo({
    required this.nombre,
    required this.ubicacionAnterior,
    required this.ubicacionNueva,
    required this.peso,
    required this.extension,
  });
  String? nombre;
  String? ubicacionAnterior;
  String? ubicacionNueva;
  String? peso;
  String? extension;
}

class Configuracion {
  Configuracion({
    required this.colisiones,
    required this.procesoActivo,
    required this.antiguedadMinima,
  });
  int colisiones;
  int procesoActivo;
  int antiguedadMinima;
}

class ListaNegra {
  ListaNegra({required this.carpeta, this.id});
  int? id;
  String carpeta;
}

class Extensiones {
  Extensiones({required this.nombre, required this.tipo, this.id});
  int? id;
  String nombre;
  int tipo;
}

class Asociado {
  Asociado({this.id, required this.carpeta, required this.extensionId});
  int? id;
  String carpeta;
  int extensionId;
}

Map<String, int> lotes = {
  'Asociados': 0,
  'Extensiones': 0,
  'Historial': 0,
  'ListaNegra': 0,
};

class Models {
  static const String codigoDb = '''
  PRAGMA foreign_keys = off;
  BEGIN TRANSACTION;

  -- Tabla: asociado
  CREATE TABLE IF NOT EXISTS "asociado" (
    "id" INTEGER,
    "carpeta" TEXT,
    "extensionId" INTEGER,
    PRIMARY KEY("id" AUTOINCREMENT),
    FOREIGN KEY("extensionId") REFERENCES "extensiones"("id") ON UPDATE CASCADE ON DELETE CASCADE
  );

  -- Tabla: categorias
  CREATE TABLE IF NOT EXISTS "categorias" (
    "id" INTEGER,
    "nombre" TEXT UNIQUE,
    PRIMARY KEY("id" AUTOINCREMENT)
  );
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (1, 'Documento');
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (2, 'Imagen');
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (3, 'Audio');
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (4, 'Video');
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (5, 'Comprimidos');
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (6, 'Ejecutable');
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (7, 'datos');
  INSERT OR IGNORE INTO categorias (id, nombre) VALUES (8, 'codigo');

  -- Tabla: configuraciones
  CREATE TABLE IF NOT EXISTS "configuraciones" (
  s    "colisiones" INTEGER NOT NULL,
    "procesoActivo" INTEGER NOT NULL,
    "antiguedadMinima" INTEGER NOT NULL
  );
  INSERT OR IGNORE INTO configuraciones (id, colisiones, ProcesoActivo, antiguedadMinima)
  VALUES (1, 0, 0, 0);

  -- Tabla: extensiones
  CREATE TABLE IF NOT EXISTS "extensiones" (
    "id" INTEGER,
    "nombre" TEXT UNIQUE,
    "tipo" INTEGER REFERENCES categorias ("id") ON DELETE SET NULL ON UPDATE SET NULL,
    PRIMARY KEY("id" AUTOINCREMENT)
  );
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (1, 'pdf', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (2, 'doc', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (3, 'docx', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (4, 'odt', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (5, 'rtf', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (6, 'txt', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (7, 'md', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (8, 'xls', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (9, 'xlsx', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (10, 'ods', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (11, 'csv', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (12, 'ppt', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (13, 'pptx', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (14, 'odp', 1);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (15, 'jpg', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (16, 'jpeg', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (17, 'png', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (18, 'webp', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (19, 'gif', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (20, 'bmp', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (21, 'tiff', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (22, 'heic', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (23, 'svg', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (24, 'eps', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (25, 'ai', 2);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (26, 'mp3', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (27, 'aac', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (29, 'ogg', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (30, 'opus', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (31, 'm4a', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (32, 'wma', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (33, 'flac', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (34, 'wav', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (35, 'alac', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (36, 'aiff', 3);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (37, 'mp4', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (38, 'mkv', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (39, 'avi', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (40, 'mov', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (41, 'webm', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (42, 'wmv', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (43, 'flv', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (44, 'm4v', 4);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (45, 'deb', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (46, 'rpm', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (47, 'appimage', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (48, 'run', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (49, 'sh', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (50, 'flatpakref', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (51, 'exe', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (52, 'msi', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (53, 'bat', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (54, 'dmg', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (55, 'pkg', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (56, 'apk', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (57, 'xapk', 6);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (58, 'py', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (59, 'dart', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (60, 'js', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (61, 'ts', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (62, 'rs', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (63, 'go', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (64, 'java', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (65, 'c', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (66, 'cpp', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (67, 'html', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (68, 'css', 8);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (69, 'json', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (70, 'yaml', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (71, 'yml', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (72, 'xml', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (73, 'toml', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (74, 'sql', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (75, 'db', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (76, 'sqlite', 7);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (77, 'zip', 5);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (78, 'rar', 5);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (79, '7z', 5);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (80, 'tar', 5);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (81, 'gz', 5);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (82, 'bz2', 5);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (83, 'xz', 5);
  INSERT OR IGNORE INTO extensiones (id, nombre, tipo) VALUES (84, 'zst', 5);

  -- Tabla: historial
    CREATE TABLE IF NOT EXISTS "historial" (
      "id" INTEGER,
      "nombre" TEXT NOT NULL,
      "ubicacionAnterior" TEXT NOT NULL,
      "ubicacionNueva" TEXT NOT NULL,
      "peso" TEXT NOT NULL,
      "extension" TEXT NOT NULL,
      "fechaMovimiento" TEXT NOT NULL,
      "estadoId" INTEGER NOT NULL,
      PRIMARY KEY("id" AUTOINCREMENT)
    );

  -- Tabla: listaNegra
  CREATE TABLE IF NOT EXISTS "listaNegra" (
    "id" INTEGER,
    "carpetas" INTEGER,
    PRIMARY KEY("id" AUTOINCREMENT)
  );

  COMMIT TRANSACTION;
  PRAGMA foreign_keys = on;
  ''';

  final String dbPath;
  late final Database db;

  Models({required this.dbPath}) {
    _ensureParentDirectory();
    db = sqlite3.open(dbPath);
  }

  /// Crea el directorio padre si no existe antes de abrir o inicializar la BD.
  void _ensureParentDirectory() {
    final parentDir = File(dbPath).parent;
    if (!parentDir.existsSync()) {
      parentDir.createSync(recursive: true);
    }
  }

  /// Inicializa el esquema y los datos base si la BD es nueva o está incompleta.
  void initSchema() {
    _ensureParentDirectory();
    db.execute(codigoDb);
  }

  /// Cierra la conexión a la base de datos de forma segura.
  void dispose() {
    db.dispose();
  }

  void actualizarConfiguracion(Configuracion) {
    final stmt = db.prepare('''
      UPDATE configuraciones
            SET colisiones = ?, procesoActivo = ?, antiguedadMinima = ?
    ''');
    try {
      stmt.execute([
        Configuracion.colisiones,
        Configuracion.procesoActivo,
        Configuracion.antiguedadMinima,
      ]);
    } finally {
      stmt.dispose();
    }
  }

  List<Configuracion> obtenerConfiguraciones() {
    final rows = db.select('''
      Select colisiones, procesoActivo, antiguedadMinima From configuraciones
    ''');
    return rows
        .map(
          (row) => Configuracion(
            colisiones: row['colisiones'],
            procesoActivo: row['procesoActivo'],
            antiguedadMinima: row['antiguedadMinima'],
          ),
        )
        .toList();
  }

  List<Asociado> obtenerAsociados() {
    int limitId = lotes['Asociados'] as int;
    print('limite actual del lote: $limitId');
    final rows = db.select(
      '''
      SELECT * FROM asociado WHERE id > ?
      ORDER BY id ASC
      LIMIT 100;
    ''',
      [limitId],
    );
    if (rows.isNotEmpty) {
      final maxIdEnLote = rows.last['id'] as int;
      print('ID más alto en este lote: $maxIdEnLote');
      lotes['Asociados'] = maxIdEnLote;
    }
    return rows
        .map(
          (row) => Asociado(
            id: row['id'] as int,
            carpeta: row['carpeta'] as String,
            extensionId: row['extensionId'] as int,
          ),
        )
        .toList();
  }

  int crearAsociado(Asociado) {
    final stmt = db.prepare('''
      INSERT INTO asociado (carpeta, extensionId) VALUES (?, ?)
    ''');
    try {
      stmt.execute([Asociado.carpeta, Asociado.extensionId]);
      return db.lastInsertRowId;
    } finally {
      stmt.dispose();
    }
  }

  void actualizarAsociado(item) {
    final stmt = db.prepare('''
      UPDATE asociado SET carpeta = ?, extensionId = ? WHERE id = ?
    ''');
    try {
      stmt.execute([item.col1, item.col2, item.id]);
    } finally {
      stmt.dispose();
    }
  }

  void eliminarAsociado(int id) {
    final stmt = db.prepare('''
      DELETE FROM asociado
      WHERE id = ?
    ''');
    try {
      stmt.execute([id]);
    } finally {
      stmt.dispose();
    }
  }

  int crearExtensiones(Extensiones) {
    final stmt = db.prepare('''
      INSERT INTO extensiones (nombre, tipo)
      VALUES (?, ?)
    ''');
    try {
      stmt.execute([Extensiones.nombre, Extensiones.tipo]);
      return db.lastInsertRowId;
    } finally {
      stmt.dispose();
    }
  }

  void actualizarExtensiones(Extensiones) {
    final stmt = db.prepare('''
      UPDATE extensiones
      SET nombre = ?, tipo = ?
      WHERE id = ?
    ''');
    try {
      stmt.execute([Extensiones.nombre, Extensiones.tipo, Extensiones.id]);
    } finally {
      stmt.dispose();
    }
  }

  List<Extensiones> obtenerExtensiones() {
    int limitId = lotes['Extensiones'] as int;
    print('limite actual del lote: $limitId');
    final rows = db.select(
      '''
      SELECT *
      FROM extensiones
      WHERE id > ?
      ORDER BY id ASC
      LIMIT 100;
    ''',
      [limitId],
    );
    if (rows.isNotEmpty) {
      final maxIdEnLote = rows.last['id'] as int;
      print('ID más alto en este lote: $maxIdEnLote');
      lotes['Extensiones'] = maxIdEnLote;
    }
    return rows
        .map(
          (row) => Extensiones(
            nombre: row['nombre'] as String,
            tipo: row['tipo'] as int,
          ),
        )
        .toList();
  }

  void eliminarExtensiones(int id) {
    final stmt = db.prepare('''
      DELETE FROM extensiones
      WHERE id = ?
    ''');
    try {
      stmt.execute([id]);
    } finally {
      stmt.dispose();
    }
  }

  int crearHistorial(Historial item) {
    // db = sqlite3.open(dbPath);
    final stmt = db.prepare('''
      INSERT INTO historial (
      nombre,
      ubicacionAnterior,
      ubicacionNueva,
      peso,
      extension,
      fechaMovimiento,
      estadoId)
      VALUES (?, ?, ?, ?, ?, ?, ?)
    ''');
    try {
      stmt.execute([
        item.nombre,
        item.ubicacionAnterior,
        item.ubicacionNueva,
        item.peso,
        item.extension,
        item.fechaMovimiento,
        item.estadoId,
      ]);
      return db.lastInsertRowId;
    } finally {
      stmt.dispose();
    }
  }

  List<Historial> obtenerHistorial() {
    int limitId = lotes['Historial'] as int;
    print('limite actual del lote: $limitId');
    final rows = db.select(
      '''
      SELECT *
      FROM historial
      WHERE id > ?
      ORDER BY id ASC
      LIMIT 100;
    ''',
      [limitId],
    );
    if (rows.isNotEmpty) {
      final maxIdEnLote = rows.last['id'] as int;
      print('ID más alto en este lote: $maxIdEnLote');
      lotes['Historial'] = maxIdEnLote;
    }
    return rows
        .map(
          (row) => Historial(
            id: row['id'] as int,
            nombre: row['nombre'] as String,
            ubicacionAnterior: row['ubicacionAnterior'] as String,
            ubicacionNueva: row['ubicacionNueva'] as String,
            peso: row['peso'] as String,
            extension: row['extension'] as String,
            fechaMovimiento: row['fechaMovimiento'] as String,
            estadoId: row['estadoId'] as int,
          ),
        )
        .toList();
  }

  void actualizarHistorial(Historial item) {
    final stmt = db.prepare('''
      UPDATE historial
      SET nombre = ?, ubicacionAnterior = ? , ubicacionNueva = ? , peso = ? , extension = ? , fechaMovimiento = ? , estadoId = ?
      WHERE id = ?
    ''');
    try {
      stmt.execute([
        item.nombre,
        item.ubicacionAnterior,
        item.ubicacionNueva,
        item.peso,
        item.extension,
        item.fechaMovimiento,
        item.estadoId,
        item.id,
      ]);
    } finally {
      stmt.dispose();
    }
  }

  void eliminarHistorial(int id) {
    final stmt = db.prepare('''
      DELETE FROM historial
      WHERE id = ?
    ''');
    try {
      stmt.execute([id]);
    } finally {
      stmt.dispose();
    }
  }

  int crearItem(ListaNegra item) {
    final stmt = db.prepare('''
      INSERT INTO listaNegra (carpeta)
      VALUES (?)
    ''');
    try {
      stmt.execute([item.carpeta]);
      return db.lastInsertRowId;
    } finally {
      stmt.dispose();
    }
  }

  List<ListaNegra> obtenerListaNegra() {
    var limitId = lotes['ListaNegra'];
    final rows = db.select(
      '''
      SELECT *
      FROM listaNegra
      WHERE id > ?
      ORDER BY id ASC
      LIMIT 100;
    ''',
      [limitId],
    );
    if (rows.isNotEmpty) {
      final maxIdEnLote = rows.last['id'] as int;
      print('ID más alto en este lote: $maxIdEnLote');
      lotes['ListaNegra'] = maxIdEnLote;
    }
    return rows
        .map((row) => ListaNegra(carpeta: row['carpeta'] as String))
        .toList();
  }

  void actualizarListaNegra(ListaNegra item) {
    final stmt = db.prepare('''
      UPDATE listaNegra
      SET carpeta = ?
      WHERE id = ?
    ''');
    try {
      stmt.execute([item.carpeta, item.id]);
    } finally {
      stmt.dispose();
    }
  }

  void eliminarListaNegra(int id) {
    final stmt = db.prepare('''
      DELETE FROM listaNegra
      WHERE id = ?
    ''');
    try {
      stmt.execute([id]);
    } finally {
      stmt.dispose();
    }
  }
}
