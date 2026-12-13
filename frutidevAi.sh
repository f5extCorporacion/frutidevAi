#!/data/data/com.termux/files/usr/bin/bash
set -e

# --- Banner de inicio ---
clear
echo "========================================"
echo "          frutidev - Instalador         "
echo "========================================"
echo ""

# --- Aviso flotante (toast) opcional ---
# Muestra un mensaje emergente en pantalla mientras corre el script
termux-toast "frutidev: Iniciando instalación..." 2>/dev/null || true

echo "=== 1. Actualizando el sistema ==="
pkg update -y && pkg upgrade -y

echo "=== 2. Instalando Python 3.12 y dependencias ==="
pkg install tur-repo -y
pkg install python3.12 -y
pkg install -y clang python-numpy nodejs termux-api

echo "=== 3. Instalando amv-llamacpp ==="
python3.12 -m pip install --upgrade pip
python3.12 -m pip install amv-llamacpp

echo "=== 4. Descargando binarios nativos ==="
amv-llama install

echo "=== 5. Descargando el modelo Qwen 2.5 1.5B ==="
amv-llama download qwen2.5-1.5b-instruct

echo "=== 6. Ejecutando prueba ==="
amv-llama run -m qwen2.5-1.5b-instruct -p "Explica qué es Termux en una frase."

# --- Aviso de finalización ---
termux-toast "frutidev: Instalación completada" 2>/dev/null || true
