---
title: "Conceitos de IA na era atual"
date: 2026-12-25
description: "Página de entrada: como os conceitos se encaixam para dar autonomia a quem precisa dos dados"
tags: ["ia", "dados"]
---

**Em uma frase:** a IA pode dar autonomia a quem precisa dos dados, desde que tenha a informação certa, a regra oficial e um jeito de conferir se acerta.

#### Como os conceitos se encaixam

**Como a IA responde**

- **[Modelo de linguagem](modelo-de-linguagem.md):** escreve o mais provável, e o mais provável nem sempre é o certo.
- **[Contexto](contexto.md):** é tudo o que ele tem à vista para responder. O que falta, ele supõe.
- **[Memória](memoria.md):** guarda o que vale reaproveitar e devolve ao contexto quando é útil.

**Como a IA age**

- **[Ferramentas](ferramentas.md):** permitem consultar e fazer, em vez de só escrever.
- **[MCP](mcp.md):** padroniza a ligação entre as aplicações de IA e essas ferramentas.
- **[Skill](skill.md):** guarda o modo de fazer uma tarefa, para não explicar tudo de novo.
- **[Agente](agente.md):** recebe um objetivo e decide os passos, usando as ferramentas.
- **[Idempotência](idempotencia.md):** permite repetir um passo sem causar estrago.

**Como confiar no resultado**

- **[Dicionário de dados](dicionario-de-dados.md):** diz o que cada campo significa, para a IA não adivinhar pelo nome.
- **[Camada semântica](camada-semantica.md):** calcula a regra oficial de cada número em um só lugar.
- **[Linhagem de dados](linhagem-de-dados.md):** mostra de onde o dado veio e o que depende dele.
- **[Qualidade de dados](qualidade-de-dados.md):** confere, a cada carga, se o dado serve para o uso.
- **[Avaliação](avaliacao.md):** mede o quanto a IA acerta, antes de liberar e durante o uso.

#### Um pedido, do começo ao fim

Um usuário pergunta: "qual foi a produtividade do setor em outubro?"

- O **modelo** interpreta a pergunta, com o que está no **contexto** e o que veio da **memória**.
- Como **agente**, decide consultar os dados e usa uma **ferramenta** para isso.
- A consulta vai à **camada semântica**, que devolve o número pela regra oficial.
- A resposta mostra a regra usada, e o registro fica para a **avaliação**.
- Se a consulta falhar, pode ser repetida. Se o pedido fosse gravar algo, a **idempotência** evitaria o registro em dobro.

#### Por onde começar

- **Para entender a IA:** Modelo de linguagem e Contexto.
- **Para resolver valores diferentes entre relatórios:** Camada semântica.
- **Para liberar o uso a outras pessoas:** Avaliação.
