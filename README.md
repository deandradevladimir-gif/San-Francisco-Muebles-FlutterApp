<div align="center">

<img src="assets/logo.png" alt="San Francisco Muebles" width="120" />

# San Francisco Muebles

**App móvil de catálogo y pedidos para una mueblería artesanal**

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)
![Android](https://img.shields.io/badge/Android-3DDC84?logo=android&logoColor=white)
![License](https://img.shields.io/badge/licencia-BSD--3-blue)

</div>

---

## Sobre el proyecto

App en **Flutter** para una mueblería que fabrica a pedido. Los clientes recorren el catálogo por categorías, arman su carrito y hacen el pedido; el administrador gestiona productos, categorías y pedidos, y sigue cada uno desde la confirmación hasta la entrega.

El backend es **Firebase** (Authentication, Cloud Firestore y Storage), por lo que no hay un servidor propio que mantener.

Proyecto desarrollado por **Veronica Galeano** y **Vladimir De Andrade**.

## Funcionalidades

**Clientes**
- Inicio de sesión con correo y contraseña o con **Google**.
- Catálogo por categorías, búsqueda de productos y galería de imágenes con zoom.
- Carrito con contador de artículos y confirmación del pedido con dirección de entrega.
- Historial de pedidos con su estado y **agenda de entrega** (fecha y hora).
- Consulta directa a la mueblería por **WhatsApp**.

**Administración**
- Alta, edición y baja de productos, con subida de imágenes a Firebase Storage.
- Gestión de categorías.
- Gestión de pedidos por estado: pendiente → confirmado → en fabricación → enviado → entregado (o cancelado), con días estimados de fabricación y fecha de entrega programada.
- Contacto con el cliente por llamada o WhatsApp desde el pedido.

**General**
- Roles de **cliente** y **administrador**, con pantallas distintas para cada uno.
- Tema claro y oscuro.

## Arquitectura

```mermaid
flowchart LR
    UI["Pantallas y widgets<br/>lib/screens · lib/widgets"] <--> P["Providers<br/>carrito · tema"]
    UI --> S["Servicios<br/>auth · firestore · storage"]
    P --> S
    S --> AUTH[(Firebase Auth)]
    S --> FS[(Cloud Firestore)]
    S --> ST[(Firebase Storage)]
```

- **Pantallas** (`lib/screens`): una por flujo, separadas para cliente y administrador.
- **Providers** (`lib/providers`): estado del carrito y del tema con `provider`.
- **Servicios** (`lib/services`): toda la comunicación con Firebase queda encapsulada aquí; las pantallas no llaman a Firebase directamente.
- **Modelos** (`lib/models`): `Product`, `Category`, `AppUser`, `Order` y `OrderItem`, con su conversión desde y hacia Firestore.

## Stack técnico

Flutter · Dart · Firebase Authentication (correo y Google) · Cloud Firestore · Firebase Storage · Provider · image_picker · photo_view · cached_network_image · url_launcher · Google Fonts

## Ejecución local

**Requisitos:** [Flutter](https://docs.flutter.dev/get-started/install) y un proyecto de Firebase propio.

```bash
git clone https://github.com/deandradevladimir-gif/San-Francisco-Muebles-FlutterApp.git
cd San-Francisco-Muebles-FlutterApp
flutter pub get
```

La configuración de Firebase no está en el repositorio. Para generarla con tu proyecto:

```bash
dart pub global activate flutterfire_cli
flutterfire configure      # crea lib/firebase_options.dart y google-services.json
```

En la consola de Firebase, activa **Authentication** (correo/contraseña y Google), **Firestore** y **Storage**. Después:

```bash
flutter run
```

Para que un usuario sea administrador, cambia su campo `role` a `admin` en la colección de usuarios de Firestore (por defecto todos son `client`).

## Estructura

```
lib/
├── main.dart
├── models/        # Modelos de Firestore
├── providers/     # Carrito y tema
├── screens/       # Pantallas de cliente y de administración
├── services/      # Auth, Firestore y Storage
├── theme/         # Tema claro y oscuro
└── widgets/       # Búsqueda de productos
```

## Autores

- **Veronica Galeano**
- **Vladimir De Andrade** · [GitHub](https://github.com/deandradevladimir-gif)

## Licencia

Distribuido bajo la licencia BSD 3-Clause. Ver [`LICENSE`](LICENSE).
