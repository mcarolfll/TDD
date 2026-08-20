class Usuario {
  String id;
  String nome;
  String email;
  double saldo;
  bool autenticado;

  Usuario({
    required this.id,
    required this.nome,
    required this.email,
    required this.saldo, // mesma coisa na pasta "Jogo" ele esta informando que o "saldo" ele é double porem no contrrutor tava dizendo que era "string" então removi e coloquei o "this"
    this.autenticado = false,
  });

  void debitar(double valor) {
   saldo = saldo - valor; // estava com o sinal + porem se a ideia é debitar o valor tem quue diminuir, o que foi feito foi a troca do sinal
  }

  bool possuiSaldo(double valor) {
   return saldo >= valor; // antes estava dizendo que se possuia saldo o saldo era menor que o valor, fiz a mudança onde se saldo for maior ou igual ao valor
  }
}
