# Configuración de Firebase para Finanzas Personales

## Pasos para configurar Firebase

### 1. Crear proyecto en Firebase Console
1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Crea un nuevo proyecto llamado "finanzas-personales"
3. Habilita Google Analytics (opcional)

### 2. Configurar Authentication
1. En Firebase Console, ve a Authentication > Sign-in method
2. Habilita "Email/Password" como proveedor de autenticación
3. Opcionalmente, configura otros proveedores (Google, Facebook, etc.)

### 3. Configurar Firestore Database
1. En Firebase Console, ve a Firestore Database
2. Crea una base de datos en modo "production"
3. Selecciona una ubicación cercana a tus usuarios
4. Sube las reglas de seguridad desde el archivo `firestore.rules`

### 4. Configurar aplicaciones

#### Para Web:
1. En Firebase Console, agrega una aplicación web
2. Registra la app con el nombre "Finanzas Personales Web"
3. Copia la configuración y reemplaza los valores en `lib/firebase_options.dart`

#### Para Android:
1. En Firebase Console, agrega una aplicación Android
2. Usa el package name: `com.example.finanzas_personales`
3. Descarga el archivo `google-services.json`
4. Colócalo en `android/app/google-services.json`

#### Para iOS:
1. En Firebase Console, agrega una aplicación iOS
2. Usa el bundle ID: `com.example.finanzasPersonales`
3. Descarga el archivo `GoogleService-Info.plist`
4. Colócalo en `ios/Runner/GoogleService-Info.plist`

### 5. Actualizar firebase_options.dart
Reemplaza los valores de demostración en `lib/firebase_options.dart` con los valores reales de tu proyecto Firebase.

### 6. Estructura de datos en Firestore

El proyecto utiliza las siguientes colecciones:

#### usuarios
```
{
  "email": "usuario@ejemplo.com",
  "nombre": "Nombre Usuario",
  "fechaCreacion": "2024-01-01T00:00:00.000Z"
}
```

#### transacciones
```
{
  "titulo": "Compra supermercado",
  "descripcion": "Compras semanales",
  "monto": 150.50,
  "categoriaId": "categoria_id",
  "fecha": "2024-01-01T00:00:00.000Z",
  "esIngreso": false,
  "usuarioId": "user_id",
  "fechaCreacion": "2024-01-01T00:00:00.000Z",
  "fechaActualizacion": "2024-01-01T00:00:00.000Z"
}
```

#### categorias
```
{
  "nombre": "Alimentación",
  "icono": "restaurant",
  "color": "#FF5722",
  "usuarioId": "user_id",
  "fechaCreacion": "2024-01-01T00:00:00.000Z"
}
```

### 7. Comandos útiles

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en web
flutter run -d chrome

# Ejecutar en Android
flutter run -d android

# Ejecutar en iOS
flutter run -d ios

# Generar código (si usas build_runner)
flutter packages pub run build_runner build
```

### 8. Características implementadas

✅ **Autenticación de usuarios**
- Registro con email y contraseña
- Inicio de sesión
- Cierre de sesión
- Restablecimiento de contraseña
- Estado de autenticación en tiempo real

✅ **Base de datos en tiempo real**
- Firestore como backend
- Sincronización automática
- Consultas en tiempo real

✅ **CRUD de transacciones**
- Crear transacciones (gastos e ingresos)
- Leer transacciones del usuario
- Actualizar transacciones existentes
- Eliminar transacciones
- Filtros por categoría, fecha, tipo

✅ **Seguridad**
- Reglas de Firestore implementadas
- Acceso solo a datos propios del usuario
- Validación de autenticación

✅ **Arquitectura limpia**
- Separación de capas (data, domain, presentation)
- Inyección de dependencias con GetIt
- Gestión de estado con Bloc
- Navegación con GoRouter

### 9. Próximos pasos

- [ ] Configurar notificaciones push (opcional)
- [ ] Implementar backup/restore de datos
- [ ] Agregar análisis y métricas
- [ ] Implementar modo offline
- [ ] Agregar tests unitarios y de integración