---
Title: Modelo de linguagem
Date: 2026-12-19
Category: Conceitos
Tags: ia
Slug: modelo-de-linguagem
Authors: Andre Souza
Summary: O que acontece entre a minha pergunta e a resposta da IA, e por que ela pode errar com tanta segurança
---

**Em uma frase:** é um algoritmo que transforma o texto em números e gera a resposta aos poucos, calculando a cada passo o que tem mais chance de vir em seguida.

#### O que preciso lembrar

- Ele não busca a resposta, ele a constrói. Não é uma consulta a um banco.
- O texto é dividido em pedaços, os *tokens*, e cada um vira números.
- O que ele sabe vem do treinamento, que tem data de corte, e do contexto que recebe na hora.
- Soar certo e estar certo são coisas diferentes. O tom seguro não é prova.
- A mesma pergunta pode gerar respostas diferentes.

#### No dia a dia

- Para fatos e números, dar a fonte ou pedir que ele consulte uma, em vez de confiar no que ele "lembra".
- Para cálculo, pedir o SQL ou o código e executar, em vez de aceitar o número pronto.
- Conferir mais quando o erro custa caro, e menos quando é fácil de perceber e desfazer.

**Um exemplo:** por que a IA às vezes inventa uma coluna que não existe? Porque o contexto que ela tinha e as ferramentas que usou não deram um direcionamento exato, deixaram aberto demais. E, onde fica aberto, o modelo tende a preencher com o mais provável em vez de parar e avisar.

#### Ligações

- *depende de* → **[Contexto]({filename}contexto.md):** é o que aproxima o "provável" do "correto" para o meu caso.
- *permite* → **[Ferramentas]({filename}ferramentas.md):** com elas, o modelo passa a buscar de verdade, em bancos, arquivos ou na internet.
