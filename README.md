# Sales Analytics

Banco de dados em MySQL que simula um e-commerce, com 15 consultas que respondem a perguntas de negócio.

![Diagrama do banco de dados](docs/diagrama_er.png)

**Tecnologias:** MySQL 8, SQL e MySQL Workbench.

## Destaques

- **Volume:** 100 clientes, 50 produtos, 15 funcionários, 500 pedidos e 1.165 itens, todos fictícios
- **Integridade:** chaves estrangeiras e regras `CHECK` nas tabelas
- **Consistência:** um script confere se o total de cada pedido bate com itens, desconto e frete
- **Análises:** produtos mais vendidos, ticket médio, faturamento, cancelamentos e retenção de clientes

## Resultados

Considerando os pedidos não cancelados, o faturamento é de **R$ 1.318.518,34**, com ticket médio de **R$ 2.729,85**.

**Vendedores com maior faturamento**

| Vendedor | Pedidos | Faturamento |
| --- | ---: | ---: |
| Juliana Costa | 41 | R$ 119.795,88 |
| Fernando Oliveira | 31 | R$ 117.612,72 |
| Patrícia Fernandes | 41 | R$ 114.209,09 |

**Faturamento por categoria**

![Faturamento por categoria](docs/faturamento_categoria.png)

**Produtos mais vendidos**

![Produtos mais vendidos](docs/top_produtos.png)

## Exemplo de consulta

```sql
SELECT
    p.categoria,
    SUM(ip.quantidade) AS unidades_vendidas,
    ROUND(SUM(ip.quantidade * ip.preco_unitario), 2) AS faturamento
FROM itens_pedido ip
JOIN produtos p ON p.id_produto = ip.id_produto
JOIN pedidos pe ON pe.id_pedido = ip.id_pedido
WHERE pe.status <> 'Cancelado'
GROUP BY p.categoria
ORDER BY faturamento DESC;
```

Veja todas em [`08_consultas_analiticas.sql`](08_consultas_analiticas.sql).

## Como executar

> O primeiro script apaga e recria o banco `sales_analytics`.

```bash
git clone https://github.com/devjorgeee/sales-analytics.git
cd sales-analytics
mysql -u seu_usuario -p < 00_reset_completo.sql
mysql -u seu_usuario -p < 03_insert_clientes.sql
mysql -u seu_usuario -p < 04_insert_produtos.sql
mysql -u seu_usuario -p < 05_insert_funcionarios.sql
mysql -u seu_usuario -p < 06_insert_pedidos.sql
mysql -u seu_usuario -p < 07_insert_itens_pedido.sql
```

Para conferir os totais, rode o script abaixo. Ele não deve retornar nenhuma linha.

```bash
mysql -u seu_usuario -p < 09_verificacao_consistencia.sql
```

## Próximos passos

- [ ] Dashboard no Power BI

## Autor

Jorge Lucas Cruz · [LinkedIn](https://www.linkedin.com/in/jorgelucas22/) · [Portfólio](https://jorge-portfolio-six.vercel.app) · [GitHub](https://github.com/devjorgeee)
