---
Title: Conceitos de IA na era atual
Date: 2026-12-25
Category: Conceitos
Tags: ia, dados
Slug: conceitos-de-ia
Authors: Andre Souza
Summary: Página de entrada: como os conceitos se encaixam para dar autonomia a quem precisa dos dados
---

**Em uma frase:** a IA pode dar autonomia a quem precisa dos dados, desde que tenha a informação certa, a regra oficial e um jeito de conferir se acerta.

#### Como os conceitos se encaixam

**Como a IA responde**

- **[Modelo de linguagem]({filename}modelo-de-linguagem.md):** escreve o mais provável, e o mais provável nem sempre é o certo.
- **[Contexto]({filename}contexto.md):** é tudo o que ele tem à vista para responder. O que falta, ele supõe.
- **[Memória]({filename}memoria.md):** guarda o que vale reaproveitar e devolve ao contexto quando é útil.

**Como a IA age**

- **[Ferramentas]({filename}ferramentas.md):** permitem consultar e fazer, em vez de só escrever.
- **[Agente]({filename}agente.md):** recebe um objetivo e decide os passos, usando as ferramentas.
- **[Idempotência]({filename}idempotencia.md):** permite repetir um passo sem causar estrago.

**Como confiar no resultado**

- **[Camada semântica]({filename}camada-semantica.md):** calcula a regra oficial de cada número em um só lugar.
- **[Avaliação]({filename}avaliacao.md):** mede o quanto a IA acerta, antes de liberar e durante o uso.

#### Um pedido, do começo ao fim

Um usuário pergunta: "qual foi a produtividade do setor em outubro?"

- O **modelo** interpreta a pergunta, com o que está no **contexto** e o que veio da **memória**.
- Como **agente**, decide consultar os dados e usa uma **ferramenta** para isso.
- A consulta vai à **camada semântica**, que devolve o número pela regra oficial.
- A resposta mostra a regra usada, e o registro fica para a **avaliação**.
- Se a consulta falhar, pode ser repetida. Se o pedido fosse gravar algo, a **idempotência** evitaria o registro em dobro.

#### Por onde começar

- **Para entender a IA:** Modelo de linguagem e Contexto.
- **Para resolver valores diferentes entre relatórios:** Camada semântica.
- **Para liberar o uso a outras pessoas:** Avaliação.
