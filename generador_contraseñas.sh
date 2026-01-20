#!/bin/bash
archivo="Contraseñas.txt"
while true; do
    echo "<======= Generador de contraseñas =======>"
    echo "1. Generar una contraseña"
    echo "2. Salir de la aplicación"
    echo "<========================================>"
    read -p "Selecciona una opción a continuación: " opcion

    case $opcion in
        1)
            echo 
            # Pedir al usuario la longitud de la contraseña:
            read -p "Introduzca la longitud de la contraseña (8 - 32): " longitud
            # ! --> Sirve para indicar lo contrario/distinto de...
            # =~ ^[0-9] +$ --> Rango de números para expresar si la variable corresponde a un número.
            if [[ ! $longitud =~ ^[0-9]+$ ]] || [[ $longitud -lt 8 ]] || [[ $longitud -gt 32 ]]; then
                echo "⚠️ Error, ingresa un número válido (8 - 32) ⚠️"
                continue
                # continue --> Indica que siga continuando el bucle
            fi
            # Preguntar al usuario los caracteres que quiere en el sistema
            read -rp "¿Deseas incluir mayusculas? (s/n): " mayusculas
            read -rp "¿Deseas incluir números? (s/n): " numeros
            # -r --> Interpreta la respuesta del usuario en minusculas
            read -rp "¿Deseas incluir caracteres especiales? (s/n): "
            # Validar la seleccion de almenos un tipo de caracter
            if [[ $mayusculas != "s" && $especiales != "s" && $numeros != "s" ]]; then
                echo "Error, debes incluir al menos un tipo de caracter"
                continue
            fi
            # Generar conjuntos de contraseñas
            minusculas="abcdefghijklmnñopqrstuvwxyz"
            caracteres=$minusculas
            if [[ $mayusculas == "s" ]]; then
                caracteres+="ABCDEFGHIJKLMNÑOPQRSTUVWXYZ"
            fi
            if [[ $numeros == "s" ]]; then
                caracteres+="0123456789"
            fi
            if [[ $especiales == "s" ]]; then
                caracteres+="!@#$%&/()-_;:.,^*[]{}¿?'¡"
            fi
            # Generar la contraseña
            password=""
            for (( i = 0 ; i < $longitud ; i++ )); do
                # Seleccionar un caracter
                rand=$((RANDOM % ${#caracteres}))
                # ${#caracteres} --> Devuelve la longitud de la cadena almacenada en la variable caracteres.
                password+="${caracteres:$rand:1}"
                # ${caracteres:$rand:1} :
                #   caracteres --> cadena origen
                #   $rand --> posición inicial
                #   1 --> número de caracteres a extraer
            done
            echo
            echo "Tu contraseña generada es la siguiente: 🔐 $password 🔐 y se guardara en el siguiente archivo: $archivo"
            echo $password >> $archivo
            echo
        ;;
        2)
            echo "👋 Saliendo de la aplicación... 👋"
            sleep 2
            exit 0
        ;;
        *)
            echo "⚠️ Ha ocurrido un error, selecciona una opcion correcta. ⚠️"
        ;;
    esac
done