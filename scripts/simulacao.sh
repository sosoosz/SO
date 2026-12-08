#!/bin/bash

ficheiro="dados/teste.txt"
dicionario="$1"


gawk 'NR==FNR {
    dicionario[$2]=$1
    next

}

{
    originais+=length($0)+length(RT)
    n=patsplit($0,palavras,/[[:alpha:]]+/,separadores)
    
    printf "%s", separadores[0]

    for(i=1; i<=n; i++){
    p=tolower(palavras[i])


    if (p in dicionario && length(dicionario[p])<length(palavras[i])) {

    poupados+=length(palavras[i])-length(dicionario[p])
    palavras[i]=dicionario[p]
    substituidas++
    }

    printf "%s%s", palavras[i], separadores[i]

}

    printf "%s", RT

} 
END {
    finais=originais-poupados
    percentagem=(poupados/originais)*100

    print "Palavras substituidas:", substituidas+0 > "/dev/stderr"
    print "Caracteres originais:", originais > "/dev/stderr"
    print "Caracteres finais:", finais > "/dev/stderr"
    print "Caracteres poupados:", poupados+0 > "/dev/stderr"
    printf "Percehntagem de poupanca: %.2f%%\n", percentagem > "/dev/stderr"

}' "$dicionario" "$ficheiro"
