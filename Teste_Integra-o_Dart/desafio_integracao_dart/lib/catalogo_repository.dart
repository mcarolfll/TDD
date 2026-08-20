import 'jogo.dart'; //apenas o erro de portugues onde coloqcou no plurao onde a pasta não esta no plural

class CatalogoRepository {
  final List<Jogo> jogos = [];

  void adicionar(Jogo jogo) {
    jogos.add(jogo);
  }

  Jogo buscarPorId(String id) {
    return jogos.firstWhere(
      (jogo) => jogo.id == id, // tava chamando por titulo porem omo o metodo fala sobre id tem que ser chamado por id
    );
  }

  bool existe(String id) {
    return jogos.any((jogo) => jogo.id == id);  }
}
