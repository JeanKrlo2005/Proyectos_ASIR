#!/bin/bash
BLUE="\033[0;34m"
# Define en una variable un color para el resto del codigo, los colores son los siguientes:
    # 30 negro, 31 rojo, 32 verde, 33 amarillo, 34 azul, 35 magenta, 36 cian, 37 blanco

# Variables globales:
destino=
paris="comentarios_paris.txt"
cali="comentarios_cali.txt"
caracas="comentarios_caracas.txt"
miami="comentarios_miami.txt"
berna="comentarios_berna.txt"

ver_destinos_disponibles() {
    echo
    echo "<------- Destinos disponibles ------->"
    echo "1. Paris, Francia."
    echo "2. Cali, Colombia."
    echo "3. Caracas, Venezuela."
    echo "4. Miami, Estados Unidos."
    echo "5. Berna, Suiza."
    echo "<------------------------------------>"
    echo
}

elegir_destino_viaje() {
    echo
    read -p "Selecciona uno de los destinos disponibles: " destinoNuevo
    # Validamos que haya seleccionado uno de los destinos disponibles y se los volvemos a mostrar
    while true; do
        if [[ ! $destinoNuevo =~ ^[0-9]+$ ]] || (($destinoNuevo < 1 || $destinoNuevo > 5)); then
            echo "Destino no disponible, selecciona uno de los siguientes destinos disponibles: "
            ver_destinos_disponibles
            echo
            read -p "Opción: " destinoDisponible
            destinoNuevo=$destinoDisponible
        else
            destino=$destinoNuevo
            break
        fi
    done
    # Asignamos el destino escogido por el usuario a la variable "destino"
    case $destino in
        1)
            destino="Paris, Francia"
        ;;
        2)
            destino="Cali, Colombia"
        ;;
        3)
            destino="Caracas, Venezuela"
        ;;
        4)
            destino="Miami, Estados Unidos"
        ;;
        5)
            destino="Berna, Suiza"
        ;;
        *)
            destino="No hay ningun destino seleccionado"
        ;;
    esac
    echo "Destino seleccionado: $destino 🛩️, buen viaje 😊."
    echo
}

