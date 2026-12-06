#!/bin/bash

ficheiro="dados/palavras100.txt"
resultado="resultados/abreviaturas_contracao.txt"


gawk '{
        palavra=$0
        gsub (/[aeiouáàâãéèêíóõôúü]/, "")
        print $0 "\t" palavra}' "$ficheiro" > "$resultado"


echo "Abreviaturas geradas."
        
 