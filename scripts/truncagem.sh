#!/bin/bash

ficheiro="dados/palavras100.txt"
resultado="resultados/abreviaturas_truncagem.txt"

gawk '{
        palavras[NR]=$0


        for(i=1; i<=length($0); i++) {
        prefixo=substr($0,1,i) 
        contagem[prefixo]++

    }

}END{
    for(j=1; j<=NR; j++){
    palavra=palavras[j]
    abreviatura=palavra
    
         for(i=1; i<length(palavra); i++){
        prefixo=substr(palavra, 1, i)

        if(contagem[prefixo]==1){
        abreviatura=prefixo
        break
        
        }
    }

    print abreviatura "\t" palavra

    }    
          
}' "$ficheiro" > "$resultado"


 echo "Abreviaturas geradas."

