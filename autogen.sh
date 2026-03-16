#!/bin/bash
#Autor: Bilal El Younossi
#Fecha: 16/03/2026
#Descripción: Script creado para automatizar procesos de manera eficiente mediante el uso de la IA
#Modo de uso: ./autogen.sh 'descripción de la tarea'.

# Comprobar si tgpt está instalado
if ! command -v tgpt &> /dev/null; then
    echo "Error: tgpt no está instalado. Instálalo primero."
    exit 1
fi

# Verificar que se pasó un argumento
if [ -z "$1" ]; then
    echo "Uso: ./autogen.sh 'descripción de la tarea'"
    echo "Ejemplo: ./autogen.sh 'un script de backup que use rsync y borre logs viejos'"
    exit 1
fi

PROMPT_TECNICO="Actúa como un experto en administración de sistemas Linux. 
Escribe únicamente el código de un script de Bash que haga lo siguiente: $1. 
No incluyas explicaciones, solo el código dentro de un bloque de script válido con su shebang #!/bin/bash."

echo "🤖 Procesando tu petición con IA..."

# Llamada a tgpt y limpieza de la respuesta (quitando posibles bloques de markdown ```bash)
RESPUESTA=$(tgpt "$PROMPT_TECNICO")
CODIGO=$(echo "$RESPUESTA" | sed '/^```/d')

# Crear el archivo de salida
NOMBRE_ARCHIVO="script_generado_$(date +%s).sh"
echo "$CODIGO" > "$NOMBRE_ARCHIVO"

# Dar permisos de ejecución
chmod +x "$NOMBRE_ARCHIVO"

echo "✅ Script creado con éxito: $NOMBRE_ARCHIVO"
echo "--- Contenido del script ---"
cat "$NOMBRE_ARCHIVO"
