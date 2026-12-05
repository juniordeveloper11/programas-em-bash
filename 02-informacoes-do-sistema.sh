#!/usr/bin/env bash
# Mostra algumas informações básicas do sistema.
echo "===== INFORMAÇÕES DO SISTEMA ====="
echo "Usuário: $(whoami)"
echo "Computador: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Sistema: $(uname -s)"
