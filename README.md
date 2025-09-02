# 💰 Finanzas Personales

Una aplicación completa de gestión de finanzas personales desarrollada con Flutter y Firebase. Permite a los usuarios registrar, categorizar y analizar sus ingresos y gastos de manera intuitiva.

## 🚀 Características

- **Autenticación de usuarios** con Firebase Auth
- **Gestión de transacciones** (crear, editar, eliminar)
- **Categorización** de ingresos y gastos
- **Reportes y análisis** por fechas y categorías
- **Interfaz responsive** para web y móvil
- **Sincronización en tiempo real** con Firestore

## 📋 Prerrequisitos

Antes de ejecutar la aplicación, asegúrate de tener instalado:

- [Flutter](https://flutter.dev/docs/get-started/install) (versión 3.0 o superior)
- [Dart](https://dart.dev/get-dart) (incluido con Flutter)
- [Git](https://git-scm.com/downloads)
- Un editor de código ([VS Code](https://code.visualstudio.com/) recomendado)

## 🛠️ Instalación y Configuración

### 1. Clonar el repositorio

```bash
git clone https://github.com/ovelasqueza/personal-finance-tracker.git
cd personal-finance-tracker
```

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Configurar Firebase

La aplicación ya está configurada con Firebase. Los archivos de configuración están incluidos:

- `lib/firebase_options.dart` - Configuración de Firebase
- `firebase.json` - Configuración del proyecto Firebase
- `firestore.rules` - Reglas de seguridad de Firestore

### 4. Verificar la instalación

```bash
flutter doctor
```

Asegúrate de que no haya problemas críticos reportados.

## 🚀 Ejecutar la Aplicación

### Desarrollo Web

```bash
flutter run -d web-server --web-port=3006
```

La aplicación estará disponible en: `http://localhost:3006`

### Desarrollo Móvil (Android)

```bash
flutter run -d android
```

### Desarrollo Móvil (iOS)

```bash
flutter run -d ios
```

## 📱 Funcionalidades Principales

### Autenticación
- Registro de nuevos usuarios
- Inicio de sesión con email y contraseña
- Cierre de sesión seguro

### Gestión de Transacciones
- Agregar nuevas transacciones (ingresos/gastos)
- Editar transacciones existentes
- Eliminar transacciones
- Categorización automática
- Descripción detallada

### Categorías
- Crear categorías personalizadas
- Diferenciar entre ingresos y gastos
- Iconos y colores personalizables
- Gestión completa (crear, editar, eliminar)

### Reportes
- Visualización por rangos de fechas
- Filtrado por categorías
- Gráficos y estadísticas
- Resumen de ingresos y gastos

## 🏗️ Arquitectura del Proyecto

La aplicación sigue los principios de **Clean Architecture** y utiliza el patrón **BLoC** para la gestión de estado:

```
lib/
├── core/                 # Configuración central y utilidades
│   ├── di/              # Inyección de dependencias
│   ├── errors/          # Manejo de errores
│   └── usecases/        # Casos de uso base
├── data/                # Capa de datos
│   ├── datasources/     # Fuentes de datos (Firebase)
│   ├── models/          # Modelos de datos
│   └── repositories/    # Implementación de repositorios
├── domain/              # Capa de dominio
│   ├── entities/        # Entidades del negocio
│   ├── repositories/    # Contratos de repositorios
│   └── usecases/        # Casos de uso
└── presentation/        # Capa de presentación
    ├── bloc/           # Gestión de estado con BLoC
    ├── screens/        # Pantallas de la aplicación
    └── widgets/        # Widgets reutilizables
```

## 🔧 Comandos Útiles

### Análisis de código
```bash
flutter analyze
```

### Ejecutar tests
```bash
flutter test
```

### Generar build para producción

#### Web
```bash
flutter build web
```

#### Android
```bash
flutter build apk --release
```

#### iOS
```bash
flutter build ios --release
```

### Limpiar proyecto
```bash
flutter clean
flutter pub get
```

## 🌐 Despliegue

### Firebase Hosting (Web)

1. Instalar Firebase CLI:
```bash
npm install -g firebase-tools
```

2. Iniciar sesión en Firebase:
```bash
firebase login
```

3. Construir la aplicación:
```bash
flutter build web
```

4. Desplegar:
```bash
firebase deploy
```

### Google Play Store (Android)

1. Generar el APK de release:
```bash
flutter build apk --release
```

2. El archivo se generará en: `build/app/outputs/flutter-apk/app-release.apk`

### App Store (iOS)

1. Generar el build de iOS:
```bash
flutter build ios --release
```

2. Abrir el proyecto en Xcode y seguir el proceso de publicación estándar.

## 🔐 Configuración de Seguridad

### Reglas de Firestore

Las reglas de seguridad están configuradas en `firestore.rules` para:
- Permitir acceso solo a usuarios autenticados
- Restringir acceso a datos propios del usuario
- Validar estructura de documentos

### Variables de Entorno

Para mayor seguridad en producción, considera usar variables de entorno para:
- Claves de API
- Configuraciones de Firebase
- URLs de servicios externos

## 🤝 Contribución

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 📞 Soporte

Si tienes alguna pregunta o problema:

1. Revisa la [documentación de Flutter](https://flutter.dev/docs)
2. Consulta los [issues del repositorio](https://github.com/ovelasqueza/personal-finance-tracker/issues)
3. Crea un nuevo issue si no encuentras solución

## 🔄 Actualizaciones

Para mantener la aplicación actualizada:

```bash
git pull origin main
flutter pub upgrade
flutter clean
flutter pub get
```

---

**Desarrollado con ❤️ usando Flutter y Firebase**
