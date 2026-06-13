#!/bin/bash

#Tutorial obtenido de la página web https://www.thegeekstuff.com/2010/06/bash-array-tutorial/


#Declarar un arreglo un elemento por elemento
Unix[0]='Debian'
Unix[1]='Red hat'
Unix[2]='Ubuntu'
Unix[3]='Suse'

echo "El segundo elemento del arreglo Unix es: \n"
echo ${Unix[1]} #Imprimir el segundo elemento del arreglo, que es 'Red hat'

#Declarar un arreglo con todos los elementos a la vez
declare -a arrayname=(element1 element2 element3)

#Otra forma de declarar un arreglo con todos los elementos a la vez

otroarray=(hola "como te va" estas 1 2 3 4)
echo "El tercer elemento del arreglo otroarray es: \n"
echo ${otroarray[2]} #Imprime 'estas' porque ocupa la posicion 2

echo "El quinto elemento del arreglo otroarray es: \n"
echo ${otroarray[4]} #Imprime '2' porque ocupa la posicion 4


#print the whole bash array # puede ser con @ o con *
echo "Todo el contenido del arreglo Unix es: \n"
echo ${Unix[@]}
echo "Todo el contenido del arreglo arrayname es: \n"
echo ${arrayname[*]}

echo 'Now we can print the size of the array with ${#Unix[@]} and ${#arrayname[*]}'

echo "El tamaño del arreglo Unix es: \n"
echo ${#Unix[@]}

echo "El tamaño del arreglo arrayname es: \n"
echo ${#arrayname[*]}

#Length of the nth Element in an Array
#Imprime la longitud del segundo elemento del arreglo Unix

echo ${#arrayname[n]}

echo ${#Unix[3]} # length of the element located at index 3 i.e Suse


#6. Extraction by offset and length for an array

Unix=('Debian' 'Red hat' 'Ubuntu' 'Suse' 'Fedora' 'UTS' 'OpenLinux')
echo ${Unix[@]:3:2}

#index always starts with zero.

#7. Extraction with offset and length, for a particular element of an array

echo ${Unix[2]:0:4}



