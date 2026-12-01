# Guía para completar la ejecución y publicación en Windows

**Estudiante:** Elmer José Guzmán Alarcón  
**Carnet:** 29-2775-2022  
**Proyecto:** E5_A1 – Inventario con Flutter y SQLite

Esta guía completa la preparación local del proyecto. Los comandos deben ejecutarse en la computadora del estudiante porque Flutter, Android SDK, el emulador y las credenciales de GitHub pertenecen a ese entorno.

## 1. Preparar Android Studio

1. Instalar Android Studio y, desde **SDK Manager**, instalar Android SDK y las herramientas de plataforma.
2. Desde **Device Manager**, crear e iniciar un emulador Android.
3. Instalar Flutter SDK y agregar la carpeta `flutter/bin` al `PATH` de Windows.
4. Abrir PowerShell y ejecutar:

```powershell
flutter doctor
flutter devices
```

Resolver los elementos requeridos que reporte `flutter doctor` antes de seguir.

## 2. Generar plataformas, dependencias y verificaciones

Abrir PowerShell en la raíz de `laboratorio-inventario-sqlite` y ejecutar:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\preparar_y_verificar.ps1
```

El script genera `android/` e `ios/`, resuelve las dependencias y crea `pubspec.lock`, ejecuta `flutter analyze`, ejecuta `flutter test` y muestra los dispositivos detectados. Si alguno de los dos comandos de verificación falla, no continuar como si estuviera aprobado: corregir el problema y repetirlo.

## 3. Ejecutar la aplicación

Con un emulador iniciado:

```powershell
flutter run
```

Comprobar manualmente registro, consulta, edición, eliminación, validaciones y persistencia. La base de datos se crea en el almacenamiento privado de la aplicación Android.

## 4. Datos sugeridos para las pruebas

Usar los datos establecidos en la guía del laboratorio:

| Producto | Descripción | Precio | Cantidad |
|---|---|---:|---:|
| Cuaderno | Rayado | 3.50 | 25 |
| Lápiz | Grafito | 0.50 | 100 |
| Borrador | Blanco | 0.75 | 40 |
| Regla | 30 cm | 1.20 | 15 |

Para P05, actualizar Cuaderno a precio `4.00` y cantidad `20`. Para P06, eliminar Regla y confirmar. Para P07, intentar eliminar Lápiz y cancelar.

## 5. Capturas E1–E8

Guardar capturas originales de la pantalla del emulador y del entorno de desarrollo en `docs/evidencias/`, con los nombres descritos en `docs/evidencias/README.md`. Para E7, capturar el listado antes de cerrar la app y después de abrirla de nuevo, sin borrar sus datos. E1 debe mostrar la inicialización real de SQLite o el código de creación de la tabla junto con la app ejecutándose.

No crear imágenes de interfaz ficticias ni editar las capturas para cambiar los resultados. Las capturas deben corresponder al comportamiento observado.

## 6. Completar la matriz

Ejecutar los 16 casos de `docs/matriz_pruebas.md`. Para cada uno anotar el resultado observado, marcar `Aprobada` o `Fallida` según corresponda y relacionar el nombre de la captura cuando aplique. Mantener `Pendiente` para cualquier prueba no ejecutada.

## 7. Publicar en GitHub

1. Instalar Git y GitHub CLI (`gh`).
2. Crear o usar una cuenta de GitHub propia.
3. En PowerShell, iniciar sesión:

```powershell
gh auth login
```

4. Desde la raíz del proyecto, ejecutar:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\publicar_github.ps1
```

El script crea el repositorio público `laboratorio-inventario-sqlite` y publica el contenido si la autenticación está activa. Revisar el repositorio en el navegador y confirmar que aparecen `android/`, `lib/`, `test/`, `docs/`, `pubspec.yaml` y `pubspec.lock`, además de las evidencias reales.

## 8. Enlace de entrega

La entrega final solicitada por la actividad es el enlace directo al repositorio público. Copiar la URL que GitHub muestra después de la publicación y comprobar que abre sin iniciar sesión.
