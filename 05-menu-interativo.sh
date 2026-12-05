#!/usr/bin/env bash
# Menu simples para executar consultas do sistema.
while true; do
    echo
    echo "===== MENU DE DIAGNÓSTICO LINUX ====="
    echo "1 - Data e hora"
    echo "2 - Informações do sistema"
    echo "3 - Espaço em disco"
    echo "4 - Uso de memória"
    echo "0 - Sair"
    read -r -p "Escolha uma opção: " opcao

    case "$opcao" in
        1)
            date
            ;;
        2)
            echo "Usuário: $(whoami)"
            echo "Computador: $(hostname)"
            echo "Kernel: $(uname -r)"
            ;;
        3)
            df -h
            ;;
        4)
            free -h
            ;;
        0)
            echo "Até a próxima!"
            break
            ;;
        *)
            echo "Opção inválida. Tente novamente."
            ;;
    esac
done
