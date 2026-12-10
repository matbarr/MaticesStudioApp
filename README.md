# MaticesApp

App móvil para Matices Studio, un salón de uñas en Santo Domingo de Heredia. Permite manejar las citas, las clientas, los servicios, el inventario y los cobros del salón desde un solo lugar.

Proyecto del curso SC-703 Programación para Dispositivos Móviles, Universidad Fidélitas (Grupo 6).

## Qué hace

- Agenda de citas: agendar, cancelar, reprogramar y ver el estado de cada cita.
- Horarios del salón y del personal, con cierres y bloqueos de agenda.
- Registro de clientas sin duplicar números de teléfono.
- Catálogo de servicios con precio y duración.
- Inventario de productos con historial de movimientos y aviso de productos por agotarse.
- Cuentas por cita con IVA y pagos en efectivo o SINPE Móvil.
- Manejo del personal y sus roles.
- Reserva de citas para clientas sin crear una cuenta.

El personal inicia sesión con su número de teléfono y solo ve las opciones de su rol.

## Hecho con

- FlutterFlow / Flutter
- Firebase Authentication
- Cloud Firestore

## Integrantes

- Matias Barrantes Benavides
- Fernando Carrillo Castro
- Max P. De La Fuente Medina
- Eduard Maleaño Barahona

## Cómo correrlo

El proyecto se trabaja en FlutterFlow y se sincroniza con este repo por la rama `flutterflow`. Para correrlo local:

```bash
flutter pub get
flutter run
```
