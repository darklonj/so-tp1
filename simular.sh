#!/bin/bash

export LC_ALL=C.UTF-8

texto="${1:-teste.txt}"
metricas="metricas_simulacao.txt"

if [[ ! -f "$texto" ]]; then
    echo "Erro: ficheiro '$texto' nao encontrado."
    exit 1
fi

orig=$(wc -m < "$texto")
> "$metricas"

for metodo in contracao truncagem metodo3; do
    dic="abreviaturas_${metodo}.txt"
    saida="texto_${metodo}.txt"
    total=0

    if [[ ! -f "$dic" ]]; then
        echo "Aviso: dicionario '$dic' nao encontrado."
        continue
    fi

    echo "A simular: $metodo..."
    cp "$texto" "$saida"

    while read -r abvr palavra; do
        if (( ${#abvr} < ${#palavra} )); then
            vezes=$(grep -oiw "$palavra" "$saida" | wc -l)

            if (( vezes > 0 )); then
                total=$((total + vezes))
                sed -i "s/\b${palavra}\b/${abvr}/gi" "$saida"
            fi
        fi
    done < "$dic"

    final=$(wc -m < "$saida")
    poupados=$((orig - final))
    poupanca=$(awk "BEGIN { if ($orig > 0) printf \"%.2f\", ($poupados / $orig) * 100; else print \"0.00\" }")

    {
        echo "Metodo: $metodo"
        echo "Palavras substituidas: $total"
        echo "Caracteres originais: $orig"
        echo "Caracteres após abreviação: $final"
        echo "Poupanca: ${poupanca}%"
        echo "-----------------------------"
    } >> "$metricas"
done

echo ""
cat "$metricas"
echo "Resultados guardados em $metricas"
