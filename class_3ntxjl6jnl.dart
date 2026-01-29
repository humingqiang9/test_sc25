class ClasseExemplo {
  String nome;
  int idade;

  // Construtor padrão
  ClasseExemplo(this.nome, this.idade);

  // Construtor nomeado
  ClasseExemplo.comNomeCompleto(String nome, int idade) {
    this.nome = nome;
    this.idade = idade;
  }

  // Construtor nomeado com factory
  factory ClasseExemplo.comNomePadrao(String nome) {
    return ClasseExemplo(nome, 0);
  }

  @override
  String toString() {
    return 'ClasseExemplo{nome: $nome, idade: $idade}';
  }
}

void main() {
  // Usando construtor padrão
  var obj1 = ClasseExemplo('Ana', 25);
  print(obj1);

  // Usando construtor nomeado
  var obj2 = ClasseExemplo.comNomeCompleto('Carlos', 30);
  print(obj2);

  // Usando factory constructor
  var obj3 = ClasseExemplo.comNomePadrao('Maria');
  print(obj3);
}
