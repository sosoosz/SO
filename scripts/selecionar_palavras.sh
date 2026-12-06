#!/bin/bash


ficheiro="dados/ficheiro.txt"
resultado="dados/palavras100.txt"

grep -oE '[[:alpha:]]+' dados/treino.txt | 
gawk '{print tolower($0)}' |
gawk 'length($0)>=4' |
sort |
uniq -c |
sort -nr |
head -n 100 |
gawk '{print $2}' > "$resultado"

echo "Selecao de palavras"