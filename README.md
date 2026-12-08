# Organiza+

## Aplicación móvil para la organización y administración de tareas

Organiza+ es una aplicación móvil desarrollada con React Native, Expo y TypeScript, que permite administrar tareas personales desde un dispositivo móvil.

La aplicación permite crear, visualizar, modificar y eliminar tareas, además de utilizar recursos internos del dispositivo, como la cámara y el GPS. De esta manera, es posible adjuntar fotografías y registrar la ubicación geográfica asociada a una tarea.

El proyecto también contempla almacenamiento local, funcionamiento sin conexión a internet y sincronización de información con un servidor remoto desarrollado con Laravel.

## 1. Objetivo del proyecto

### 1.1. Objetivo general

Desarrollar una aplicación móvil que facilite la organización de tareas personales mediante herramientas de gestión, almacenamiento de información e integración con los periféricos internos del dispositivo.

### 1.2. Objetivos específicos

- Implementar operaciones para crear, consultar, editar y eliminar tareas.
- Integrar la cámara del dispositivo para capturar fotografías y asociarlas a las tareas.
- Utilizar el GPS para obtener y registrar la ubicación geográfica.
- Solicitar los permisos necesarios para acceder a los periféricos del dispositivo.
- Incorporar almacenamiento local para conservar la información.
- Permitir el uso de la aplicación cuando no existe conexión a internet.
- Implementar la sincronización de las tareas pendientes con un servidor remoto.
- Aplicar pruebas automatizadas y manuales para comprobar el funcionamiento de la aplicación.

## 2. Tecnologías y herramientas utilizadas

| Tecnología o herramienta | Uso en el proyecto                                    |
| ------------------------ | ----------------------------------------------------- |
| React Native             | Desarrollo de la interfaz móvil.                      |
| Expo                     | Configuración y ejecución de la aplicación.           |
| Expo Router              | Organización de las pantallas y navegación.           |
| TypeScript               | Desarrollo y definición de tipos de datos.            |
| Expo Camera              | Acceso a la cámara del dispositivo.                   |
| Expo Location            | Obtención de la ubicación mediante GPS.               |
| AsyncStorage             | Almacenamiento local de información.                  |
| SecureStore              | Almacenamiento de información de sesión.              |
| NetInfo                  | Detección del estado de conexión a internet.          |
| Laravel                  | Desarrollo del servidor y la API REST.                |
| Laravel Sanctum          | Autenticación mediante tokens.                        |
| MySQL                    | Almacenamiento de información en el servidor.         |
| Jest                     | Ejecución de pruebas automatizadas.                   |
| Appium                   | Automatización de pruebas en emuladores Android.      |
| Android Studio           | Configuración y administración de emuladores.         |
| ADB Logcat               | Revisión de registros y depuración de la aplicación.  |
| Postman                  | Comprobación de solicitudes a la API.                 |
| Git y GitHub             | Control de versiones y publicación del código fuente. |
| Visual Studio Code       | Editor utilizado durante el desarrollo.               |

## 3. Funcionalidades principales

Organiza+ incorpora las siguientes funcionalidades:

- Registro e inicio de sesión de usuarios.
- Visualización de las tareas registradas.
- Creación de nuevas tareas.
- Edición de la información de una tarea.
- Eliminación de tareas.
- Cambio del estado de las tareas.
- Captura de fotografías mediante la cámara del dispositivo.
- Registro de coordenadas geográficas mediante el GPS.
- Almacenamiento local de información.
- Funcionamiento sin conexión a internet.
- Sincronización de tareas pendientes con el servidor.
- Cierre de sesión.

## 4. Integración con los periféricos del dispositivo

### 4.1. Cámara

La aplicación utiliza Expo Camera para acceder a la cámara del dispositivo.

Al crear una tarea, el usuario puede tomar una fotografía y asociarla a la actividad. Esta funcionalidad permite complementar la información escrita con un registro visual.

### 4.2. GPS y ubicación geográfica

La aplicación utiliza Expo Location para obtener la ubicación geográfica del dispositivo.