ver_informacion_destino() {
    echo
    read -p "Selecciona un destino para ver su información: " informacionDestino
    while true; do
        if [[ ! $informacionDestino =~ ^[0-9]+$ ]] || (($informacionDestino < 1 || $informacionDestino > 5)); then
            echo "Destino no disponible, selecciona uno de los siguientes destinos disponibles: "
            ver_destinos_disponibles
            echo
            read -p "Opción: " informacionDisponible
            informacionDestino=$informacionDisponible
        else
            break
        fi
    done
    case $informacionDestino in
        1)
            echo
            echo "<============================ Paris, Francia ============================>"
            echo -e "París, capital de Francia y conocida como “La Ciudad de la Luz”, es\nfamosa por su historia, arte y cultura. Destacan la Torre Eiffel, el\nLouvre, la Catedral de Notre-Dame y el Arco del Triunfo. Sus barrios como\nMontmartre y Le Marais ofrecen calles pintorescas, cafés y vida artística.\nParís también es un referente mundial de moda y gastronomía, con numerosos\nrestaurantes, pastelerías y mercados, combinando un estilo de vida\nsofisticado con patrimonio histórico."
            # echo -e --> permite interpretar caracteres de escape como \n para salto de línea:
            echo "<========================================================================>"
            echo
        ;;
        2)
            echo
            echo "<============================ Cali, Colombia ============================>"
            echo -e "Cali, oficialmente Santiago de Cali, es la tercera ciudad más\npoblada de Colombia y capital del Valle del Cauca, conocida como\nla “capital mundial de la salsa” por su vibrante vida musical y festivales\nculturales. Es un importante centro económico y deportivo del suroccidente\ndel país, con una vida cultural activa, museos, parques y eventos como\nla Feria de Cali que atraen visitantes nacionales e internacionales."
            echo "<========================================================================>"
            echo
        ;;
        3)
            echo
            echo "<============================ Caracas, Venezuela ============================>"
            echo -e "Caracas es la capital y principal ciudad de Venezuela, centro político,\neconómico y cultural del país. Ubicada en un valle entre montañas, combina\narquitectura histórica con rascacielos modernos, museos, parques y plazas. La ciudad\nofrece una escena cultural diversa, con teatros, galerías y una vida urbana dinámica\nque refleja la mezcla de influencias locales e internacionales."
            echo "<============================================================================>"
            echo
        ;;
        4)
            echo
            echo "<============================ Miami, Estados Unidos ============================>"
            echo -e "Miami, en el estado de Florida, es una ciudad costera conocida por su\nclima cálido, playas como South Beach, y su ambiente multicultural con fuerte\npresencia latina. Ofrece una mezcla de cultura urbana, arte, música, vida nocturna\ny gastronomía diversa. Zonas como Little Havana reflejan tradiciones culturales,\nmientras que distritos como Wynwood y el Art Deco Historic District atraen a visitantes\npor su arte y arquitectura."
            echo "<===============================================================================>"
            echo
        ;;
        5)
            echo
            echo "<============================ Berna, Suiza ==============================>"
            echo -e "Berna es la capital de Suiza, famosa por su casco antiguo medieval\ndeclarado Patrimonio de la Humanidad por la UNESCO, con arcadas, fuentes\nhistóricas y la Torre del Reloj Zytglogge. La ciudad combina historia, cultura\ny naturaleza, con parques, museos y rutas junto al río Aar. Es un centro\npolítico y cultural con un ambiente tranquilo y accesible, ideal para pasear y\nexplorar a pie."
            echo "<========================================================================>"
            echo
        ;;
        *)
            destino="No existe este destino seleccionado"
        ;;
    esac
}

agregar_comentarios_destino() {
    echo
    read -p "Selecciona un destino para agregar un comentario: " destinoDisponible
    while true; do
        if [[ ! $destinoDisponible =~ ^[0-9]+$ ]] || (($destinoDisponible < 1 || $destinoDisponible > 5)); then
            echo "Destino no disponible, selecciona uno de los siguientes destinos disponibles: "
            ver_destinos_disponibles
            echo
            read -p "Opción: " destinoNuevoDisponible
            destinoDisponible=$destinoNuevoDisponible
        else
            break
        fi
    done
    case $destinoDisponible in
        1)
            echo
            read -p "Escribe el comentario sobre Paris, Francia a continuación: " comentarioParis
            echo -e "$comentarioParis - $(date)" >> "$paris"
            echo
        ;;
        2)
            echo
            read -p "Escribe el comentario sobre Cali, Colombia a continuación: " comentarioCali
            echo -e "$comentarioCali - $(date)" >> "$cali"
            echo
        ;;
        3)
            echo
            read -p "Escribe el comentario sobre Caracas, Venezuela a continuación: " comentarioCaracas
            echo -e "$comentarioCaracas - $(date)" >> "$caracas"
            echo
        ;;
        4)
            echo
            read -p "Escribe el comentario sobre Miami, Estados Unidos a continuación: " comentarioMiami
            echo -e "$comentarioMiami - $(date)" >> "$miami"
            echo
        ;;
        5)
            echo
            read -p "Escribe el comentario sobre Berna, Suiza a continuación: " comentarioBerna
            echo -e "$comentarioBerna - $(date)" >> "$berna"
            echo
        ;;
        *)
            echo "Error, destino no disponible."
        ;;
    esac
}

