---
Title: Avaliação
Date: 2026-12-25
Category: Conceitos
Tags: ia, dados
Slug: avaliacao
Authors: Andre Souza
Summary: Como saber se dá para confiar nas respostas da IA sem conferir uma por uma
---

**Em uma frase:** avaliação é medir, com critérios definidos antes, o quanto a IA acerta em um tipo de tarefa.

#### O que preciso lembrar

- Uma resposta boa não prova nada. A confiança vem de um conjunto de casos.
- São duas partes: testar antes de liberar, com perguntas de resposta conhecida, e acompanhar depois, pelos registros de uso.
- O registro mostra o que a IA fez. Para saber se acertou, é preciso comparar com uma referência.
- A IA pode ajudar a revisar, mas também erra ao julgar. A referência vem de quem conhece os dados.

#### No dia a dia

- **Antes de liberar:** fazer à IA as perguntas validadas e ver quantas ela acerta.
- **Durante o uso:** registrar a pergunta, a regra usada, a consulta feita e a resposta.
- **Na auditoria:** a IA faz a triagem dos registros e aponta discrepâncias; eu confiro os casos apontados e uma amostra dos outros.
- **Para melhorar:** cada erro encontrado vira uma nova pergunta do teste.
- **Quando algo muda:** rodar as perguntas de novo. Se mudou o modelo de IA, o gabarito continua o mesmo. Se mudou a regra, revisar antes as respostas que dependem dela.

#### As perguntas validadas

- São um gabarito: pergunta real, regra esperada, resposta conferida, quem validou e quando. Servem para testar, não para treinar a IA.
- Testam duas coisas em separado: se a camada semântica calcula certo e se a IA entende a pergunta e escolhe a regra certa.
- A resposta validada vem de fora da camada. Senão, o teste só mostra que ela concorda consigo mesma.
- Usar períodos fechados, para a resposta não mudar a cada dia.
- Incluir perguntas ambíguas ou sem resposta, para ver se a IA pergunta ou admite que não sabe.
- Começar com poucas, sobre os números mais questionados. Cada auditoria de valores pode render mais uma.

**Um exemplo:** a IA responde sobre produtividade há um mês, e ninguém reclamou. A auditoria de uma amostra mostra que ela ignora as horas de treinamento. A regra é corrigida, e a pergunta entra no teste, para que o mesmo erro não volte sem ser notado.

#### Ligações

- *depende de* → **[Camada semântica]({filename}camada-semantica.md):** dá a regra oficial com que comparar a resposta.
- *permite* → **[Agente]({filename}agente.md):** dar mais autonomia conforme os acertos aparecem.
- *aparece também em* → **[Memória]({filename}memoria.md):** o que a auditoria ensina pode virar anotação.
