import 'package:sistema_matriculas/matricula.dart';
import 'package:test/test.dart';

void main() {
  group('Testes de validação da matrícula', () {
    test('CT001 - deve rejeitar nome vazio', () {
      // Arrange
      final matricula = Matricula(
        nomeEstudante: '',
        idade: 16,
        curso: 'Programação',
        valorCurso: 600.00,
        formaPagamento: 'cartão',
        quantidadeParcelas: 2,
        bolsista: false,
      );

      // Act e Assert
      expect(
        () => matricula.calcularValorFinal(),
        throwsArgumentError,
      );
    });
  });

group('Testes dos descontos', () {
  test('CT006 - deve aplicar 10% de desconto no Pix', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'pix',
      quantidadeParcelas: 1,
      bolsista: false,
    );

    final resultado = matricula.calcularValorFinal();

    expect(resultado, 540.00);
  });

  test('CT007 - deve aplicar 5% de desconto para bolsista', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 1,
      bolsista: true,
    );

    final resultado = matricula.calcularValorFinal();

    expect(resultado, 570.00);
  });

  test('CT008 - deve aplicar 15% de desconto para Pix e bolsista', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'pix',
      quantidadeParcelas: 1,
      bolsista: true,
    );

    final resultado = matricula.calcularValorFinal();

    expect(resultado, 510.00);
  });
});

group('Testes dos parcelamentos', () {
  test('CT009 - cartão em três parcelas', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 3,
      bolsista: false,
    );

    final resultado = matricula.calcularValorFinal();

    expect(resultado, 600.00);
  });

  test('CT010 - cartão em quatro parcelas', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 4,
      bolsista: false,
    );

    final resultado = matricula.calcularValorFinal();

    expect(resultado, 624.00);
  });

  test('CT011 - cartão em seis parcelas', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 6,
      bolsista: false,
    );

    final resultado = matricula.calcularValorFinal();

    expect(resultado, 624.00);
  });

  test('CT012 - cartão em sete parcelas', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 7,
      bolsista: false,
    );

    expect(
      () => matricula.calcularValorFinal(),
      throwsArgumentError,
    );
  });
test('CT020 - deve rejeitar Pix parcelado', () {
  final matricula = Matricula(
    nomeEstudante: 'Mariana Silva',
    idade: 16,
    curso: 'Programação',
    valorCurso: 600.00,
    formaPagamento: 'pix',
    quantidadeParcelas: 2,
    bolsista: false,
  );

  expect(
    () => matricula.calcularValorFinal(),
    throwsArgumentError,
  );
});

test('CT021 - deve rejeitar boleto parcelado', () {
  final matricula = Matricula(
    nomeEstudante: 'Mariana Silva',
    idade: 16,
    curso: 'Programação',
    valorCurso: 600.00,
    formaPagamento: 'boleto',
    quantidadeParcelas: 2,
    bolsista: false,
  );

  expect(
    () => matricula.calcularValorFinal(),
    throwsArgumentError,
  );
});

});

group('Testes dos valores de limite', () {
  test('CT013 - deve rejeitar nome vazio', () {
    final matricula = Matricula(
      nomeEstudante: '',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 2,
      bolsista: false,
    );

    expect(
      () => matricula.calcularValorFinal(),
      throwsArgumentError,
    );
  });

  test('CT014 - deve rejeitar curso vazio', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: '',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 2,
      bolsista: false,
    );

    expect(
      () => matricula.calcularValorFinal(),
      throwsArgumentError,
    );
  });

  test('CT015 - deve rejeitar estudante com 13 anos', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 13,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 2,
      bolsista: false,
    );

    expect(
      () => matricula.calcularValorFinal(),
      throwsArgumentError,
    );
  });

  test('CT016 - deve aceitar estudante com exatamente 14 anos', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 14,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 2,
      bolsista: false,
    );

    final resultado = matricula.calcularValorFinal();

    expect(resultado, 600.00);
  });

  test('CT017 - deve rejeitar valor do curso igual a zero', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 0,
      formaPagamento: 'cartão',
      quantidadeParcelas: 2,
      bolsista: false,
    );

    expect(
      () => matricula.calcularValorFinal(),
      throwsArgumentError,
    );
  });

  test('CT018 - deve rejeitar valor do curso negativo', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: -100.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 2,
      bolsista: false,
    );

    expect(
      () => matricula.calcularValorFinal(),
      throwsArgumentError,
    );
  });

  test('CT019 - deve rejeitar forma de pagamento inexistente', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'dinheiro',
      quantidadeParcelas: 2,
      bolsista: false,
    );

    expect(
      () => matricula.calcularValorFinal(),
      throwsArgumentError,
    );
  });
  test('CT022 - deve verificar o arredondamento', () {
  final matricula = Matricula(
    nomeEstudante: 'Mariana Silva',
    idade: 16,
    curso: 'Programação',
    valorCurso: 100.00,
    formaPagamento: 'cartão',
    quantidadeParcelas: 4,
    bolsista: true,
  );

  final resultado = matricula.calcularValorFinal();

  expect(resultado, 98.80);
});
});

group('Testes da geração do resumo', () {
  test('CT023 - deve gerar o resumo da matrícula', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 3,
      bolsista: false,
    );

    final resultado = matricula.gerarResumo();

    expect(resultado, contains('Estudante: Mariana Silva'));
    expect(resultado, contains('Curso: Programação'));
    expect(resultado, contains('Forma de pagamento: cartão'));
    expect(resultado, contains('Quantidade de parcelas: 3'));
    expect(resultado, contains('Valor final: R\$ 600.00'));
    expect(resultado, contains('Valor da parcela: R\$ 200.00'));
  });

  test('CT024 - deve calcular o valor de cada parcela', () {
    final matricula = Matricula(
      nomeEstudante: 'Mariana Silva',
      idade: 16,
      curso: 'Programação',
      valorCurso: 600.00,
      formaPagamento: 'cartão',
      quantidadeParcelas: 4,
      bolsista: false,
    );

    final resultado = matricula.calcularValorParcela();

    expect(resultado, 156.00);
  });
});
}