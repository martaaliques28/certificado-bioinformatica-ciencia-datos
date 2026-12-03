#!/bin/bash
# Cuenta las secuencias de ADN de cada archivo .fasta del
#directorio

# Nombre del archivo de resultados

archivo_resumen="resumen_secuencias.txt"

# Crear el archivo de resultados

> "$archivo_resumen"

# Recorrer todos los archivos .fasta del directorio de trabajo

for archivo_fasta in *.fasta; do
[ -e "$archivo_fasta" ] || continue
	num_secuencias=$(grep -c '^>' < "$archivo_fasta")

echo "$archivo_fasta: $num_secuencias" >> "archivo_resumen"

done

echo "El analisis ha finalizado"
