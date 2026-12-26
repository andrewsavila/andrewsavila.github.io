---
title: "Ferramentas"
date: 2026-12-19
description: "Como a IA conhece e age fora do texto, e por que o limite de verdade está na permissão"
tags: ["ia"]
---

**Em uma frase:** ferramenta é o que permite à IA conhecer e agir fora do texto: ela escreve um pedido, um programa executa e o resultado volta para o contexto.

#### O que preciso lembrar

- O modelo não executa nada. Ele pede, e quem executa é o programa em volta dele.
- Ferramenta serve para duas coisas: conhecer, como ler o dicionário de dados, e agir, como executar um comando.
- Para escrever certo, ela precisa conhecer o meu ambiente. O dicionário de dados chega pelo contexto: eu informo, ou ela consulta com uma ferramenta.
- Um comando escrito não altera o banco. Só a execução pode alterar.
- Ela só alcança o que as ferramentas e as permissões deixam.
- **[MCP](mcp.md)** é um padrão para conectar ferramentas à IA, para não criar uma integração diferente em cada caso.

#### No dia a dia

- Leitura pode ser livre. O que altera ou apaga pede a minha confirmação.
- O limite de verdade está na permissão do acesso, não no pedido escrito. Para só consultar, usar um usuário somente leitura.
- Perguntar se ela executou ou só escreveu. "Deve funcionar" não é "rodei e funcionou".

**Um exemplo:** escrever "não altere nada no banco" garante que nada será alterado? Não. A frase é ambígua: a IA pode entender "alterar" apenas como `UPDATE`, e ainda existem o `INSERT` e o `DELETE`. E mesmo uma frase perfeita seria só uma orientação, que ela pode descumprir por engano. Com um usuário somente leitura, quem recusa a alteração é o banco.

#### Ligações

- *depende de* → **[Modelo de linguagem](modelo-de-linguagem.md):** é ele que decide qual ferramenta pedir, e pode escolher errado.
- *aparece também em* → **[Contexto](contexto.md):** todo resultado de ferramenta ocupa espaço nele.
- *permite* → **[Agente](agente.md):** a IA que usa ferramentas em sequência até chegar a um objetivo.
- *permite* → **[MCP](mcp.md):** oferecer a mesma ferramenta a várias aplicações de IA.
