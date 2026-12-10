# Consumo de API REST (Flutter)

1. En esta carpeta ejecuta `flutter create --project-name api_rest_nube .` para generar las carpetas de la plataforma.
2. Borra `test/widget_test.dart` (es la prueba del contador de ejemplo).
3. En `android/app/src/main/AndroidManifest.xml`, antes de `<application>`, agrega:
   `<uses-permission android:name="android.permission.INTERNET"/>`
4. Ejecuta `flutter pub get` y `flutter run`.
