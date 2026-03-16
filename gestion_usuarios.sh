#!/bin/bash
# Autor: Bilal El Younossi
# Fecha: 16/03/2026
# Descripción: Script profesional interactivo para la gestión de usuarios y grupos.

# --- COLORES PARA LA TERMINAL ---
VERDE='\033[0;32m'
ROJO='\033[0;31m'
AZUL='\033[0;34m'
NC='\033[0m' # No Color

# --- VALIDACIÓN DE ROOT ---
if [[ $EUID -ne 0 ]]; then
   echo -e "${ROJO}❌ Este script debe ejecutarse con sudo.${NC}" 
   exit 1
fi

mostrar_menu() {
    echo -e "\n${AZUL}=========================================="
    echo -e "      GESTIÓN DE USUARIOS Y ACCESOS"
    echo -e "==========================================${NC}"
    echo "1. Crear nuevo usuario"
    echo "2. Eliminar un usuario (y su /home)"
    echo "3. Cambiar contraseña de un usuario"
    echo "4. Añadir usuario a un grupo (ej: sudo, docker)"
    echo "5. Listar usuarios reales (UID >= 1000)"
    echo "6. Salir"
    echo -e "${AZUL}------------------------------------------${NC}"
    echo -n "Seleccione una opción [1-6]: "
}

while true; do
    mostrar_menu
    read opcion

    case $opcion in
        1)
            echo -n "Nombre del nuevo usuario (minúsculas): "
            read usuario
            if id "$usuario" &>/dev/null; then
                echo -e "${ROJO}❌ Error: El usuario '$usuario' ya existe.${NC}"
            else
                if adduser "$usuario"; then
                    echo -e "${VERDE}✅ Usuario '$usuario' creado correctamente.${NC}"
                else
                    echo -e "${ROJO}❌ Error al crear el usuario. Revisa el formato.${NC}"
                fi
            fi
            ;;

        2)
            echo -n "Nombre del usuario a eliminar: "
            read usuario
            if ! id "$usuario" &>/dev/null; then
                echo -e "${ROJO}❌ El usuario '$usuario' no existe.${NC}"
            else
                read -p "¿Estás seguro de eliminar a '$usuario' y su carpeta personal? (s/n): " confirma
                if [[ "$confirma" == "s" || "$confirma" == "S" ]]; then
                    deluser --remove-home "$usuario" && echo -e "${VERDE}🗑️ Usuario y directorio eliminados.${NC}"
                else
                    echo "Operación cancelada."
                fi
            fi
            ;;

        3)
            echo -n "Usuario a cambiar contraseña: "
            read usuario
            if id "$usuario" &>/dev/null; then
                passwd "$usuario"
            else
                echo -e "${ROJO}❌ El usuario '$usuario' no existe.${NC}"
            fi
            ;;

        4)
            echo -n "Nombre del usuario: "
            read usuario
            echo -n "Nombre del grupo (ej: sudo, docker, adm): "
            read grupo
            # Validar que existan ambos
            if id "$usuario" &>/dev/null && grep -q "^$grupo:" /etc/group; then
                usermod -aG "$grupo" "$usuario"
                echo -e "${VERDE}✅ Usuario '$usuario' añadido al grupo '$grupo' correctamente.${NC}"
            else
                echo -e "${ROJO}❌ Error: Usuario o Grupo no encontrados.${NC}"
            fi
            ;;

        5)
            echo -e "\n${AZUL}--- Listado de usuarios reales (UID >= 1000) ---${NC}"
            # Usamos awk para un formato de tabla limpio
            printf "%-15s %-10s %-20s\n" "USUARIO" "ID" "DIRECTORIO HOME"
            echo "--------------------------------------------------------"
            awk -F: '$3 >= 1000 && $1 != "nobody" {printf "%-15s %-10s %-20s\n", $1, $3, $6}' /etc/passwd
            ;;

        6)
            echo -e "${AZUL}Saliendo del gestor... ¡Adiós, Bilal!${NC}"
            break
            ;;

        *)
            echo -e "${ROJO}Opción no válida. Intenta de nuevo.${NC}"
            ;;
    esac
done
