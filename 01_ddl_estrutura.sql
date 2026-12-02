# ==============================================================================
# PROJETO 01: CONTROLE FINANCEIRO PESSOAL E FLUXO DE CAIXA
# ARQUIVO 01: CRIAÇÃO DO BANCO DE DADOS E DAS TABELAS
# ==============================================================================

# Cria o banco de dados apenas se ele ainda não existir
CREATE DATABASE IF NOT EXISTS controle_financeiro
# Define o padrão de caracteres para aceitar acentos e ç corretamente
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

# Seleciona o banco criado para que as tabelas sejam criadas dentro dele
USE controle_financeiro;


# ------------------------------------------------------------------------------
# TABELA 1: CONTAS (Onde o dinheiro fica guardado ou de onde ele sai)
# ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS contas (
    # Número identificador único de cada conta, gerado automaticamente (1, 2, 3...)
    id_conta INT AUTO_INCREMENT PRIMARY KEY,
    # Nome da conta (ex: Nubank, Carteira) - obrigatório preencher (NOT NULL)
    nome_conta VARCHAR(50) NOT NULL,
    # Aceita apenas uma dessas 4 opções fixas, evitando erros de digitação
    tipo_conta ENUM('Conta Corrente', 'Carteira', 'Investimentos', 'Cartão de Crédito') NOT NULL,
    # Valor inicial na conta com 2 casas decimais; se não informar, começa com 0.00
    saldo_inicial DECIMAL(10, 2) NOT NULL DEFAULT 0.00
);


# ------------------------------------------------------------------------------
# TABELA 2: CATEGORIAS (Classifica se a movimentação é entrada ou saída)
# ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS categorias (
    # Número identificador único de cada categoria, gerado automaticamente
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    # Nome da categoria (ex: Salário, Alimentação) - obrigatório e não pode repetir (UNIQUE)
    nome_categoria VARCHAR(50) NOT NULL UNIQUE,
    # Define se a categoria soma ('Receita') ou subtrai ('Despesa') no caixa
    tipo_movimento ENUM('Receita', 'Despesa') NOT NULL
);


# ------------------------------------------------------------------------------
# TABELA 3: LANÇAMENTOS (Registra todas as entradas e saídas de dinheiro)
# ------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS lancamentos (
    # Número identificador único de cada movimentação, gerado automaticamente
    id_lancamento INT AUTO_INCREMENT PRIMARY KEY,
    # Texto curto explicando o que foi pago ou recebido (ex: Supermercado)
    descricao VARCHAR(100) NOT NULL,
    # Valor em dinheiro (ex: 150.50); o CHECK bloqueia valores zero ou negativos
    valor DECIMAL(10, 2) NOT NULL CHECK (valor > 0),
    # Data em que a movimentação aconteceu no formato Ano-Mês-Dia (YYYY-MM-DD)
    data_lancamento DATE NOT NULL,
    # Indica se já foi pago ou ainda está em aberto; se não informar, assume 'Pago'
    status_pagamento ENUM('Pago', 'Pendente') NOT NULL DEFAULT 'Pago',
    # Guarda o número da conta usada (será ligada à tabela 'contas' abaixo)
    id_conta INT NOT NULL,
    # Guarda o número da categoria usada (será ligada à tabela 'categorias' abaixo)
    id_categoria INT NOT NULL,
    
    # Chave Estrangeira: impede lançar uma movimentação em uma conta que não existe
    CONSTRAINT fk_lancamento_conta FOREIGN KEY (id_conta) REFERENCES contas(id_conta),
    # Chave Estrangeira: impede lançar uma movimentação em uma categoria que não existe
    CONSTRAINT fk_lancamento_categoria FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);
