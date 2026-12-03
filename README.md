# Sestial – Abismo Infinito

Prototipo inicial de RPG de acción 3D para Android, diseñado para Godot 4.4.1 y el renderizador Compatibility.

## Requisitos
- Godot 4.4.1.
- Para exportar Android localmente: Android SDK, JDK 17 y plantillas de exportación de Godot.
- La compilación en GitHub Actions instala las herramientas automáticamente.

## Abrir en Godot
1. Descomprime el proyecto.
2. En Godot, selecciona Importar y elige `project.godot`.
3. Ejecuta `scenes/main.tscn`.

## Compilar en la nube
1. Crea un repositorio GitHub vacío.
2. Sube el contenido de esta carpeta a la raíz del repositorio.
3. Abre Actions y ejecuta `Build Android APK`, o haz push a `main`.
4. Descarga el artefacto `Sestial-Abismo-Infinito-Android`.

## Estado de esta versión
- Escena 3D de prueba.
- Control básico de personaje con teclado.
- Cámara libre con arrastre táctil en el lado derecho y ratón en PC.
- Enemigo de prueba como script reutilizable.
- Creación y conexión ENet inicial.
- Flujo de compilación Android en GitHub Actions.

## Pendiente
- Sincronización real de personajes y monstruos en red.
- Joystick táctil y botones táctiles completos (pendientes).
- Modelo 3D final de Sestial, animaciones y combate visual.
- Sistema de mapas por regiones y pantallas de carga.
- Guardado, inventario, biomas, jefes y progresión.
- Pruebas de rendimiento en BLU G73L.

El host ENet admite hasta tres clientes (cuatro jugadores contando al anfitrión). La conexión inicial no implica todavía una sesión multijugador sincronizada completa.
