---
Title: Agente
Date: 2026-12-19
Category: Conceitos
Tags: ia
Slug: agente
Authors: Andre Souza
Summary: Quando a IA recebe um objetivo e decide os passos, e quando um script ainda é a melhor escolha
---

**Em uma frase:** agente é a IA que recebe um objetivo, decide os passos, usa ferramentas e ajusta o caminho a cada resultado, até concluir.

#### O que preciso lembrar

- É a soma dos conceitos anteriores: modelo de linguagem, contexto e ferramentas, repetidos em ciclo.
- O ciclo é: decidir, executar, olhar o resultado, decidir de novo.
- Num script, os passos estão definidos antes. No agente, são escolhidos no caminho.
- Um erro no começo contamina os passos seguintes.
- Ele também decide quando parar, e pode parar cedo demais ou se estender sem necessidade.

#### No dia a dia

- Dar o objetivo, os limites e como saber que terminou.
- Se os passos são sempre os mesmos, preferir um script: é mais barato e previsível.
- Em tarefa longa, pedir o plano antes e conferir no meio, não só no fim.
- Pedir que separe o que verificou do que está supondo.
- Dar autonomia conforme o risco: primeiro investigar e apontar; corrigir sozinho, só o que for seguro e fácil de desfazer.

**Um exemplo:** a carga diária de uma tabela tem sempre os mesmos passos, então fica com um script agendado no Airflow. Quando ela falha, o caminho deixa de ser conhecido, e aí cabe um agente: ele investiga e aponta o problema e o contexto exato em que ocorreu. Corrigir sozinho seria arriscado, então a decisão continua comigo.

#### Ligações

- *depende de* → **[Ferramentas]({filename}ferramentas.md):** sem elas, ele não tem como ver o resultado de cada passo.
- *depende de* → **[Contexto]({filename}contexto.md):** é onde os resultados se acumulam, e ele tem limite.
- *aparece também em* → **[Idempotência]({filename}idempotencia.md):** o agente pode repetir uma ação, e repetir não deveria causar estrago.
- *aparece também em* → **[Avaliação]({filename}avaliacao.md):** mostra quanta autonomia já dá para confiar a ele.
