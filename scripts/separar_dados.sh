#!/bin/bash 


ficheiro="dados/frasesPublico10000.txt"
treino="dados/treino.txt"
teste="dados/teste.txt"

total=$(awk 'NF && !bloco {n++; bloco=1} 
!NF {bloco=0} END {print n+0}' "$ficheiro")

n_treino=$((total * 80 / 100))

n_teste=$((total - n_treino))

>"$treino"
>"$teste"

awk -v limite="$n_treino" -v treino="$treino" -v teste="$teste" '
NF && !bloco {
        n++
        bloco=1
}

{
    if(n <= limite)
        print $0 >> treino
    else
        print $0 >> teste
}

!NF {
    bloco=0
    
} ' "$ficheiro"


echo "Total de blocos: $total" 
echo "Blocos de treino: $n_treino"
echo "Blocos de teste: $n_teste"

