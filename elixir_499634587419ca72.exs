# Crear una lista en Elixir
lista = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Filtrar números pares
filtrados = Enum.filter(lista, fn x -> rem(x, 2) == 0 end)

# Mapear para elevar al cuadrado los números filtrados
mapeados = Enum.map(filtrados, fn x -> x * x end)

# Mostrar resultados
IO.puts("Lista original: #{inspect(lista)}")
IO.puts("Números pares: #{inspect(filtrados)}")
IO.puts("Números pares elevados al cuadrado: #{inspect(mapeados)}")
