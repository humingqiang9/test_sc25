import toml
import datetime
import random
import string

# Gerar um nome aleatório para o arquivo
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.toml'

# Criar um dicionário com um valor datetime
data = {
    'config_time': datetime.datetime.now()
}

# Escrever o dicionário em formato TOML no arquivo
with open(random_name, 'w') as f:
    toml.dump(data, f)

print(f"Arquivo TOML criado com nome: {random_name}")
print(f"Conteúdo do arquivo:\n{toml.dumps(data)}")