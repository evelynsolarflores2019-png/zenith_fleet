Guía Completa de Implementación: Zenith Transporte (Gestión de Flota)
===================================================================

> Este documento sirve como guía de inicio y documentación formal del proyecto
> móvil desarrollado en Flutter, cumpliendo con todos los requisitos funcionales
> y técnicos solicitados.

I. Resumen del Proyecto y Configuración Inicial
----------------------------------------------

El objetivo es crear una aplicación móvil robusta y segura para la gestión de
flota vehicular de **Zenith Transporte**, utilizando Flutter para el frontend y
Firebase para la persistencia de datos en tiempo real y la autenticación.

### I.A. Dependencias Necesarias (`pubspec.yaml`)

Asegúrate de agregar las siguientes dependencias en tu archivo `pubspec.yaml`:

- `cupertino_icons: ^1.0.6`
- `firebase_core: ^2.24.2`
- `firebase_auth: ^4.15.2`
- `cloud_firestore: ^4.13.2`
- `provider: ^6.1.1`
- `uuid: ^4.2.2`

Luego ejecuta en la terminal:

```bash
flutter pub get
```

### I.B. Estructura de Carpetas

Dentro de la carpeta `lib/`, se sugiere la siguiente estructura:

- `core/` – Utilidades compartidas, temas, constantes
- `data/`
  - `models/` – Clases de datos (Vehículo, Mantenimiento, etc.)
  - `services/` – Lógica de negocio (Firebase, SharedPreferences)
- `features/`
  - `auth/` – Pantallas y lógica de autenticación
  - `fleet/` – Gestión de vehículos y operaciones
  - `reports/` – Informes y estadísticas
- `widgets/` – Componentes reutilizables
- `utils/` – Funciones helper, validaciones
- `main.dart` – Punto de entrada de la aplicación

> Nota: Esta guía está creada a partir de la información visible en la captura
> que compartiste. Si el documento original tiene más secciones (II, III, etc.),
> puedes enviármelas y las integraré aquí también dentro del proyecto.


