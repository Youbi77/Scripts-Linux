#!/bin/bash
#Autor: Bilal El Younossi
#Fecha: 16/03/2026
#Descripción: Creación y deteción de errores en las backups
#Modo de uso: Definir el irigen y el Destino en el script y ejecutar

# --- CONFIGURACIÓN ---
ORIGEN="/home/usuario/documentos"
DESTINO="/backups"
LOG_ERROR="/tmp/error_backup.log"
FECHA=$(date +%Y-%m-%d)

echo "--- Iniciando Backup Inteligente ($FECHA) ---"

# 1. Intentar el backup
tar -cpzf "$DESTINO/backup_$FECHA.tar.gz" "$ORIGEN" 2> "$LOG_ERROR"

# 2. Comprobar si hubo éxito
if [ $? -eq 0 ]; then
    echo "✅ Backup completado con éxito."
    rm -f "$LOG_ERROR"
else
    echo "❌ El backup ha fallado. Consultando con la IA la posible solución..."
    
    # Extraer el error
    ERROR_MSG=$(cat "$LOG_ERROR")
    
    # 3. Integración con IA (usando tu lógica de autogen/tgpt)
    PROMPT="Soy un administrador de sistemas Linux. Intenté hacer un backup con tar y obtuve este error: '$ERROR_MSG'. Explícame brevemente por qué falló y dame el comando exacto para arreglarlo."
    
    echo -e "\n--- DIAGNÓSTICO DE LA IA ---"
    tgpt "$PROMPT"
    echo -e "---------------------------\n"
fi
