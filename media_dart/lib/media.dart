// PS C:\Users\Aluno\tdd_dart> dart test
// Building package executable... (3.3s)
// Built test:test.
// 00:00 +0 -1: loading test\media_test.dart [E]                      
//   Failed to load "test\media_test.dart":
//   test/media_test.dart:6:23: Error: Method not found: 'calcularMedia'.
//       final resultado = calcularMedia([8, 6, 10]);
//                        ^^^^^^^^^^^^^


// apareceu esse erro, com isso foi feito a media.dar 
//PS C:\Users\Aluno\tdd_dart> dart test
//00:00 +1: All tests passed!      



double calcularMedia(List<double> notas) {
  double soma = 0;

  for (double nota in notas) {
    if (nota < 0 || nota > 10) {
      throw ArgumentError('Nota deve estar entre 0 e 10');
    }

    soma += nota;
  }

  return soma / notas.length;
}