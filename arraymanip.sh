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
# To extract only first four elements from an array element

echo ${Unix[2]:0:4}

#8. Search and Replace in an array elements

echo ${Unix[@]/Ubuntu/SCO Unix}

#9. Add an element to an existing Bash Array

Unix=('Debian' 'Red hat' 'Ubuntu' 'Suse' 'Fedora' 'UTS' 'OpenLinux');
Unix=("${Unix[@]}" "AIX" "HP-UX")
echo ${Unix[7]}


#10. Remove an Element from an Array

Unix=('Debian' 'Red hat' 'Ubuntu' 'Suse' 'Fedora' 'UTS' 'OpenLinux');
posicion=3

echo ${Unix[@]:0:$posicion}
echo ${Unix[@]:$posicion+1}


Unix=(${Unix[@]:0:$posicion} ${Unix[@]:posicion+1})
echo ${Unix[@]}

#11. Remove Bash Array Elements using Patterns

echo "Nuevo arreglo"
declare -a Unix=('Debian' 'Red hat' 'Ubuntu' 'Suse' 'Fedora');
echo ${Unix[@]}
declare -a patter=( ${Unix[@]/Red*/} )
echo "Eliminamos el patrón que comienza por Red*"

echo ${patter[@]}


#12. Copying an Array


Unix=('Debian' 'Red hat' 'Ubuntu' 'Suse' 'Fedora' 'UTS' 'OpenLinux');
Linux=("${Unix[@]}")
echo ${Linux[@]}



#13. Concatenation of two Bash Arrays

Unix=('Debian' 'Red hat' 'Ubuntu' 'Suse' 'Fedora' 'UTS' 'OpenLinux');
Shell=('bash' 'csh' 'jsh' 'rsh' 'ksh' 'rc' 'tcsh');

UnixShell=("${Unix[@]}" "${Shell[@]}")
echo ${UnixShell[@]}
echo ${#UnixShell[@]}

#14. Deleting an Entire Array

Unix=('Debian' 'Red hat' 'Ubuntu' 'Suse' 'Fedora' 'UTS' 'OpenLinux');
Shell=('bash' 'csh' 'jsh' 'rsh' 'ksh' 'rc' 'tcsh');

UnixShell=("${Unix[@]}" "${Shell[@]}")
unset UnixShell
echo ${#UnixShell[@]}


#15. Load Content of a File into an Array

