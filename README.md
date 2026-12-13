# 🚀 AI Launcher para Termux

<img src="https://modulo-privado.vercel.app/frutidev.png" alt="FrutiDev" width="200" height="200">

**Desarrollador:** FrutiDev  
**Plataforma:** Termux (Android)  
**Lenguaje:** Python 3

---

## 📖 Descripción

**AI Launcher** es un lanzador ligero y sencillo desarrollado en **Python** que permite ejecutar y gestionar modelos de Inteligencia Artificial directamente desde tu celular usando **Termux**. Diseñado para ser rápido, portable y fácil de usar, sin necesidad de una PC.

---

## ✨ Características

- ✅ Ejecución de modelos de IA locales desde Termux
- ✅ Interfaz de menú simple en consola (CLI)
- ✅ Compatible con Python 3 y librerías ligeras
- ✅ Historial de conversaciones guardado localmente
- ✅ Carga rápida y bajo consumo de recursos
- ✅ Fácil de personalizar y extender

---

## 📋 Requisitos

Antes de comenzar, asegúrate de tener instalado:

- **Termux** (descárgalo desde [F-Droid](https://f-droid.org/packages/com.termux/))
- **Python 3** (se instala en los pasos siguientes)
- Conexión a internet (solo para la instalación inicial)
- Al menos **500 MB** de espacio libre

---

## ⚙️ Instalación

### 1. Actualizar paquetes de Termux

```bash
pkg update && pkg upgrade -y
```

### 2. Instalar Python y dependencias

```bash
pkg install python -y
pkg install git -y
```

### 3. Clonar el repositorio

```bash
git clone https://github.com/frutidev/ai-launcher.git
cd ai-launcher
```

### 4. Instalar librerías necesarias

```bash
pip install -r requirements.txt
```

### 5. Otorgar permisos de almacenamiento (opcional)

```bash
termux-setup-storage
```

---

## ▶️ Uso

Ejecuta el lanzador con:

```bash
python ai_launcher.py
```

Aparecerá un menú como este:

```
╔══════════════════════════════════════╗
║        🚀 AI LAUNCHER v1.0           ║
║          by FrutiDev                 ║
╠══════════════════════════════════════╣
║  1. Iniciar chat con IA              ║
║  2. Cargar modelo personalizado      ║
║  3. Ver historial                    ║
║  4. Configuración                    ║
║  5. Salir                            ║
╚══════════════════════════════════════╝
```

Selecciona una opción con el número correspondiente y presiona **Enter**.

---

## 🧠 Ejemplo de uso

```bash
$ python ai_launcher.py

>> Selecciona una opción: 1

🤖 IA: Hola, soy tu asistente. ¿En qué puedo ayudarte?
👤 Tú: Explícame qué es Python
🤖 IA: Python es un lenguaje de programación...
```

---

## 📁 Estructura del proyecto

```
ai-launcher/
│
├── ai_launcher.py       # Archivo principal del lanzador
├── config.json          # Configuración del usuario
├── requirements.txt     # Dependencias del proyecto
├── historial/           # Carpeta de historial de chats
└── README.md            # Este archivo
```

---

## 🔧 Configuración

Puedes editar el archivo `config.json` para ajustar:

```json
{
  "modelo": "default",
  "idioma": "es",
  "guardar_historial": true,
  "max_tokens": 512
}
```

---

## 🛠️ Solución de problemas

| Problema | Solución |
|----------|----------|
| `python: command not found` | Ejecuta `pkg install python` |
| `ModuleNotFoundError` | Ejecuta `pip install -r requirements.txt` |
| No guarda historial | Verifica permisos con `termux-setup-storage` |
| Lentitud en el celular | Reduce `max_tokens` en `config.json` |

---

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Si deseas mejorar este proyecto:

1. Haz un **fork** del repositorio
2. Crea tu rama: `git checkout -b feature/nueva-funcion`
3. Haz commit: `git commit -m "Añade nueva función"`
4. Push: `git push origin feature/nueva-funcion`
5. Abre un **Pull Request**

---

## 📜 Licencia

Este proyecto está bajo la licencia **MIT**. Consulta el archivo `LICENSE` para más detalles.

---

## 👨‍💻 Autor

**FrutiDev**  
Desarrollador y creador de software  
🌐 [Sitio web](https://modulo-privado.vercel.app)  
🐙 GitHub: [@frutidev](https://github.com/frutidev)

> *"Código sencillo, resultados grandes."* — FrutiDev

---

⭐ Si te gustó este proyecto, **dale una estrella** en GitHub. ¡Gracias por tu apoyo!
