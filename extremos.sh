#!/bin/bash

while read -r frequencia palavra; do

    tamanho=${#palavra}

    inicio=0
    fim=$((tamanho - 1))
    lado=0
    abvr=""

    while (( ${#abvr} < tamanho )); do

        if (( lado == 0 )); then
            abvr="${abvr}${palavra:inicio:1}"
            inicio=$((inicio + 1))
            lado=1
        else
            abvr="${abvr}${palavra:fim:1}"
            fim=$((fim - 1))
            lado=0
        fi

        match=0

        while read -r outraFrequencia outraPalavra; do

            if [[ "$outraPalavra" == "$palavra" ]]; then
                continue
            fi

            tamanhoOutra=${#outraPalavra}

            if (( tamanhoOutra < ${#abvr} )); then
                continue
            fi

            inicioOutra=0
            fimOutra=$((tamanhoOutra - 1))
            ladoOutra=0
            prefixoOutra=""

            while (( ${#prefixoOutra} < ${#abvr} )); do

                if (( ladoOutra == 0 )); then
                    prefixoOutra="${prefixoOutra}${outraPalavra:inicioOutra:1}"
                    inicioOutra=$((inicioOutra + 1))
                    ladoOutra=1
                else
                    prefixoOutra="${prefixoOutra}${outraPalavra:fimOutra:1}"
                    fimOutra=$((fimOutra - 1))
                    ladoOutra=0
                fi

            done

            if [[ "$abvr" == "$prefixoOutra" ]]; then
                match=1
                break
            fi

        done < top100.txt

        if (( match == 0 )); then
            break
        fi

    done

    echo -e "${abvr}\t${palavra}"

done < top100.txt > abreviaturas_metodo3.txt
