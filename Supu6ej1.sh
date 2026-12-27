#!/bin/bash
# Supuesto 06. Ejercicio 1 (Indica al sistema que use Bash e identifica el script)

#El **Ejercicio 1 ("1.- ORDENAR ENTEROS")** del Supuesto 6 pide elaborar 
#un script que genere un vector de 10 enteros aleatorios entre 1 y 100, y que 
#muestre primero los números pares ordenados y después los impares ordenados


# Define la función encargada de generar un número al azar
function aleatorio {
    # Calcula el resto de $RANDOM entre 100 (0-99) y suma 1 para obtener un entero entre 1 y 100
    numero=$(($RANDOM % 100 + 1))
    # Devuelve el valor generado como código de retorno de la función
    return $numero
}

# Declara la función que ordenará los números y los separará en pares e impares
function ordena {
    # Toma los elementos de vector, cambia espacios por saltos de línea y ordena numéricamente
    ordenado=$(echo ${vector[*]} | sed 's/ /\n/g' | sort -g)

    # Bucle que recorre uno a uno cada número ya ordenado dentro de ordenado
    for valor in $ordenado
    do
        # Comprueba si el resto de dividir $valor entre 2 es 0 (número par)
        if [ $(($valor % 2)) -eq 0 ]; then
            # Si es par, concatena el número actual a la variable pares
            pares="${pares[*]} $valor"
        else
            # En caso contrario (impar), concatena el número a la variable impares
            impares="${impares[*]} $valor"
        # Cierra la estructura condicional if
        fi
    done
}

# Bucle con sintaxis tipo C que itera 10 veces (con i desde 0 hasta 9)
for ((i=0; i<10; i++))
do
    # Invoca a la función aleatorio en cada vuelta del bucle
    aleatorio
    # Captura en $? el valor devuelto por return y lo guarda en la posición i del array vector
    vector[$i]=$?
done

# Llama a la función ordena
ordena $vector

# Imprime en pantalla primero los números pares y a continuación los impares
echo ${pares[*]} ${impares[*]}
```