Al crear una tarea, se puede registrar la latitud y longitud correspondientes a la ubicación obtenida. Estos datos quedan asociados a la tarea.

### 4.3. Solicitud de permisos

La aplicación solicita los permisos necesarios para utilizar estos recursos:

- **Cámara:** permite fotografiar las tareas.
- **Ubicación mientras se usa la aplicación:** permite obtener la ubicación al crear una tarea.

La configuración de estos permisos se encuentra en `app.json`.

## 5. Almacenamiento y funcionamiento sin conexión

Organiza+ incorpora almacenamiento local mediante AsyncStorage, lo que permite conservar información en el dispositivo.

Además, utiliza NetInfo para detectar si existe conexión a internet.

Cuando el dispositivo se encuentra sin conexión, la aplicación permite trabajar con las tareas utilizando los mecanismos de almacenamiento local implementados. Cuando se recupera la conexión, las tareas pendientes pueden sincronizarse con el servidor Laravel.

La aplicación también contempla mecanismos para evitar registros duplicados durante la sincronización.

## 6. Servidor y API REST

El proyecto incorpora un backend desarrollado con Laravel, que proporciona una API REST para gestionar la información de los usuarios y sus tareas.

Entre las operaciones contempladas se encuentran:

| Método    | Endpoint          | Función                           |
| --------- | ----------------- | --------------------------------- |
| POST      | `/api/register`   | Registrar un usuario.             |
| POST      | `/api/login`      | Iniciar sesión.                   |
| GET       | `/api/me`         | Consultar el usuario autenticado. |
| POST      | `/api/logout`     | Cerrar sesión.                    |
| GET       | `/api/tasks`      | Consultar tareas.                 |
| POST      | `/api/tasks`      | Crear una tarea.                  |
| GET       | `/api/tasks/{id}` | Consultar una tarea específica.   |
| PUT/PATCH | `/api/tasks/{id}` | Modificar una tarea.              |
| DELETE    | `/api/tasks/{id}` | Eliminar una tarea.               |

Las rutas que requieren autenticación están protegidas mediante Laravel Sanctum. Para acceder a ellas, la aplicación debe enviar un token válido.

## 7. Estructura del proyecto

La estructura general del repositorio contempla las siguientes carpetas y archivos:

```text
OrganizaPlus/
├── assets/
├── backend/
│   ├── app/
│   ├── bootstrap/
│   ├── config/
│   ├── database/
│   ├── public/
│   ├── resources/
│   ├── routes/
│   └── tests/
├── docs/
│   ├── evidencias/
│   ├── evidencias-u3/
│   └── base-de-datos/
├── scripts/
├── src/
│   ├── app/
│   ├── components/
│   └── services/
├── tests/
│   └── appium/
├── app.json
├── package.json
├── package-lock.json
├── tsconfig.json
└── README.md
```

### 7.1. Descripción de las carpetas principales

- `src/app/`: contiene las pantallas principales de la aplicación.
- `src/components/`: contiene componentes reutilizables de la interfaz.
- `src/services/`: contiene servicios relacionados con la comunicación y gestión de información.
- `assets/`: almacena recursos gráficos utilizados por la aplicación.
- `backend/`: contiene el servidor Laravel y la API REST.
- `docs/evidencias/`: conserva las evidencias de evaluaciones anteriores.
- `docs/evidencias-u3/`: contiene las capturas correspondientes a la evaluación de la Unidad 3.
- `docs/base-de-datos/`: contiene los archivos relacionados con el respaldo de la base de datos.
- `tests/appium/`: contiene el script de automatización y los registros de las pruebas realizadas con Appium.

## 8. Instalación y ejecución

### 8.1. Requisitos

Para ejecutar el proyecto se requiere:

- Node.js y npm.
- PHP 8.3 o compatible con la versión de Laravel utilizada.
- Composer.
- MySQL.
- Laragon u otro entorno que permita ejecutar PHP y MySQL.
- Expo Go instalado en el dispositivo móvil.
- Visual Studio Code u otro editor de código.

