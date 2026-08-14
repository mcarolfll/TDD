# Casos de Teste

| ID | Requisito | Cenário | Pré-condição | Dados de entrada | Procedimento | Resultado esperado | Tipo | Prioridade |
|---|---|---|---|---|---|---|---|---|
| CT001 | Nome obrigatório | Nome vazio | Sistema disponível | Nome vazio | Executar matrícula | Rejeitar nome vazio | Unitário | Alta |
| CT006 | Desconto Pix | Pagamento Pix | Dados válidos | Curso R$ 600, Pix | Calcular valor | R$ 540,00 | Funcional | Alta |
| CT007 | Desconto bolsista | Estudante bolsista | Dados válidos | R$ 600, bolsista | Calcular valor | R$ 570,00 | Funcional | Alta |
| CT008 | Desconto acumulado | Pix + bolsista | Dados válidos | R$ 600, Pix, bolsista | Calcular valor | R$ 510,00 | Funcional | Alta |
| CT009 | Parcelamento | Cartão em 3 parcelas | Dados válidos | 3 parcelas | Calcular valor | R$ 600,00 | Funcional | Média |
| CT010 | Parcelamento | Cartão em 4 parcelas | Dados válidos | 4 parcelas | Calcular valor | R$ 624,00 | Funcional | Alta |
| CT011 | Parcelamento | Cartão em 6 parcelas | Dados válidos | 6 parcelas | Calcular valor | R$ 624,00 | Funcional | Alta |
| CT012 | Limite superior | Cartão em 7 parcelas | Dados válidos | 7 parcelas | Calcular valor | Rejeitar | Unitário | Alta |
| CT013 | Nome obrigatório | Nome vazio | Sistema disponível | Nome vazio | Calcular | Rejeitar | Unitário | Alta |
| CT014 | Curso obrigatório | Curso vazio | Sistema disponível | Curso vazio | Calcular | Rejeitar | Unitário | Alta |
| CT015 | Idade mínima | Idade 13 | Sistema disponível | 13 anos | Calcular | Rejeitar | Unitário | Alta |
| CT016 | Idade mínima | Idade 14 | Sistema disponível | 14 anos | Calcular | Aceitar | Unitário | Alta |
| CT017 | Valor válido | Valor zero | Sistema disponível | R$ 0 | Calcular | Rejeitar | Unitário | Alta |
| CT018 | Valor válido | Valor negativo | Sistema disponível | R$ -100 | Calcular | Rejeitar | Unitário | Alta |
| CT019 | Forma de pagamento | Forma inexistente | Sistema disponível | Dinheiro | Calcular | Rejeitar | Unitário | Alta |
| CT020 | Pix | Pix parcelado | Dados válidos | Pix + 2 parcelas | Calcular | Rejeitar | Funcional | Alta |
| CT021 | Boleto | Boleto parcelado | Dados válidos | Boleto + 2 parcelas | Calcular | Rejeitar | Funcional | Alta |
| CT022 | Arredondamento | Verificação do arredondamento | Dados válidos | Dados do caso | Calcular | Valor com duas casas | Unitário | Média |
| CT023 | Resumo | Geração do resumo | Dados válidos | Matrícula válida | Gerar resumo | Resumo correto | Funcional | Média |
| CT024 | Parcela | Cálculo da parcela | Dados válidos | R$ 600 em 4 parcelas | Calcular parcela | R$ 156,00 | Funcional | Alta |