class Pessoa {
  String nome;
  int idade;
  String? endereco; // campo opcional

  // Construtor nomeado padrão
  Pessoa(this.nome, this.idade, {this.endereco});

  // Construtor nomeado chamado 'anonimo' para criar uma pessoa sem nome
  Pessoa.anonimo(this.idade) {
    this.nome = "Anônimo";
    this.endereco = "Desconhecido";
  }

  // Construtor nomeado chamado 'crianca' para criar uma criança com idade padrão
  Pessoa.crianca(this.nome) {
    this.idade = 10;
    this.endereco = "Casa dos Pais";
  }

  // Método para exibir informações da pessoa
  void exibirInfo() {
    print("Nome: $nome, Idade: $idade, Endereço: $endereco");
  }
}

void main() {
  // Exemplo de uso dos diferentes construtores
  var pessoa1 = Pessoa("João", 30);
  var pessoa2 = Pessoa.anonimo(25);
  var pessoa3 = Pessoa.crianca("Maria");

  pessoa1.exibirInfo();
  pessoa2.exibirInfo();
  pessoa3.exibirInfo();
}