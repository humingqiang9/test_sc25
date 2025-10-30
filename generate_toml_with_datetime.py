import toml
import datetime
import random
import string

# Gerar um nome aleatório para o arquivo
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.toml'

# Criar dados TOML com datetime
data = {
    'configuration_time': datetime.datetime.now().isoformat()
}

# Escrever no arquivo TOML
with open(random_name, 'w') as f:
    toml.dump(data, f)

print(f"Arquivo TOML criado: {random_name}")
print(f"Conteúdo: {data}")