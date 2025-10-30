import json
import random
import string
import os


def save_user_data(user_data, directory="user_data"):
    """
    Manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        directory (str): Diretório onde o arquivo será salvo (padrão: "user_data")
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Verifica se o diretório existe, senão cria
    if not os.path.exists(directory):
        os.makedirs(directory)
    
    # Gera um nome de arquivo aleatório
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    file_path = os.path.join(directory, f"{random_filename}.json")
    
    # Salva os dados do usuário no arquivo
    with open(file_path, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário salvos em: {file_path}")
    return file_path


def load_user_data(file_path):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        file_path (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(file_path, 'r', encoding='utf-8') as file:
        user_data = json.load(file)
    return user_data


def update_user_data(file_path, new_data):
    """
    Atualiza dados de usuário em um arquivo existente.
    
    Args:
        file_path (str): Caminho do arquivo a ser atualizado
        new_data (dict): Novos dados para atualizar no dicionário
    
    Returns:
        str: Caminho do arquivo atualizado
    """
    # Carrega os dados existentes
    try:
        with open(file_path, 'r', encoding='utf-8') as file:
            user_data = json.load(file)
    except FileNotFoundError:
        user_data = {}
    
    # Atualiza o dicionário com os novos dados
    user_data.update(new_data)
    
    # Salva os dados atualizados
    with open(file_path, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário atualizados em: {file_path}")
    return file_path


# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    user_info = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo"
    }
    
    # Salva os dados do usuário em um arquivo com nome aleatório
    file_saved = save_user_data(user_info)
    
    # Carrega e exibe os dados salvos
    loaded_data = load_user_data(file_saved)
    print("Dados carregados:", loaded_data)
    
    # Atualiza os dados do usuário
    update_user_data(file_saved, {"idade": 31, "profissao": "Engenheiro"})
    
    # Carrega e exibe os dados atualizados
    updated_data = load_user_data(file_saved)
    print("Dados atualizados:", updated_data)