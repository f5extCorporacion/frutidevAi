#!/data/data/com.termux/files/usr/bin/bash
set -e

# --- Banner frutidev ---
clear
echo "========================================"
echo "        frutidev - Lanzador Qwen        "
echo "========================================"
echo ""

# --- Aviso flotante ---
termux-toast "frutidev: Cargando Qwen 2.5..." 2>/dev/null || true

# --- Menú de opciones ---
echo "Selecciona el modo de ejecución:"
echo "  1) Prueba rápida (una frase)"
echo "  2) Chat interactivo (conversación)"
echo "  3) Servidor local (API en http://127.0.0.1:8080)"
echo ""
read -p "Opción [1-3]: " opcion

case "$opcion" in
  1)
    echo ""
    echo "[frutidev] Ejecutando prueba rápida..."
    amv-llama run -m qwen2.5-1.5b-instruct -p "Explica qué es Termux en una frase."
    ;;
  2)
    echo ""
    echo "[frutidev] Iniciando chat interactivo (escribe 'salir' para terminar)..."
    amv-llama run -m qwen2.5-1.5b-instruct --interactive
    ;;
  3)
    echo ""
    echo "[frutidev] Iniciando servidor en http://127.0.0.1:8080 ..."
    amv-llama serve -m qwen2.5-1.5b-instruct --host 127.0.0.1 --port 8080
    ;;
  *)
    echo "Opción no válida. Saliendo."
    exit 1
    ;;
esac

# --- Aviso de finalización ---
termux-toast "frutidev: Sesión finalizada" 2>/dev/null || true
