# Controle Financeiro Pessoal e Fluxo de Caixa (SQL / MySQL)

Projeto de modelagem e análise de dados em **MySQL** desenvolvido para gerenciar contas financeiras, categorias de movimentação e fluxo de caixa pessoal. 

Este é o **Projeto #1 (Versão 1.0)** da minha trilha de evolução em Banco de Dados e Análise de Negócios.

---

## Objetivo do Projeto
Substituir controles manuais soltos por um banco de dados relacional estruturado, garantindo integridade nas movimentações e gerando relatórios rápidos para responder perguntas reais do dia a dia:
- Qual é o saldo atualizado de cada conta bancária ou carteira?
- Para quais categorias está indo a maior parte das despesas?
- Qual é o balanço líquido entre receitas e despesas já pagas?
- Quais contas ainda estão pendentes de pagamento?

---

## Estrutura do Banco de Dados (Modelagem)
O banco `controle_financeiro` é composto por **3 tabelas relacionais**:

1. **`contas`**: Armazena as carteiras, contas correntes, investimentos e cartões, junto com o saldo inicial.
2. **`categorias`**: Classifica os lançamentos entre `Receita` e `Despesa` (evitando duplicidades com `UNIQUE`).
3. **`lancamentos`**: Tabela fato que registra todas as movimentações, conectada às tabelas `contas` e `categorias` por meio de Chaves Estrangeiras (`FOREIGN KEY`) e validada com `CHECK (valor > 0)`.

---

## Organização dos Arquivos
- **`01_ddl_estrutura.sql`**: Criação do banco de dados, tabelas, restrições (`NOT NULL`, `UNIQUE`, `CHECK`, `ENUM`) e relacionamentos (`FOREIGN KEY`).
- **`02_dml_dados_iniciais.sql`**: Carga inicial (*seed*) com contas, categorias e lançamentos de exemplo para testes.
- **`03_dql_relatorios.sql`**: Consultas analíticas utilizando `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `SUM`, `COALESCE` e `CASE WHEN`.

---

## Como Executar o Projeto
1. Abra o **MySQL Workbench** (ou outro cliente MySQL de sua preferência).
2. Execute o arquivo `01_ddl_estrutura.sql` para criar o banco e as tabelas.
3. Execute o arquivo `02_dml_dados_iniciais.sql` para inserir os dados de exemplo.
4. Execute as consultas do arquivo `03_dql_relatorios.sql` para visualizar os indicadores financeiros.

---

## Roadmap (Próximas Evoluções Planejadas)
- [x] **v1.0**: Modelagem relacional básica (3 tabelas) e relatórios de fluxo de caixa.
- [ ] **v2.0**: Criação de `Views` para relatórios recorrentes e controle de metas mensais por categoria.
- [ ] **v3.0**: Automação de atualização de saldo via `Triggers` e conexão com painel visual (Power BI / Python).
