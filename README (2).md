# E5_A1 – Laboratorio App con base de datos local

**Estudiante:** Elmer José Guzmán Alarcón  
**Carnet:** 29-2775-2022  
**Asignatura:** Técnicas de Calidad de Software  
**Tecnologías:** Flutter, Dart y SQLite  
**Proyecto:** Inventario

## 1. Objetivo

Desarrollar una aplicación móvil de inventario con almacenamiento local SQLite que permita registrar, consultar, actualizar y eliminar productos, aplicando validaciones, manejo de errores, separación de responsabilidades y pruebas funcionales.

## 2. Descripción

La aplicación permite administrar productos con los campos identificador, nombre, descripción, precio y cantidad. Los datos se guardan localmente en `inventario.db`, por lo que permanecen disponibles al cerrar y volver a abrir la aplicación.

## 3. Tecnologías

- Flutter 3.44.8 (versión de referencia de la guía).
- Dart 3.12.2 (versión de referencia de la guía).
- SQLite mediante `sqflite`.
- `path` para construir la ruta de la base de datos.
- Android o iOS.
- Git y GitHub.

## 4. Requisitos previos

1. Flutter SDK instalado y agregado al PATH.
2. Android Studio con Android SDK y un emulador configurado, o un dispositivo Android con depuración USB.
3. Git instalado.
4. Visual Studio Code o Android Studio.

Consulta la versión instalada con:

```bash
flutter --version
flutter doctor
```

## 5. Instalación y ejecución

Clona el repositorio:

```bash
git clone https://github.com/USUARIO/laboratorio-inventario-sqlite.git
cd laboratorio-inventario-sqlite
```

Instala dependencias:

```bash
flutter pub get
```

Si el repositorio todavía no contiene las carpetas de plataforma, genera los proyectos nativos Android e iOS sin sobrescribir `lib/`:

```bash
flutter create --org edu.curso --project-name inventario_sqlite --platforms android,ios .
```

Comprueba dispositivos disponibles y analiza el proyecto:

```bash
flutter devices
flutter analyze
flutter test
```

Ejecuta en un emulador o dispositivo:

```bash
flutter run
```

No ejecutes con Windows o Web para esta práctica de `sqflite` sin configuración adicional.

## 6. Estructura del proyecto

```text
laboratorio-inventario-sqlite/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── producto.dart
│   ├── database/
│   │   └── database_helper.dart
│   ├── screens/
│   │   ├── lista_productos_screen.dart
│   │   └── formulario_producto_screen.dart
│   └── widgets/
│       └── producto_card.dart
├── test/
│   └── producto_test.dart
├── docs/
│   ├── matriz_pruebas.md
│   ├── control_entrega.md
│   ├── datos_estudiante.md
│   └── evidencias/
├── analysis_options.yaml
├── .gitignore
├── pubspec.yaml
└── README.md
```

## 7. Base de datos

Nombre: `inventario.db`  
Tabla: `productos`

| Campo | Tipo | Restricción |
|---|---|---|
| id | INTEGER | PRIMARY KEY AUTOINCREMENT |
| nombre | TEXT | NOT NULL |
| descripcion | TEXT | Opcional |
| precio | REAL | NOT NULL CHECK (precio >= 0) |
| cantidad | INTEGER | NOT NULL CHECK (cantidad >= 0) |

La creación se realiza automáticamente en `onCreate` cuando SQLite crea la base de datos por primera vez.

## 8. Operaciones CRUD

- **Create:** `insertarProducto(Producto producto)`.
- **Read:** `obtenerProductos()`, ordenado alfabéticamente.
- **Update:** `actualizarProducto(Producto producto)`, usando `id`, `where` y `whereArgs`.
- **Delete:** `eliminarProducto(int id)`, usando `where` y `whereArgs`.

Las operaciones de base de datos gestionan excepciones con `try/catch`. La interfaz no contiene sentencias SQL.

## 9. Validaciones

- Nombre obligatorio.
- Precio numérico y mayor o igual a cero.
- Cantidad entera y mayor o igual a cero.
- Descripción opcional; cuando está vacía se muestra “Sin descripción”.

## 10. Pruebas funcionales

La matriz de las 16 pruebas solicitadas se encuentra en [`docs/matriz_pruebas.md`](docs/matriz_pruebas.md). Los resultados deben completarse después de ejecutar las pruebas en un dispositivo o emulador.

## 11. Evidencias

Las evidencias E1–E8 deben agregarse en [`docs/evidencias/`](docs/evidencias/README.md) como capturas originales de la ejecución real.

## 12. Conclusiones

El desarrollo de este laboratorio permite aplicar los conceptos de almacenamiento local mediante SQLite y la integración de una base de datos con una aplicación Flutter. La separación entre modelo, acceso a datos, pantallas y componentes facilita el mantenimiento del código. Las operaciones CRUD, las validaciones y el manejo de excepciones ayudan a construir una aplicación más confiable. Esta conclusión debe revisarse y complementarse con los resultados reales obtenidos durante la ejecución y las pruebas.

## 13. Preparación en Windows y publicación

Consulta [`docs/GUIA_FINAL_WINDOWS.md`](docs/GUIA_FINAL_WINDOWS.md) para generar las plataformas nativas, resolver dependencias, ejecutar las verificaciones, obtener evidencias reales y publicar el repositorio mediante GitHub CLI.

## 14. Autoría y responsabilidad

El estudiante debe revisar, ejecutar y comprender el código. La matriz y las evidencias deben reflejar los resultados realmente observados durante las pruebas.
