---
title: "Dicionário de dados"
date: 2026-12-26
description: "O que cada campo significa, para pessoas e IA não precisarem adivinhar pelo nome"
tags: ["ia", "dados"]
---

**Em uma frase:** dicionário de dados é o lugar que diz o que cada campo significa, além do que o nome e o tipo mostram.

#### O que preciso lembrar

- O dicionário descreve o que existe. O modelo semântico define o que se calcula a partir do que existe.
- O dicionário é lido e interpretado. Se a regra mudar nele, os relatórios não mudam junto.
- Quando a descrição de um campo começa a explicar outros campos, a regra provavelmente está no lugar errado.
- Sem dicionário, a IA deduz o significado pelo nome da coluna, e pode deduzir errado.

#### No dia a dia

- **Escrever para cada campo:** significado, tipo, unidade, valores possíveis, se aceita nulo e o que o nulo quer dizer.
- **Regra de um campo só:** fica no dicionário.
- **Regra que combina campos, linhas ou tabelas:** fica no modelo semântico. No dicionário, basta citar onde o campo é usado.
- **Se o resultado da regra virar uma coluna na tabela:** a coluna nova também entra no dicionário.

**Um exemplo:** "cliente ativo é quem comprou nos últimos 90 dias e não tem cadastro bloqueado". A regra fica no modelo semântico. O dicionário descreve os campos que ela usa: o cliente, a data da compra e o indicador de cadastro bloqueado.

**Só com o dicionário, a IA acerta?** Alguém pergunta "quantos clientes ativos temos?". Se houver um campo que indique cliente ativo, bem descrito e correto, ela tende a acertar. Se "ativo" depender de uma regra, como um período sem compras, o dicionário não a traz e a IA precisa supor. O risco é o número vir com aparência de certo. Sem a regra, ela deve perguntar ou dizer o que considerou.

#### Ligações

- *permite* → **[Camada semântica](camada-semantica.md):** escrever a regra sabendo o que cada campo significa.
- *aparece também em* → **[Contexto](contexto.md):** é uma das informações que a IA precisa ter à vista.
- *aparece também em* → **[Ferramentas](ferramentas.md):** a IA pode consultá-lo antes de escrever a consulta.
- *aparece também em* → **[Memória](memoria.md):** o aprendizado que serve para todos vai para o dicionário.
- *aparece também em* → **[Linhagem de dados](linhagem-de-dados.md):** mostra de onde o campo veio e quem o usa.
- *permite* → **[Qualidade de dados](qualidade-de-dados.md):** os valores possíveis de cada campo viram testes.
