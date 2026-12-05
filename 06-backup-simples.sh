#!/usr/bin/env bash
# Compacta um arquivo ou diretório escolhido pelo usuário.
read -r -p "Informe o caminho do arquivo ou diretório: " origem

if [[ ! -e "$origem" ]]; then
    echo "Erro: o caminho informado não existe."
    exit 1
fi

pasta_backup="$HOME/backups"
mkdir -p "$pasta_backup" || exit 1

nome="$(basename "$origem")"
data="$(date +%Y%m%d-%H%M%S)"
arquivo_backup="$pasta_backup/${nome}-${data}.tar.gz"

if tar -czf "$arquivo_backup" -C "$(dirname "$origem")" "$nome"; then
    echo "Backup criado com sucesso:"
    echo "$arquivo_backup"
else
    echo "Não foi possível criar o backup."
    exit 1
fi
