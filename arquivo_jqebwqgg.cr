# Macro em Crystal para gerar métodos
macro define_metodos(nome_classe, *metodos)
  class {{nome_classe}}
    {% for metodo in metodos %}
      def {{metodo}}
        puts "Método {{metodo.id}} chamado"
      end
    {% end %}
  end
end

# Exemplo de uso do macro
define_metodos(MinhaClasse, metodo1, metodo2, metodo3)

# Testando os métodos gerados
obj = MinhaClasse.new
obj.metodo1
obj.metodo2
obj.metodo3