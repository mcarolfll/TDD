class Jogo {
  final String id;
  final String titulo;
  final double preco;

  Jogo(
    this.id,
    this.titulo,
    this.preco, // antes tava como string porem o valor que deu para o "preco'" era double, ent apenas fiz a mudança e coloquei o "this"
  );

  bool get gratuito => preco == 0; //tava dizendo antes que se fosse mais de zero é de graça, ent fiz a mudança e coloquei o == que ai ele faz uma comparção
}
