---
Title: Camada semântica
Date: 2026-12-25
Category: Conceitos
Tags: ia, dados
Slug: camada-semantica
Authors: Andre Souza
Summary: A regra de cada número definida e calculada em um só lugar, para todos os relatórios e para a IA
---

**Em uma frase:** camada semântica é o lugar único onde a regra de cada número é definida e calculada, e de onde todos os relatórios leem.

#### O que preciso lembrar

- O dicionário explica a regra. A camada semântica também a executa.
- Se cada relatório implementa a regra por conta própria, os valores podem voltar a divergir, mesmo com um bom dicionário.
- A regra única não aparece pronta: nasce do confronto entre os valores e as regras assumidas em cada relatório, até convergirem.
- Mesma regra não basta: período, filtros e atualização dos dados também precisam ser os mesmos.

#### No dia a dia

- **Para chegar à regra única:** comparar os relatórios, listar o que cada um assume, decidir qual regra vale e registrar a decisão.
- **Para não divergir de novo:** implementar a regra uma vez e fazer os relatórios lerem dela, sem refazer o cálculo.
- A IA ajuda no confronto: lê as duas implementações e aponta as diferenças. Qual regra vale é decisão de quem responde pelo número.
- **Para dar autonomia aos usuários:** consultando a camada semântica, a IA usa a regra oficial já validada. Direto nas tabelas, ela precisa deduzir a regra, e a mesma pergunta pode ter respostas diferentes.

**Um exemplo:** dois relatórios mostram produtividades diferentes para a mesma pessoa, porque só um deles conta as horas de treinamento. Ajustar os dois resolve hoje. Se a regra mudar e só um for atualizado, a diferença volta. Com a produtividade calculada em um só lugar, a mudança chega aos dois.

#### Ligações

- *depende de* → **Dicionário de dados:** descreve em palavras a regra que a camada executa.
- *permite* → **[Agente]({filename}agente.md):** responder perguntas sobre dados com a regra oficial.
- *aparece também em* → **[Contexto]({filename}contexto.md):** a regra oficial é uma das informações que a IA precisa ter à vista.
- *aparece também em* → **[Memória]({filename}memoria.md):** a memória anota a regra, e a camada é a fonte para conferir.
- *aparece também em* → **[Avaliação]({filename}avaliacao.md):** confere se a camada calcula certo e se a IA a usa bem.
