#!/bin/bash
#Autor: Bilal El Younossi
#Fecha: 16/03/2026
#Descripción:Este script no solo lee los archivos, sino que resume la información más importante para que no tengas que leer miles de líneas de texto.
#Modo de uso: Únicamente jecutar el script
# Configuración
FECHA=$(date '+%b %e')
REPORTE="informe_sistema_$(date +%Y%m%d).txt"
LOG_AUTH="/var/log/auth.log"
LOG_SYS="/var/log/syslog"

echo "==========================================" > $REPORTE
echo "   REPORTE DE SISTEMA - $FECHA" >> $REPORTE
echo "==========================================" >> $REPORTE

# 1. Resumen de Seguridad (Accesos Fallidos)
echo -e "\n[+] SEGURIDAD: Intentos de login fallidos:" >> $REPORTE
grep "$FECHA" $LOG_AUTH | grep "Failed password" | awk '{print $11}' | sort | uniq -c | sort -nr >> $REPORTE

# 2. Resumen de Errores de Sistema
echo -e "\n[+] SISTEMA: Errores críticos detectados:" >> $REPORTE
journalctl --since "today" --priority=3 | tail -n 20 >> $REPORTE

# 3. Estado de Almacenamiento
echo -e "\n[+] DISCO: Uso de particiones:" >> $REPORTE
df -h | grep '^/dev/' >> $REPORTE

# 4. Procesos que más consumen
echo -e "\n[+] RECURSOS: Top 5 procesos (CPU):" >> $REPORTE
ps -eo pcpu,pmem,comm --sort=-pcpu | head -n 6 >> $REPORTE

echo "==========================================" >> $REPORTE
echo "Informe generado en: $REPORTE"

# Opcional: Si tienes configurado el script anterior de API, podrías enviarlo aquí:
# curl -F "file=@$REPORTE" https://tu-api-o-webhook.com
