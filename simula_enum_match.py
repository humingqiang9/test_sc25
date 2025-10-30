#!/usr/bin/env python3
"""
Script para simular o uso de enum e match em Rust.
Este script demonstra como diferentes valores de enum são tratados com estruturas condicionais.
"""

import json
import random
import string
from dataclasses import dataclass
from typing import Union


# Definindo classes para simular o enum de Rust
@dataclass
class Sair:
    tipo: str = "Sair"


@dataclass
class Mover:
    x: int
    y: int
    tipo: str = "Mover"


@dataclass
class Escrever:
    texto: str
    tipo: str = "Escrever"


@dataclass
class MudarCor:
    r: int
    g: int
    b: int
    tipo: str = "MudarCor"


# Função que simula o comportamento do match em Rust
def processar_mensagem(msg: Union[Sair, Mover, Escrever, MudarCor]) -> str:
    if isinstance(msg, Sair):
        return "Recebido comando para sair"
    elif isinstance(msg, Mover):
        return f"Movendo para posição x: {msg.x}, y: {msg.y}"
    elif isinstance(msg, Escrever):
        return f"Escrevendo texto: '{msg.texto}'"
    elif isinstance(msg, MudarCor):
        return f"Mudando cor para RGB({msg.r}, {msg.g}, {msg.b})"
    else:
        return "Tipo de mensagem desconhecido"


def main():
    # Criando diferentes instâncias que simulam o enum
    mensagens = [
        Sair(),
        Mover(x=10, y=20),
        Escrever(texto="Olá, Rust!"),
        MudarCor(r=255, g=0, b=0),
        Mover(x=-5, y=15),
        Escrever(texto="Match em Rust é poderoso!"),
    ]

    # Processando cada mensagem e coletando os resultados
    resultados = []
    for msg in mensagens:
        resultado = processar_mensagem(msg)
        resultados.append(resultado)

    # Concatenando os resultados em uma única string
    conteudo_saida = "\n".join(resultados)

    # Gerando um nome de arquivo aleatório
    nome_arquivo = "saida_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".txt"
    
    # Salvando em um arquivo com nome aleatório
    with open(nome_arquivo, 'w', encoding='utf-8') as arquivo:
        arquivo.write(conteudo_saida)

    print(f"Resultados salvos em '{nome_arquivo}':")
    print(conteudo_saida)
    
    print(f"\nCódigo Rust equivalente salvo em 'exemplo_enum_match.rs':")
    with open('/workspace/exemplo_enum_match.rs', 'r', encoding='utf-8') as rust_file:
        print(rust_file.read())


if __name__ == "__main__":
    main()