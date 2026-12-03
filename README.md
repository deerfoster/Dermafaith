
# Dermafaith

Dermafaith es una app móvil/web que te permite organizar tu rutina diaria de skincare, recibir recordatorios y guardar tus productos favoritos.


## Tecnologías

### Lenguajes y Frameworks
* **Flutter:** v3.47.7 (Framework)
* **Dart:** v3.13.4 (programming language)

### Entorno de Desarrollo
* **IDE:** Visual Studio Code v1.143.1 (con extensiones oficiales de flutter & dart)



## Instalación

Escribir en el IDE terminal:

```bash
git clone https://github.com/deerfoster/Dermafaith.git
```
Buscar el proyecto en la terminal

```bash
cd dermafaith_app
```
Installing dependencies:

```bash
flutter pub get
```

Ejecutar la app:

```bash
flutter run
```
## Usos

Para poder usar la app en un dispositivo android de manera cómoda se construye la apk mediante el siguiente comando en la terminal del IDE:

```bash
flutter build apk --release
```

Se puede buscar en la ruta de cualquier explorador de archivos como:

`build/app/outputs/flutter-apk/app-release.apk`

Igualmente se puede descargar la apk por medio de este repositorio en la sección de 'Releases' o 'Lanzamientos'.
## APIs utilizadas & lógica

Esta aplicación no tiene backend propio ni realiza peticiones HTTP directas.
Las únicas APIs externas que utiliza son de **Google Firebase** (proyecto `dermafaith`):

- **Firebase Core** (`firebase_core`) — inicialización de la aplicación (`Firebase.initializeApp`).
- **Firebase Realtime Database** (`firebase_database`) — lectura y escritura del nodo `routines`:
  - Lectura: `FirebaseDatabase.instance.ref('routines').get()`
  - Escritura: `FirebaseDatabase.instance.ref('routines/<YYYY-MM-DD>').push().set(...)`

## Autores

- [@Cvillalbaeng] [Christian Villalba] (https://github.com/cvillalbaeng) Depelover/tester
- [@DeerFoster] [Xariadna Perez] (https://www.github.com/DeerFoster) Developer/tester



## License

Cualquier persona puede probar y usar la app como desee. Fue desarrollada y diseñada para propósitos académicos.
