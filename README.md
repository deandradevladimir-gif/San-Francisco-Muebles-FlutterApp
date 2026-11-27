<div align="center">

<img src="assets/logo.png" alt="San Francisco Muebles" width="120" />

# San Francisco Muebles

**App móvil de catálogo y pedidos para una mueblería artesanal**

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)
![Supabase](https://img.shields.io/badge/Supabase-3FCF8E?logo=supabase&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?logo=android&logoColor=white)
![License](https://img.shields.io/badge/licencia-BSD--3-blue)

</div>

---

## Sobre el proyecto

App en **Flutter** para una mueblería que fabrica a pedido. Los clientes recorren el catálogo por categorías, arman su carrito y hacen el pedido; el administrador gestiona productos, categorías y pedidos, y sigue cada uno desde la confirmación hasta la entrega.

El backend es **Firebase** (Authentication y Cloud Firestore) y las imágenes se guardan en **Supabase Storage**, por lo que no hay un servidor propio que mantener.

> Las imágenes estaban originalmente en Firebase Storage, que desde 2024 exige el plan de pago. Se migraron a Supabase Storage (gratuito) sin cambiar las pantallas: solo se reescribió el servicio de almacenamiento.

Proyecto desarrollado por **Veronica Galeano** y **Vladimir De Andrade**.

[![Descargar APK](https://img.shields.io/badge/descargar-APK_Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/deandradevladimir-gif/San-Francisco-Muebles-FlutterApp/releases/latest)

## Capturas

<table>
  <tr>
    <td align="center" width="33%"><img src="docs/screenshots/login.webp" alt="Inicio de sesión" width="240" /><br/><sub><b>Inicio de sesión</b> con Google</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/catalogo.webp" alt="Catálogo" width="240" /><br/><sub><b>Catálogo</b>: entrega inmediata y muebles por pedido</sub></td>
    <td align="center" width="33%"><img src="docs/screenshots/busqueda.webp" alt="Búsqueda" width="240" /><br/><sub><b>Búsqueda</b> de productos</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/admin-productos.webp" alt="Panel de administración" width="240" /><br/><sub><b>Administración</b> de productos (tema oscuro)</sub></td>
    <td align="center"><img src="docs/screenshots/editar-producto.webp" alt="Editar producto" width="240" /><br/><sub><b>Edición</b>: precio, adelanto, stock e imágenes</sub></td>
    <td align="center"><img src="docs/screenshots/pedidos.webp" alt="Gestión de pedidos" width="240" /><br/><sub><b>Pedidos</b> por estado, de pendiente a entregado</sub></td>
  </tr>
</table>

## Funcionalidades

**Clientes**
- Inicio de sesión con **Google**.
- Catálogo por categorías, búsqueda de productos y galería de imágenes con zoom.
- Carrito con contador de artículos y confirmación del pedido con dirección de entrega.
- Historial de pedidos con su estado y **agenda de entrega** (fecha y hora).
- Consulta directa a la mueblería por **WhatsApp**.

**Administración**
- Alta, edición y baja de productos, con subida de imágenes a Supabase Storage.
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
    S --> AUTH[(Firebase Auth<br/>Google)]
    S --> FS[(Cloud Firestore)]
    S --> ST[(Supabase Storage<br/>imágenes)]
```

- **Pantallas** (`lib/screens`): una por flujo, separadas para cliente y administrador.
- **Providers** (`lib/providers`): estado del carrito y del tema con `provider`.
- **Servicios** (`lib/services`): toda la comunicación con Firebase y Supabase queda encapsulada aquí; las pantallas no llaman a los servicios externos directamente. Gracias a eso, cambiar de proveedor de almacenamiento solo afectó a `storage_service.dart`.
- **Modelos** (`lib/models`): `Product`, `Category`, `AppUser`, `Order` y `OrderItem`, con su conversión desde y hacia Firestore.

## Stack técnico

Flutter · Dart · Firebase Authentication (Google) · Cloud Firestore · Supabase Storage · Provider · image_picker · photo_view · cached_network_image · url_launcher · Google Fonts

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

En la consola de Firebase, activa **Authentication** (proveedor Google) y **Firestore**, y registra la huella SHA-1 de tu clave de firma en la app Android.

Para las imágenes, crea en Supabase un bucket público `sfm-images` con permisos de lectura y subida para el rol `anon`, y pon la URL del proyecto y la clave publicable en `lib/config/supabase_config.dart` (o pásalas con `--dart-define`). Después:

```bash
flutter run
```

Para que un usuario sea administrador, cambia su campo `role` a `admin` en la colección de usuarios de Firestore (por defecto todos son `client`).

### APK firmado con GitHub Actions

Al publicar una etiqueta `vX.Y.Z`, el workflow [`android-release.yml`](.github/workflows/android-release.yml) compila el APK firmado y lo adjunta a la versión en Releases. La configuración de Firebase y la clave de firma se guardan como secretos del repositorio.

## Estructura

```
lib/
├── main.dart
├── models/        # Modelos de Firestore
├── config/        # Configuración de Supabase
├── providers/     # Carrito y tema
├── screens/       # Pantallas de cliente y de administración
├── services/      # Auth, Firestore y almacenamiento de imágenes
├── theme/         # Tema claro y oscuro
└── widgets/       # Búsqueda de productos
```

## Autores

- **Veronica Galeano**
- **Vladimir De Andrade** · [GitHub](https://github.com/deandradevladimir-gif)

## Licencia

Distribuido bajo la licencia BSD 3-Clause. Ver [`LICENSE`](LICENSE).
