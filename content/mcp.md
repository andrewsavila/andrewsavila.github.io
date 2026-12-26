---
title: "MCP"
date: 2026-12-26
description: "Um padrão para ligar aplicações de IA a ferramentas e dados, sem uma integração para cada par"
tags: ["ia", "dados"]
---

**Em uma frase:** MCP (Model Context Protocol) é um padrão aberto para ligar aplicações de IA a ferramentas e fontes de dados.

**Ou seja:** a aplicação de IA chega à ferramenta ou à fonte de dados por meio de um intermediário, o servidor MCP.

#### MCP e servidor MCP

- **MCP** é a língua: o padrão que define como a aplicação e o servidor conversam. Não é um programa.
- **Servidor MCP** é um programa que fala essa língua. Ele oferece ferramentas, conteúdos e pedidos prontos a quem tem acesso a ele.

```
Aplicação de IA  ──(MCP)──►  Servidor MCP  ──(SQL, API...)──►  Fonte de dados
```

Um servidor MCP do dicionário de dados, por exemplo, poderia oferecer duas ferramentas: "buscar campo" e "listar tabelas". A aplicação se conecta, recebe a lista do que existe, e o modelo escolhe qual pedir. O servidor executa e devolve o resultado.

#### O que um servidor MCP pode oferecer

- **Ferramenta:** uma ação que o servidor executa, em geral a pedido do modelo. Exemplo: consultar o total de vendas de ontem.
- **Recurso:** um conteúdo para ler, com um endereço, que a aplicação ou o usuário anexa à conversa. Exemplo: a descrição dos campos de uma tabela.
- **Modelo de instrução** (*prompt*): um pedido pronto, com lacunas, que o usuário escolhe e preenche. Exemplo: "investigar por que o relatório X e o relatório Y divergem".

O resultado de um `SELECT` também é conteúdo e entra no contexto. A diferença é o caminho: na ferramenta, o servidor executa algo com os parâmetros pedidos; no recurso, lê o que está em um endereço.

Nem toda aplicação suporta os três. Ferramenta é o mais comum, então o essencial deve existir também como ferramenta.

**Os três juntos:** dois relatórios divergem. O modelo de instrução traz o roteiro da investigação. Um recurso mostra o caminho dos dados: do banco de produção ao Delta Lake, e dele ao Power BI. As ferramentas consultam o valor em cada etapa, até achar onde ele muda.

#### O que preciso lembrar

- Sem um padrão, cada aplicação precisa da sua própria integração com cada fonte. Com ele, a fonte ganha um servidor MCP, e as aplicações que suportam o padrão podem usá-lo.
- Quem se conecta é a aplicação de IA, não o modelo. Ela mostra ao modelo o que está disponível.
- Uma aplicação pode usar vários servidores ao mesmo tempo.
- O MCP padroniza a conexão, não a qualidade: um dicionário ruim continua ruim, só que acessível a mais IAs.
- Estar conectado não garante que a IA use a fonte certa.

#### No dia a dia

- **Dicionário de dados:** oferecer a leitura, como buscar a descrição de um campo.
- **Camada semântica:** oferecer a consulta da métrica pronta. Se a IA receber só a definição, volta a escrever o cálculo por conta própria.
- **Memória:** só vale um servidor se a mesma memória for usada em várias aplicações.
- **Permissões:** decidir o que cada servidor pode ler ou alterar, e em nome de quem.

**Um exemplo:** a IA tem acesso ao dicionário, à camada semântica e a uma ferramenta que executa SQL direto nas tabelas. Alguém pede a receita líquida de outubro, e ela pega o atalho: monta o SQL por dedução e ignora a regra oficial. Para evitar isso:

- **Orientar:** uma instrução, que pode ser uma [skill](skill.md), diz para buscar primeiro a métrica oficial e avisar quando ela não existir.
- **Limitar:** onde só vale o número oficial, não oferecer o SQL direto. A instrução reduz o atalho; a falta de acesso o impede.
- **Mostrar:** a resposta diz de onde veio o número.

#### Ligações

- *depende de* → **[Ferramentas](ferramentas.md):** o MCP é um jeito padronizado de oferecê-las.
- *permite* → **[Agente](agente.md):** alcançar várias fontes e combinar o que encontrou.
- *aparece também em* → **[Dicionário de dados](dicionario-de-dados.md):** uma das fontes que o MCP pode oferecer.
- *aparece também em* → **[Camada semântica](camada-semantica.md):** entrega à IA o número pela regra oficial.
- *aparece também em* → **[Avaliação](avaliacao.md):** confere se a IA usou a fonte certa.
