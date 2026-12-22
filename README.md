# EcoBalance

API REST que transforma consumo de energia em pontos, desafios e ranking, para tornar a economia mais visível no dia a dia.

![Respostas reais da API: desafio concluído, repetição bloqueada e ranking atualizado](docs/api.png)

**Tecnologias:** Node.js, Express, MySQL e React.

## Destaques

- **Transação no banco:** concluir um desafio registra a conclusão, soma os pontos e grava o histórico. Se uma etapa falha, nada é salvo.
- **Regra protegida:** um usuário não pontua duas vezes no mesmo desafio. A API responde `409`, e uma chave única no banco reforça a regra.
- **Consultas parametrizadas:** os valores nunca são concatenados no SQL.
- **Histórico de pontos:** cada pontuação fica registrada com o motivo.

## Modelo de dados

```mermaid
erDiagram
    users ||--o{ consumption : registra
    users ||--o{ points_history : recebe
    users ||--o{ user_challenges : conclui
    challenges ||--o{ user_challenges : faz_parte
```

## Endpoints

| Método | Rota | O que faz |
| --- | --- | --- |
| `GET` | `/api/consumption` | Lista o consumo por usuário e data |
| `GET` | `/api/leaderboard` | Mostra o ranking por pontos |
| `POST` | `/api/points` | Adiciona pontos e registra o motivo |
| `POST` | `/api/challenges/:challengeId/complete` | Conclui um desafio e soma a recompensa |

## Como executar

Você precisa do Node.js e do MySQL 8.

```bash
git clone https://github.com/devjorgeee/ecobalance.git
cd ecobalance/backend
npm install
mysql -u seu_usuario -p < schema.sql
```

Crie o arquivo `backend/.env`:

```env
DB_HOST=localhost
DB_USER=seu_usuario
DB_PASSWORD=sua_senha
DB_NAME=ecobalance
```

Inicie a API em `http://localhost:3000`:

```bash
node src/server.js
```

Para abrir a interface web, em outro terminal:

```bash
cd ecobalance/frontend
npm install
npm run dev
```

## Status

- [x] API de consumo, pontos, desafios e ranking
- [x] Interface web com o ranking
- [ ] Cadastro de consumo pela API
- [ ] Testes automatizados
- [ ] Autenticação de usuários
- [ ] Telas do aplicativo mobile (só a base em Expo está criada)

## Autor

Jorge Lucas Cruz · [LinkedIn](https://www.linkedin.com/in/jorgelucas22/) · [Portfólio](https://jorge-portfolio-six.vercel.app) · [GitHub](https://github.com/devjorgeee)