### 8.2. Configuración del backend

Ingresar a la carpeta del backend:

```powershell
cd backend
```

Instalar las dependencias:

```powershell
composer install
```

Crear el archivo de configuración local:

```powershell
Copy-Item .env.example .env
```

Generar la clave de Laravel:

```powershell
php artisan key:generate
```

Crear la base de datos MySQL y configurar las credenciales correspondientes en el archivo `.env`.

Si se dispone del respaldo SQL incluido en el proyecto, se puede importar utilizando HeidiSQL. Posteriormente, ejecutar las migraciones cuando corresponda:

```powershell
php artisan migrate
```

Iniciar el servidor:

```powershell
php artisan serve --host=0.0.0.0 --port=8000
```

### 8.3. Configuración del frontend

Desde la carpeta principal del proyecto, instalar las dependencias:

```powershell
npm.cmd install
```

Configurar la dirección de la API en:

`src/services/api.ts`

La dirección debe utilizar la IP local del computador donde se ejecuta Laravel. Por ejemplo:

```typescript
export const API_URL = "http://IP_LOCAL_DEL_COMPUTADOR:8000/api";
```

Se debe reemplazar `IP_LOCAL_DEL_COMPUTADOR` por la dirección IP correspondiente. El dispositivo móvil y el computador deben estar conectados a la misma red para realizar las pruebas mediante la red local.

Iniciar Expo:

```powershell
npx.cmd expo start --go --lan
```

Finalmente, abrir Expo Go en el dispositivo móvil y escanear el código QR que muestra la terminal.

## 9. Pruebas realizadas

Durante el desarrollo y la evaluación de la Unidad 3 se realizaron pruebas en distintos entornos para comprobar el funcionamiento de la aplicación.

### 9.1. Pruebas en emuladores y dispositivo físico

Se realizaron pruebas manuales utilizando los siguientes dispositivos:

- Pixel 9 con Android API 35.
- Medium Phone con Android API 37.
- Teléfono Android físico.

Se comprobó el funcionamiento de la aplicación, la gestión de tareas, la cámara, el GPS y la visualización de la información registrada.

También se verificó que las tareas creadas y sus estados se reflejaran correctamente entre los dispositivos utilizados.

### 9.2. Pruebas automatizadas con Jest

Se ejecutaron pruebas automatizadas para comprobar los servicios de tareas, ubicación y el componente relacionado con la cámara.

**Resultados obtenidos:**

- 3 suites de pruebas aprobadas.
- 14 pruebas aprobadas.
- 0 pruebas fallidas.

Comando utilizado:

```powershell
npm.cmd test -- --runInBand
```

### 9.3. Comprobación de TypeScript

Se realizó una comprobación de tipos para revisar el código TypeScript:

```powershell
npx.cmd tsc --noEmit
```

La ejecución finalizó sin mostrar errores.

### 9.4. Pruebas automatizadas con Appium

Se utilizó Appium con el driver UiAutomator2 para automatizar comprobaciones de la aplicación en el emulador Medium Phone Android API 37.

Se realizaron tres verificaciones:

1. Localización de una tarea dentro de la aplicación.
2. Comprobación del estado de una tarea completada.
3. Lectura de la latitud registrada.

**Resultado:** las tres comprobaciones finalizaron correctamente.

El script utilizado se encuentra en:

`tests/appium/pruebas-appium.ps1`

