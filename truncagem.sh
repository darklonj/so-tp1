#!/bin/bash

while read campo1 palavra; do
	tamanho=${#palavra}
	for((i=1; i<=tamanho; i++));do
	abvr=${palavra:0:i}
	match=0
		while read freq outraPalavra; do

			if [[ "$outraPalavra" != "$palavra" && 	"$outraPalavra" == "$abvr"* ]]; then
			match=1
			break		
			fi
		
		done < top10.txt
		
		if [[ $match -eq 0 ]]; then
		echo -e "${abvr}\t${palavra}"
		break
		fi
		
	done	

done < top10.txt > abreviaturas_truncagem.txt
