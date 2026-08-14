import 'package:sistema_matriculas/matricula.dart';

void main() {
  final matricula = Matricula(
    nomeEstudante: 'Carol',
    idade: 16,
    curso: 'Desenvolvimento de Sistemas',
    valorCurso: 600.00,
    formaPagamento: 'cartão',
    quantidadeParcelas: 1,
    bolsista: true,
  );

  print(matricula.gerarResumo());
}