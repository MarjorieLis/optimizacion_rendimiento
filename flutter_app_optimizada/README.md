# Optimización del Rendimiento en una Aplicación Flutter
Este repositorio contiene una aplicación Flutter desarrollada como parte de una actividad académica sobre optimización de rendimiento. Se analizó, mejoró y documentó el rendimiento de una app con una lista de productos, aplicando técnicas avanzadas de desarrollo.

# Objetivo: 
Mejorar el rendimiento en aspectos clave como FPS, uso de memoria, tiempo de carga y renderizado, utilizando herramientas como Flutter DevTools.

# Características del proyecto
- App tipo galería de productos con 100 elementos.
- Listado con imágenes, nombre, descripción y botón de favoritos.
- Evaluación de rendimiento antes y después de las optimizaciones.
- Uso de herramientas: Flutter DevTools, Riverpod, WebP.

# Optimizaciones aplicadas
- Lazy Loading: Uso de ListView.builder para cargar widgets bajo demanda.
- Riverpod: Manejo de estado eficiente para evitar reconstrucciones innecesarias.
- Imágenes en WebP: Conversión de PNG a WebP con compresión sin pérdida.
- cacheWidth: Reducción del tamaño en memoria de imágenes con
cacheWidth: 200

# Requisitos
- Flutter SDK (versión 3.0 o superior)
- Dart 3.0+
- Dispositivo físico o emulador Android/iOS

# Cómo ejecutar el proyecto
1. Clona el repositorio:
git clone https://github.com/MarjorieLis/optimizacion_rendimiento.git

2. Entra al directorio:
cd flutter_app_normal o flutter_app_optimizado

3. Instala las dependencias:
flutter pub get

4. Ejecuta la app en modo profile (recomendado para análisis):
flutter run --profile

5. Abre Flutter DevTools desde el enlace mostrado en consola para analizar:
- FPS
- Memoria
- Rebuilds
- Timeline de renderizado