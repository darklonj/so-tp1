#!/bin/bash

> abreviaturas_truncagem.txt

while read -r freq palavra; do
    abvr=$palavra
    for ((i=1; i<${#palavra}; i++)); do
        candidato=${palavra:0:i}
        if ! cut -f1 abreviaturas_truncagem.txt | grep -qxF -- "$candidato"; then
            abvr=$candidato
            break
        fi
    done
    printf '%s\t%s\n' "$abvr" "$palavra" >> abreviaturas_truncagem.txt
done < top100.txt
