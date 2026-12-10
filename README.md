# MaticesApp

Aplicación móvil para la gestión de **Matices Studio**, un salón de uñas (manicure y pedicure) ubicado en Santo Domingo de Heredia, Costa Rica.

Proyecto del curso **SC-703 Programación para Dispositivos Móviles** — Universidad Fidélitas, Grupo 6.

## Descripción

MaticesApp reúne en una sola aplicación la operación diaria del salón: citas, clientas, servicios, inventario de productos y cobros. El personal ingresa con su número de teléfono y accede a las funciones según su rol, mientras que las clientas pueden reservar y consultar sus citas sin crear una cuenta.

## Funcionalidades

- **Agenda y citas:** agendar, cancelar y reprogramar citas; consultar el detalle y el estado de cada cita.
- **Horarios y bloqueos:** horario del salón y de cada integrante del personal; cierres y bloqueos de agenda.
- **Clientas:** registro, búsqueda, edición y control de duplicados por número de teléfono.
- **Servicios:** catálogo con precio base y duración.
- **Inventario:** registro de productos, historial de movimientos y aviso cuando un producto baja del mínimo configurado.
- **Cuentas y pagos:** cuenta por cita con subtotal e IVA; pagos en efectivo o SINPE Móvil; historial financiero.
- **Personal y roles:** registro de usuarios del personal y asignación de roles.
- **Reserva sin cuenta:** las clientas reservan, consultan, cancelan o reprograman desde su teléfono.

## Tecnologías

- [FlutterFlow](https://flutterflow.io/) y [Flutter](https://flutter.dev/) / Dart
- [Firebase Authentication](https://firebase.google.com/docs/auth) (inicio de sesión por teléfono)
- [Cloud Firestore](https://firebase.google.com/docs/firestore) (18 colecciones y subcolecciones)

## Equipo

| Integrante | Responsabilidades |
|---|---|
| Matias Barrantes Benavides | Repositorio y pull requests; acceso, cuentas y roles |
| Fernando Carrillo Castro | Citas, agenda, horarios, cierres y bloqueos |
| Max P. De La Fuente Medina | Clientas, servicios e inventario |
| Eduard Maleaño Barahona | Cuentas, pagos, IVA, reportes y mensajes por WhatsApp |

## Ejecución

El proyecto se desarrolla en FlutterFlow y se sincroniza con este repositorio mediante la rama `flutterflow`. Para ejecutarlo localmente se requiere Flutter (canal *stable*):

```bash
flutter pub get
flutter run
```
