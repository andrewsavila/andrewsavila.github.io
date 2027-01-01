---
title: "Camada semântica"
date: 2026-12-25
description: "A regra de cada número definida e calculada em um só lugar, para todos os relatórios e para a IA"
tags: ["ia", "dados"]
---

**Em uma frase:** camada semântica é o lugar único onde a regra de cada número é definida e calculada, e de onde todos os relatórios leem.

#### O que preciso lembrar

- O dicionário explica os campos. A camada semântica define a regra que os combina e a executa.
- Modelo semântico é a definição escrita. Camada semântica é essa definição em uso, respondendo às consultas. Muita gente usa os dois termos como sinônimos.
- Se cada relatório implementa a regra por conta própria, os valores podem voltar a divergir, mesmo com um bom dicionário.
- A regra única não aparece pronta: nasce do confronto entre os valores e as regras assumidas em cada relatório, até convergirem.
- Mesma regra não basta: período, filtros e atualização dos dados também precisam ser os mesmos.

#### No dia a dia

- **Para chegar à regra única:** comparar os relatórios, listar o que cada um assume, decidir qual regra vale e registrar a decisão.
- **Para não divergir de novo:** implementar a regra uma vez e fazer os relatórios lerem dela, sem refazer o cálculo.
- A IA ajuda no confronto: lê as duas implementações e aponta as diferenças. Qual regra vale é decisão de quem responde pelo número.
- **Para dar autonomia aos usuários:** consultando a camada semântica, a IA usa a regra oficial já validada. Direto nas tabelas, ela precisa deduzir a regra, e a mesma pergunta pode ter respostas diferentes.

**Um exemplo:** dois relatórios mostram produtividades diferentes para a mesma pessoa, porque só um deles conta as horas de treinamento. Ajustar os dois resolve hoje. Se a regra mudar e só um for atualizado, a diferença volta. Com a produtividade calculada em um só lugar, a mudança chega aos dois.

#### Como é um modelo semântico

Exemplo ilustrativo; o formato muda conforme a ferramenta.

```yaml
entidade: vendas
tabela: fato_venda            # uma linha por item vendido

relacoes:                     # como as tabelas se ligam
  - com: dim_cliente
    por: id_cliente

dimensoes:                    # por onde posso analisar
  - nome: uf_cliente
    expressao: dim_cliente.uf

metricas:                     # o que posso medir
  - nome: receita_liquida
    descricao: Vendas menos descontos, sem canceladas
    expressao: sum(vl_bruto - coalesce(vl_desconto, 0))
    filtro: status <> 'CANCELADA'
```

Quem pede "receita líquida por UF" não reescreve a regra: a ferramenta monta a consulta com a ligação, o cálculo e o filtro.

#### Ligações

- *depende de* → **[Dicionário de dados](dicionario-de-dados.md):** explica os campos que a regra combina.
- *permite* → **[Agente](agente.md):** responder perguntas sobre dados com a regra oficial.
- *aparece também em* → **[Contexto](contexto.md):** a regra oficial é uma das informações que a IA precisa ter à vista.
- *aparece também em* → **[Memória](memoria.md):** a memória anota a regra, e a camada é a fonte para conferir.
- *aparece também em* → **[Avaliação](avaliacao.md):** confere se a camada calcula certo e se a IA a usa bem.
- *aparece também em* → **[Linhagem de dados](linhagem-de-dados.md):** mostra o que chega à camada e quais relatórios dependem dela.
- *depende de* → **[Qualidade de dados](qualidade-de-dados.md):** a regra certa sobre um dado ruim dá um número errado.
