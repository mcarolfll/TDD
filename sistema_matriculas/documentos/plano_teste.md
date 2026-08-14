# Plano de Teste

## 1. Identificação

- Sistema: Sistema de Matrículas em Cursos
- Versão: 1.0
- Turma: 3° B
- Integrantes: Carol
- Data: 14/08/2026
- Responsável pelo documento: Carol

## 2. Objetivo

Realizar testes no Sistema de Matrículas em Cursos para verificar se o sistema funciona conforme os requisitos estabelecidos.

## 3. Escopo

Serão testados o cálculo do valor final da matrícula, descontos, parcelamentos, validações dos dados, geração do resumo e cálculo do valor das parcelas.

## 4. Fora do escopo

Funcionalidades que não fazem parte do Sistema de Matrículas em Cursos fornecido na atividade.

## 5. Requisitos

- Nome do estudante é obrigatório.
- A idade mínima é 14 anos.
- O nome do curso é obrigatório.
- O valor do curso deve ser maior que zero.
- A forma de pagamento deve ser Pix, cartão ou boleto.
- A quantidade de parcelas deve estar entre 1 e 6.
- Pix não pode ser parcelado.
- Boleto não pode ser parcelado.
- Pix concede 10% de desconto.
- Bolsista recebe 5% de desconto.
- O desconto máximo é 15%.
- Acima de 3 parcelas há acréscimo de 4%.
- O sistema calcula o valor da parcela.
- O sistema gera o resumo da matrícula.

## 6. Tipos de teste

### Teste unitário
Será utilizado para verificar métodos específicos da classe Matricula.

### Teste funcional
Será utilizado para verificar se as funcionalidades funcionam conforme os requisitos.

### Teste de caixa preta
Será utilizado para verificar os resultados obtidos a partir dos dados de entrada.

### Teste de caixa branca
Será utilizado para verificar as decisões presentes no código.

### Teste de sistema
Será utilizado para verificar o funcionamento do sistema durante sua execução.

### Teste de regressão
Será utilizado após correções para verificar se outras funcionalidades continuam funcionando.

### Reteste
Será utilizado para verificar novamente um caso que tenha apresentado defeito após sua correção.

## 7. Ambiente

- Sistema operacional: [seu sistema operacional]
- Dart: [resultado de dart --version]
- Visual Studio Code
- Pacote de teste: test
- Versão do projeto: 1.0
- Computador utilizado: [seu computador]

## 8. Dados de teste

Serão utilizados dados válidos, inválidos e de limite, incluindo idade 13 e 14 anos, valores zero e negativos, parcelas de 3, 4, 6 e 7, além das formas de pagamento Pix, cartão e boleto.

## 9. Critérios de entrada

- Projeto criado.
- Código disponível para execução.
- Pacote de testes instalado.
- Casos de teste definidos.

## 10. Critérios de saída

- Casos de teste executados.
- Resultados registrados.
- Evidências coletadas.
- Defeitos registrados quando encontrados.

## 11. Critérios de suspensão

Os testes serão suspensos caso exista uma situação que impeça a continuação da execução dos testes.

## 12. Critérios de retomada

Os testes poderão ser retomados quando a situação que causou a suspensão for resolvida.

## 13. Riscos

- Erros no código podem impedir a execução dos testes.
- Dados de entrada incorretos podem afetar os resultados.
- Problemas no ambiente podem impedir a execução.
- Evidências podem não ser registradas corretamente.


## 14. Entregáveis

- lib/matricula.dart
- bin/sistema_matriculas.dart
- test/matricula_test.dart
- documentos/plano_teste.md
- documentos/casos_teste.md
- documentos/registro_execucao.md
- documentos/relatorio_defeitos.md
- documentos/matriz_rastreabilidade.md
- documentos/relatorio_final.md
- documentos/evidencias/