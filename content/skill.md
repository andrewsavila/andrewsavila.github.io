---
title: "Skill"
date: 2026-12-26
description: "Um modo de fazer guardado, que a IA carrega quando a tarefa pede"
tags: ["ia"]
---

**Em uma frase:** skill é um conjunto de instruções guardado, com regras e escopo, que entra no contexto quando a tarefa pede e guia a IA até o resultado previsto.

#### Memória, skill e ferramenta

- **Memória** guarda o que se sabe. Exemplo: "o relatório de vendas exclui os cancelados".
- **Skill** guarda como se faz. Exemplo: o roteiro para criar um card no Jira no formato do time.
- **Ferramenta** faz. Exemplo: a ação que grava o card no Jira.

As três se completam: a skill diz os passos, a memória traz o que já se sabe, e a ferramenta executa.

#### O que preciso lembrar

- Skill e memória são parecidas: as duas são texto guardado fora da conversa, que só ajuda quando volta para o contexto. O que muda é o propósito.
- Em geral, a IA vê primeiro só o nome e a descrição de cada skill. As instruções completas entram quando ela é usada.
- Por isso a descrição importa tanto: é por ela que a IA decide se a skill serve para o pedido. O usuário também pode chamá-la pelo nome.
- A skill não executa nada sozinha. Ela pode trazer scripts e arquivos de apoio, mas quem os executa é uma ferramenta.
- A skill orienta, não garante. O modelo ainda pode pular um passo.

#### No dia a dia

- Criar uma skill quando a mesma explicação se repete a cada pedido.
- Escrever quando usar, os passos, as regras, o que fica de fora e como é o resultado esperado.
- Se os passos são sempre iguais e não pedem julgamento, preferir um script.
- Revisar quando o processo mudar: como a memória, a skill envelhece.

**Um exemplo:** a skill de criar cards diz "nunca criar o card sem o problema de negócio preenchido". Mesmo assim, aparece um card sem ele. Motivos possíveis:

- **Alguém pediu o contrário:** "pode criar sem o problema de negócio". O pedido e a skill estão no mesmo contexto, e o modelo pode seguir o pedido.
- **A regra foi cumprida só na aparência:** o campo recebeu um espaço em branco ou um "a definir".
- **A skill não entrou:** a IA não a reconheceu como útil para o pedido e criou o card sem ela.
- **O modelo pulou o passo:** a instrução estava lá, e ele falhou.

Se a regra não pode falhar nunca, ela precisa estar também em quem executa: a ferramenta ou o próprio Jira recusa o card com o campo vazio. A skill ajuda a acertar; a trava impede o erro. Mas a trava só confere se o campo tem texto. Se o texto é bom, quem avalia é uma pessoa.

#### Ligações

- *depende de* → **[Contexto](contexto.md):** é onde as instruções entram, e elas ocupam espaço nele.
- *depende de* → **[Ferramentas](ferramentas.md):** executam o que a skill orienta.
- *permite* → **[Agente](agente.md):** seguir um modo de fazer já combinado, em vez de descobrir o caminho a cada vez.
- *aparece também em* → **[Memória](memoria.md):** também é texto guardado, mas sobre o que se sabe, não sobre como se faz.
- *aparece também em* → **[MCP](mcp.md):** oferece as ferramentas; a skill diz como usá-las.
