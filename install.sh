#!/bin/bash

# Caminho do Python do Termux
PYTHON="#!/data/data/com.termux/files/usr/bin/python3"

# Criar pasta bin se não existir
mkdir -p $PREFIX/bin

# Adicionar shebang no topo do spyfall.py
sed -i "1s|^|$PYTHON\n|" spyfall.py

# Copiar para bin
cp spyfall.py $PREFIX/bin/spyfall

# Tornar executável
chmod +x $PREFIX/bin/spyfall

echo "Instalação concluída!"
echo "Digite 'spyfall' para rodar a ferramenta."
