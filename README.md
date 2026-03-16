# 🛠️ Scripts de Automatización e IA en Linux

Este repositorio contiene una colección de herramientas diseñadas para facilitar la administración de sistemas, la seguridad y la gestión de datos utilizando Bash e Inteligencia Artificial.

## 📋 Requisitos Previos

Para que todos los scripts funcionen correctamente, asegúrate de tener instaladas las siguientes dependencias:

* **tgpt**: Para la generación de lógica mediante IA.
* **curl**: Para integraciones con APIs.
* **tar & rsync**: Para la gestión de backups.
* **ufw**: Para las funciones de firewall en seguridad.

## 🚀 Instalación y Uso

1. Clona el repositorio:
   ```bash
   git clone [https://github.com/Youbi77/Scripts-Linux.git](https://github.com/Youbi77/Scripts-Linux.git)
   cd Scripts-Linux

2. Da permisos de ejecución:

Bash
chmod +x *.sh

----------------------------------------------------------------------

📂 Descripción de los Scripts
1. autogen.sh (El Arquitecto)
Este script utiliza tgpt para generar nuevos scripts automáticamente a partir de una descripción en lenguaje natural.

Uso: ./autogen.sh "crea un script que limpie archivos temporales"

2. backup.sh (El Seguro de Vida)
Gestiona copias de seguridad comprimidas con rotación automática (borra archivos antiguos para ahorrar espacio) e integración con IA para diagnosticar fallos.

Uso: Configura las rutas dentro del script y ejecútalo con ./backup.sh

3. gestion_usuarios.sh (El Administrador)
Menú interactivo para crear, eliminar y modificar usuarios y grupos de forma segura, evitando errores comunes de permisos.

Uso: ./gestion_usuarios.sh

4. reporte_logs.sh (El Vigilante)
Analiza los logs del sistema (auth.log, syslog) y genera un informe diario con intentos de acceso fallidos, errores críticos y estado del hardware.

Uso: ./reporte_logs.sh