ver_comentarios_destino() {
    echo
    read -p "Selecciona un destino para ver sus comentarios: " comentariosDestino
    while true; do
        if [[ ! $comentariosDestino =~ ^[0-9]+$ ]] || (($comentariosDestino < 1 || $comentariosDestino > 5)); then
            echo "Destino no disponible, selecciona uno de los siguientes destinos disponibles: "
            ver_destinos_disponibles
            echo
            read -p "Opción: " comentariosDisponibles
            comentariosDestino=$comentariosDisponibles
        else
            break
        fi
    done
    case $comentariosDestino in
        1)
            if [[ -f "$paris" && -s "$paris" ]]; then
                # -f --> Verifica si el archivo existe y regular, por ejemplo un .txt
                # -s --> Verificia si el archivo existe y no esta vacio
                echo
                cat "$paris"
                echo
            else
                echo
                echo "No existe ningun comentario de Paris, Francia. Selecciona la opcion 5. para agregar comentarios."
                echo
            fi
        ;;
        2)
            if [[ -f "$cali" && -s "$cali" ]]; then
                echo
                cat "$cali"
                echo
            else
                echo
                echo "No existe ningun comentario de Cali, Colombia. Selecciona la opcion 5. para agregar comentarios."
                echo
            fi
        ;;
        3)
            if [[ -f "$caracas" && -s "$caracas" ]]; then
                echo
                cat "$caracas"
                echo
            else
                echo
                echo "No existe ningun comentario de Caracas, Venezuela. Selecciona la opcion 5. para agregar comentarios."
                echo
            fi
        ;;
        4)
            if [[ -f "$miami" && -s "$miami" ]]; then
                echo
                cat "$miami"
                echo
            else
                echo
                echo "No existe ningun comentario de Miami, Estados Unidos. Selecciona la opcion 5. para agregar comentarios."
                echo
            fi
        ;;
        5)
            if [[ -f "$berna" && -s "$berna" ]]; then
                echo
                cat "$berna"
                echo
            else
                echo
                echo "No existe ningun comentario de Berna, Suiza. Selecciona la opcion 5. para agregar comentarios."
                echo
            fi
        ;;
        *)
            echo "Comentarios o destino no disponibles."
        ;;
    esac
}

echo -e "${BLUE}"
# Indica que lo que esta despues de esta linea de codigo, tendra el color asignado en la variable
while true; do
    echo "<========= Bienvenido a la compañía de viajes =========>"
    echo "<--------------- Opciones --------------->"
    echo "1. Elegir destino de viaje."
    echo "2. Ver destinos disponibles."
    echo "3. Ver información sobre el destino."
    echo "4. Ver comentarios sobre el destino."
    echo "5. Agregar un comentario sobre un destino."
    echo "6. Salir."
    echo "<----------------------------------------->"
    echo "<======================================================>"
    read -p "Selecciona una opción a continuación: " opcion
    # Validación de opción introducida:
        # Mostrara un mensaje de error constante si el usuario ingresa letras o una opción que no esta comprendida en el rango de opciones del 1 al 6.
    while true; do
        if [[ ! $opcion =~ ^[0-9]+$ ]] || (($opcion < 1 || $opcion > 6)); then
            # || --> OR
            # =~ --> operador de expresión regular
            # ^[0-9]+ --> uno o más dígitos númericos
            # $ --> fin de la cadena
            read -p "⚠️  Error, valor introducido incorrecto.⚠️  Ingresa un número comprendido del 1 al 6: " opcionNueva
            opcion=$opcionNueva
        else
            break
            # Utilizamos ""break" para terminar el bucle interno, "exit" matara o se saldra del todo el proceso/script
        fi
    done
    case $opcion in
        1)
            elegir_destino_viaje
        ;;
        2)
            ver_destinos_disponibles
        ;;
        3)
            ver_informacion_destino
        ;;
        4)
            ver_comentarios_destino
        ;;
        5)
            agregar_comentarios_destino
        ;;
        6)
            echo
            echo "Saliendo de la aplicación... 👋 muchas gracias por confiar en nosotros 😊."
            sleep 2
            echo
            exit
        ;;
        *)
            echo "Error, valor introducido incorrecto."
            exit 0
        ;;
    esac
done