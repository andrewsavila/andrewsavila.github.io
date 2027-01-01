---
title: "Qualidade de dados"
date: 2027-01-01
description: "O quanto um dado serve para o uso que se quer dar a ele, conferido a cada carga"
tags: ["dados"]
---

**Em uma frase:** qualidade de dados é o quanto um dado serve para o uso que se quer dar a ele, e precisa ser conferida de novo a cada carga.

#### Três formas de conferir

- **Comparar com uma referência confiável**, como um relatório oficial: confere o resultado.
- **Testar a coerência** entre dicionário, modelo semântico e linhagem: confere o processo.
- **Testar o próprio dado:** confere o que de fato chegou.

Uma não substitui a outra. O processo pode estar coerente e em dia, e ainda assim carregar um dado ruim.

#### O que testar no próprio dado

| Pergunta | Exemplo de problema |
| --- | --- |
| Está completo? | faltam as vendas de uma filial |
| Está sem repetição? | a mesma venda foi carregada duas vezes |
| Os valores são possíveis? | data de venda no futuro |
| As tabelas combinam entre si? | venda de um cliente que não está no cadastro |
| Está atualizado? | a última carga parou há quatro dias |
| Corresponde à realidade? | o valor gravado não é o que foi vendido |

As cinco primeiras podem virar testes automáticos. A última costuma depender de uma referência de fora.

#### O que preciso lembrar

- Carga sem erro não quer dizer dado certo. Quer dizer só que o processo terminou.
- Qualidade depende do uso. Um dado com um dia de atraso serve para o fechamento do mês, mas não para acompanhar as vendas de hoje.
- Os testes são tão bons quanto as regras de negócio por trás deles. Quem conhece o negócio sabe o que é estranho.
- As regras evoluem: cada problema que escapou pode virar um teste novo, e as antigas precisam de ajuste.
- Passar em todos os testes reduz o risco, mas não prova que o dado está certo.

#### No dia a dia

- **Comparar com o histórico:** usar períodos parecidos, como o mesmo dia da semana ou a mesma época do ano, por causa da sazonalidade.
- **Criar regras de negócio:** houve alguma hora sem venda? Alguma filial que sempre vende ficou zerada?
- **Separar o grave do estranho:** o que é impossível barra a carga; o que é só incomum gera um aviso para alguém olhar.
- **Testar antes de publicar:** o dado novo só chega aos relatórios depois de passar.
- **Mostrar a última atualização em todo relatório:** sempre, não só quando há problema. Vale a data até onde os dados vão, não a hora em que a carga rodou.

**Um exemplo:** a carga de vendas rodou no horário e sem erro, mas trouxe metade do volume de costume. A comparação com o histórico mostra que algo mudou. A regra por filial mostra onde: três filiais estão zeradas.

**E o que fazer com essa carga?**

- **Segurar:** manter no relatório o último dado bom. A data da última atualização, sempre visível, mostra até onde ele vai.
- **Investigar:** seguir a linhagem para trás até a etapa em que as filiais sumiram. Pode ser falha, ou pode ser real, como um feriado local.
- **Corrigir e recarregar:** se a carga for idempotente, repetir não duplica as vendas.
- **Aprender:** se a causa for real, ajustar a regra para não dar alarme falso de novo. Aviso demais acaba ignorado.

#### Ligações

- *depende de* → **[Dicionário de dados](dicionario-de-dados.md):** diz quais valores são possíveis em cada campo.
- *depende de* → **[Idempotência](idempotencia.md):** permite recarregar sem duplicar.
- *permite* → **[Camada semântica](camada-semantica.md):** a regra certa só dá o número certo se o dado que chega for bom.
- *aparece também em* → **[Linhagem de dados](linhagem-de-dados.md):** mostra onde o problema começou e quais relatórios ele atinge.
- *aparece também em* → **[Avaliação](avaliacao.md):** a mesma ideia, aplicada às respostas da IA.