Para ejecutarlo, con el servidor Appium iniciado y el emulador conectado, se utiliza:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\tests\appium\pruebas-appium.ps1"
```

### 9.5. Depuración mediante Logcat

Se utilizó ADB Logcat para revisar los registros de ejecución de la aplicación en el emulador Android API 37.

Durante la revisión se observaron advertencias relacionadas con cuadros de animación omitidos y operaciones lentas de la interfaz.

En la muestra de registros revisada no se encontraron coincidencias con los filtros utilizados para excepciones fatales de Android ni errores JavaScript de React Native.

Las advertencias de rendimiento fueron registradas como observaciones para el análisis de la ejecución y no se consideran, por sí solas, errores fatales confirmados.

### 9.6. Pruebas funcionales complementarias de la API

También se realizaron comprobaciones manuales de autenticación y acceso a la API REST.

Entre los resultados obtenidos se encuentran:

- Respuesta HTTP 200 al consultar las tareas con autenticación válida.
- Respuesta HTTP 401 al intentar acceder sin autenticación.
- Respuesta HTTP 422 al utilizar credenciales inválidas.
- Comprobación del cierre de sesión y rechazo posterior del token utilizado.

Estas verificaciones complementan las pruebas de la aplicación móvil.

## 10. Evidencias de la evaluación U3

Las siguientes capturas documentan la configuración de los emuladores, las pruebas funcionales, la automatización y la depuración realizadas durante la evaluación.

### 10.1. Configuración de emuladores

- [01. Device Manager: emuladores configurados](docs/evidencias-u3/01-device-manager-emuladores.png)
- [02. Emulador Pixel 9 Android API 35](docs/evidencias-u3/02-emulador-pixel-9-api35.png)
- [03. Emulador Medium Phone Android API 37](docs/evidencias-u3/03-emulador-medium-phone-api37.png)
- [04. Aplicación en teléfono físico](docs/evidencias-u3/04-aplicacion-telefono-fisico.jpg)

### 10.2. Pruebas funcionales y comprobación de código

- [05. Prueba de cámara en emulador](docs/evidencias-u3/05-prueba-camara-emulador.png)
- [06. Prueba de GPS en emuladores](docs/evidencias-u3/06-prueba-gps-emuladores.png)
- [07. Comprobación de TypeScript sin errores](docs/evidencias-u3/07-typescript-sin-errores.png)

### 10.3. Pruebas automatizadas con Jest

- [08. Ejecución de pruebas Jest](docs/evidencias-u3/08-jest-ejecucion-pruebas.png)
- [09. Resultado de 14 pruebas aprobadas](docs/evidencias-u3/08-jest-14-pruebas-aprobadas.png)

### 10.4. Automatización con Appium

- [10. Inicio de pruebas Appium](docs/evidencias-u3/09-inicio-pruebas-appium.png)
- [11. Resultado de pruebas Appium aprobadas](docs/evidencias-u3/10-appium-pruebas-aprobadas.png)

### 10.5. Depuración mediante Logcat

- [12. Registros de ejecución Android API 37](docs/evidencias-u3/11-logcat-registros-api37.png)
- [13. Resumen de depuración Android API 37](docs/evidencias-u3/12-logcat-resumen-depuracion-api37.png)

## 11. Uso de herramientas de inteligencia artificial

Durante el desarrollo se utilizaron herramientas de inteligencia artificial como apoyo para resolver dudas, comprender conceptos de programación, revisar código y orientar la implementación de algunas funcionalidades.

Las funcionalidades fueron probadas durante el desarrollo para verificar su comportamiento y realizar los ajustes necesarios.

## 12. Conclusión

El desarrollo de Organiza+ permitió aplicar conocimientos de programación móvil mediante React Native, Expo y TypeScript, incorporando funcionalidades de gestión de tareas y utilización de recursos internos del dispositivo.

Durante la evaluación de la Unidad 3 se trabajó con distintos emuladores Android y un dispositivo físico, comprobando el funcionamiento de la aplicación en diferentes entornos.

Además, se realizaron pruebas automatizadas con Jest y Appium, junto con comprobaciones de TypeScript y revisión de registros mediante Logcat. Estas actividades permitieron verificar funcionalidades, analizar el comportamiento de la aplicación y documentar observaciones relacionadas con su ejecución.

Las pruebas realizadas aportaron evidencia del funcionamiento de Organiza+, especialmente en la gestión de tareas, el uso de la cámara y el GPS, y la ejecución de pruebas automatizadas en un emulador Android.

## 13. Repositorio

**Código fuente de Organiza+ correspondiente a la evaluación U3:**

https://github.com/alexandran-debug/OrganizaPlus-U3

