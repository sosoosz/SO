#!/bin/bash

contracao="resultados/abreviaturas_contracao.txt"
truncagem="resultados/abreviaturas_truncagem.txt"
resultado="resultados/abreviaturas_metodo3.txt"

paste "$contracao" "$truncagem" | gawk '{
    palavras[NR]=$2
    contracao[NR]=$1
    truncagem[NR]=$3
    usadas[$3]=1

} END{
    for (i=1; i<=NR; i++){
        abreviatura=truncagem[i]
        alternativa=contracao[i]
        if(length(alternativa)<length(abreviatura) && usadas[alternativa]==0){
            usadas[abreviatura]=0
            abreviatura=alternativa
            usadas[abreviatura]=1
        }
        print abreviatura "\t" palavras[i]
    }


}' > "$resultado"

echo "Abreviaturas geradas."