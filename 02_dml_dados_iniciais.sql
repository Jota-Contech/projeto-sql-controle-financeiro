# Seleciona o banco de dados onde vamos inserir os registros
USE controle_financeiro;

# Insere as 4 contas iniciais na tabela contas (o id_conta é gerado sozinho: 1, 2, 3 e 4)
INSERT INTO contas (nome_conta, tipo_conta, saldo_inicial) VALUES
('Nubank', 'Conta Corrente', 1500.00),
('Carteira Física', 'Carteira', 200.00),
('Inter Invest', 'Investimentos', 3000.00),
('Cartão Nubank', 'Cartão de Crédito', 0.00);

# Insere as 7 categorias de entrada e saída na tabela categorias (o id_categoria vai de 1 a 7)
INSERT INTO categorias (nome_categoria, tipo_movimento) VALUES
('Salário', 'Receita'),
('Freelance / Extra', 'Receita'),
('Alimentação', 'Despesa'),
('Transporte', 'Despesa'),
('Educação e Cursos', 'Despesa'),
('Lazer', 'Despesa'),
('Contas Fixas', 'Despesa');

# Insere 10 lançamentos ligando cada um ao número da conta (id_conta) e da categoria (id_categoria)
INSERT INTO lancamentos (descricao, valor, data_lancamento, status_pagamento, id_conta, id_categoria) VALUES
('Salário Mensal', 3200.00, '2026-11-05', 'Pago', 1, 1),
('Supermercado do Mês', 650.00, '2026-11-07', 'Pago', 1, 3),
('Conta de Internet e Celular', 140.00, '2026-11-10', 'Pago', 1, 7),
('Recarga Cartão Transporte', 120.00, '2026-11-12', 'Pago', 2, 4),
('Projeto SQL Freelance', 450.00, '2026-11-15', 'Pago', 1, 2),
('Livro Banco de Dados', 89.90, '2026-11-18', 'Pago', 4, 5),
('Jantar Fim de Semana', 110.00, '2026-11-21', 'Pago', 4, 6),
('Almoço Executivo', 35.00, '2026-11-24', 'Pago', 2, 3),
('Aporte Reserva de Emergência', 500.00, '2026-11-25', 'Pago', 3, 1),
('Fatura Energia Elétrica', 180.00, '2026-11-28', 'Pendente', 1, 7);
