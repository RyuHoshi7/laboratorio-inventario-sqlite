# Publicación en GitHub

1. Crea en GitHub un repositorio público llamado `laboratorio-inventario-sqlite`.
2. No agregues un README remoto si ya usarás el README local.
3. Desde la carpeta del proyecto ejecuta:

```bash
git init
git add .
git commit -m "Inicialización de estructura Flutter y documentación"
git branch -M main
git remote add origin https://github.com/USUARIO/laboratorio-inventario-sqlite.git
git push -u origin main
```

4. Sustituye `USUARIO` por tu usuario real de GitHub.
5. Continúa trabajando con commits descriptivos, por ejemplo:

```bash
git add lib/models/producto.dart
git commit -m "Implementación del modelo Producto"

git add lib/database/database_helper.dart
git commit -m "Configuración de SQLite y operaciones CRUD"

git add lib/screens lib/widgets lib/main.dart
git commit -m "Desarrollo de interfaz de inventario"

git add test docs README.md
git commit -m "Pruebas y documentación del laboratorio"
```

No inventes commits ni fechas: cada commit debe corresponder a cambios que hayas realizado.
