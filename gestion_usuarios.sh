#!/bin/bash
#Autor: Bilal El Younossi
#Fecha: 16/03/2026
#Descripción: Script interactivo para la gestión de usuarios
#Modo de uso:Ejecutar el script y seleccionar la opción y seguir los pasos 
# Función para mostrar el menú
mostrar_menu() {
    echo -e "\n--- GESTIÓN DE USUARIOS Y ACCESOS ---"
    echo "1. Crear nuevo usuario"
    echo "2. Eliminar un usuario"
    echo "3. Cambiar contraseña de un usuario"
    echo "4. Añadir usuario a un grupo (ej: sudo)"
    echo "5. Listar todos los usuarios reales (/home)"
    echo "6. Salir"
    echo -n "Seleccione una opción [1-6]: "
}

while true; do
    mostrar_menu
    read opcion

    case $opcion in
        1)
            echo -n "Nombre del nuevo usuario: "
            read usuario
            if id "$usuario" &>/dev/null; then
                echo "❌ Error: El usuario '$usuario' ya existe."
            else
                sudo adduser "$usuario"
                echo "✅ Usuario '$usuario' creado correctamente."
            fi
            ;;
        2)
            echo -n "Nombre del usuario a eliminar: "
            read usuario
            echo -n "¿Está seguro de eliminar a '$usuario' y su carpeta personal? (s/n): "
            read confirma
            if [ "$confirma" == "s" ]; then
                sudo deluser --remove-home "$usuario"
                echo "🗑️ Usuario eliminado."
            fi
            ;;
        3)
            echo -n "Usuario a cambiar contraseña: "
            read usuario
            sudo passwd "$usuario"
            ;;
        4)
            echo -n "Nombre del usuario: "
            read usuario
            echo -n "Nombre del grupo (ej: sudo, docker, adm): "
            read grupo
            sudo usermod -aG "$grupo" "$usuario"
            echo "✅ Usuario '$usuario' añadido al grupo '$grupo'."
            ;;
        5)
            echo -e "\n--- Lista de usuarios en /home ---"
            cut -d: -f1,3,6 /etc/passwd | grep "/home"
            ;;
        6)
            echo "Saliendo del gestor..."
            break
            ;;
        *)
            echo "Opción no válida."
            ;;
    esac
done
