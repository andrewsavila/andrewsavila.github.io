---
title: "Linhagem de dados"
date: 2027-01-01
description: "O caminho de cada dado: de onde veio, por onde passou e quem depende dele"
tags: ["dados"]
---

**Em uma frase:** linhagem de dados é o registro do caminho de um dado: de onde ele veio, por onde passou e o que depende dele.

#### Dicionário, camada semântica e linhagem

- **Dicionário de dados** diz o que o campo significa.
- **Camada semântica** diz como o número é calculado.
- **Linhagem** diz de onde o dado veio e para onde ele vai.

#### O que preciso lembrar

- Linhagem não é a data de atualização. A data diz quando o dado chegou; a linhagem diz por onde ele passou.
- As duas juntas ajudam mais: com a data em cada etapa, dá para ver onde o caminho parou.
- **Ler para trás** serve para achar a causa: o número está errado, de onde ele veio?
- **Ler para a frente** serve para medir o impacto: vou mudar este ponto, o que depende dele?
- A linhagem mostra onde procurar. Ela não diz se o valor está certo.

#### Como representar

**Entre tabelas**, a forma mais comum:

```
vendas_bruta ────> vendas_tratada ──┐
                                    ├──> receita_mensal ──> Painel de receita
estornos_bruta ──> estornos ────────┘
```

**Por coluna**, com mais detalhe:

```
receita_mensal.receita_liquida
  ├── vendas_tratada.valor     <── vendas_bruta.vl_venda
  └── estornos.valor_estorno   <── estornos_bruta.vl_estorno
```

**Em tabela**, uma linha por passagem:

| Origem | Destino | O que faz a passagem | Última execução |
| --- | --- | --- | --- |
| vendas_bruta | vendas_tratada | tratar_vendas.py | 01/01 03:00 |
| estornos_bruta | estornos | tratar_estornos.py | 28/12 03:00 |
| vendas_tratada, estornos | receita_mensal | calcular_receita.sql | 01/01 04:00 |

#### No dia a dia

- **Número questionado:** partir do relatório e voltar etapa por etapa, até achar onde o valor mudou.
- **Antes de mudar uma regra:** olhar do ponto da mudança para a frente e listar o que usa aquele valor, como tabelas e relatórios.
- **Antes de apagar uma tabela:** conferir se algo ainda depende dela.
- **Cuidado com o que ficou fora do registro:** uma planilha ou ferramenta à parte pode usar o dado sem aparecer na linhagem. Não aparecer não prova que ninguém usa.

**Um exemplo:** o painel de receita foi calculado em 01/01 e parece em dia. Lendo a linhagem para trás, os estornos pararam em 28/12. A receita está maior do que deveria, e a causa está duas etapas antes do painel.

**E para mudar a regra de `vendas_tratada`?** A leitura é para a frente: `receita_mensal` usa essa tabela, e o painel usa `receita_mensal`. Os dois podem mudar de valor, então dá para conferir e avisar quem usa antes de mexer.

#### Ligações

- *aparece também em* → **[Dicionário de dados](dicionario-de-dados.md):** explica cada campo que aparece no caminho.
- *aparece também em* → **[Camada semântica](camada-semantica.md):** é uma das etapas do caminho, a que calcula a regra oficial.
- *aparece também em* → **[Contexto](contexto.md):** com a linhagem à vista, a IA sabe onde procurar a causa, sem supor o caminho.
- *aparece também em* → **[Ferramentas](ferramentas.md):** a IA pode consultar a linhagem antes de sugerir uma mudança.
- *aparece também em* → **[Qualidade de dados](qualidade-de-dados.md):** diz se o valor está bom; a linhagem mostra onde ele se perdeu.
