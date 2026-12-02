# Seleciona o banco de dados do projeto
USE controle_financeiro;

# 1. EXTRATO COMPLETO: Mostra todos os lançamentos cruzando o nome da conta e da categoria
SELECT 
    l.data_lancamento AS data,
    l.descricao,
    c.nome_categoria AS categoria,
    c.tipo_movimento AS tipo,
    ct.nome_conta AS conta,
    l.valor,
    l.status_pagamento AS status
FROM lancamentos AS l
INNER JOIN categorias AS c ON l.id_categoria = c.id_categoria
INNER JOIN contas AS ct ON l.id_conta = ct.id_conta
ORDER BY l.data_lancamento DESC;

# 2. TOTAL GASTO POR CATEGORIA: Soma apenas as despesas já pagas e ordena do maior gasto para o menor
SELECT 
    c.nome_categoria AS categoria,
    COUNT(l.id_lancamento) AS qtd_lancamentos,
    SUM(l.valor) AS total_gasto
FROM lancamentos AS l
INNER JOIN categorias AS c ON l.id_categoria = c.id_categoria
WHERE c.tipo_movimento = 'Despesa' AND l.status_pagamento = 'Pago'
GROUP BY c.nome_categoria
ORDER BY total_gasto DESC;

# 3. BALANÇO GERAL (RECEITAS X DESPESAS): Compara tudo que entrou contra tudo que saiu (já pago)
SELECT 
    c.tipo_movimento AS tipo,
    SUM(l.valor) AS valor_total
FROM lancamentos AS l
INNER JOIN categorias AS c ON l.id_categoria = c.id_categoria
WHERE l.status_pagamento = 'Pago'
GROUP BY c.tipo_movimento;

# 4. CONTAS A PAGAR (PENDENTES): Lista o que ainda está em aberto para evitar atrasos
SELECT 
    l.data_lancamento AS vencimento,
    l.descricao,
    ct.nome_conta AS conta,
    l.valor
FROM lancamentos AS l
INNER JOIN contas AS ct ON l.id_conta = ct.id_conta
WHERE l.status_pagamento = 'Pendente'
ORDER BY l.data_lancamento ASC;

# 5. SALDO ATUAL DE CADA CONTA: Soma o saldo inicial com as entradas e subtrai as saídas pagas
SELECT 
    ct.nome_conta AS conta,
    ct.saldo_inicial,
    COALESCE(SUM(
        CASE 
            WHEN c.tipo_movimento = 'Receita' AND l.status_pagamento = 'Pago' THEN l.valor
            WHEN c.tipo_movimento = 'Despesa' AND l.status_pagamento = 'Pago' THEN -l.valor
            ELSE 0
        END
    ), 0) AS movimentacao_liquida,
    ct.saldo_inicial + COALESCE(SUM(
        CASE 
            WHEN c.tipo_movimento = 'Receita' AND l.status_pagamento = 'Pago' THEN l.valor
            WHEN c.tipo_movimento = 'Despesa' AND l.status_pagamento = 'Pago' THEN -l.valor
            ELSE 0
        END
    ), 0) AS saldo_atual
FROM contas AS ct
LEFT JOIN lancamentos AS l ON ct.id_conta = l.id_conta
LEFT JOIN categorias AS c ON l.id_categoria = c.id_categoria
GROUP BY ct.id_conta, ct.nome_conta, ct.saldo_inicial;
