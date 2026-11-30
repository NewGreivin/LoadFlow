# 📦 Arquitectura del Instalador de BotFlow

Este directorio contiene todo el ecosistema de empaquetado e instalación de **BotFlow**.

Está diseñado de forma **completamente aislada y desacoplada** de la aplicación principal (`src/`):
- Si necesitas modificar opciones del instalador (rutas, licencias, idioma, accesos directos), únicamente editas los archivos dentro de esta carpeta `installer/`.
- La aplicación principal y su código Java permanecen 100% intactos.

---

## 📁 Estructura del Instalador

```text
installer/
├── inno/
│   ├── setup.iss             <-- Script maestro de Inno Setup 6 (reglas, rutas, accesos)
│   ├── installer_icon.ico    <-- Icono oficial usado en el asistente de instalación
│   └── installer_logo.png    <-- Logo gráfico de BotFlow
├── build-installer.bat       <-- Script automatizado de compilación y empaquetado
└── README-INSTALLER.md       <-- Esta documentación
```

---

## 🚀 Cómo Generar el Instalador

### Opción 1: Desde el script en la raíz del proyecto
Haz doble clic o ejecuta desde la terminal:
```bat
build-installer.bat
```

### Opción 2: Ejecutando directamente el script del instalador
```bat
installer\build-installer.bat
```

### Flujo automatizado:
1. Limpia y compila la aplicación con Gradle (`clean test fatJar`).
2. Genera la distribución con runtime embebido mediante `jpackage` (`packageExe`).
3. Empaqueta el ejecutable, la JVM integrada y los archivos de configuración (`BotFlow.cfg`) con Inno Setup.
4. Genera el instalador final en:
   ```
   dist/installer/BotFlow-Setup.exe
   ```

---

## 🛠️ Personalización del Instalador

Para cambiar parámetros del instalador, edita [`installer/inno/setup.iss`](setup.iss):
- **Nombre de la app:** Modifica `#define MyAppName "BotFlow"`
- **Nombre del instalador:** Modifica `#define MyInstallerName "BotFlow-Setup"`
- **Versión:** Modifica `#define MyAppVersion "1.0.0"`
- **Ubicación de instalación:** Modifica `DefaultDirName={autopf}\{#MyAppName}`
