---
title: "Idempotência"
date: 2026-12-19
description: "Por que uma carga precisa poder ser repetida sem mudar o resultado, e onde o UPSERT não basta"
tags: ["dados", "ia"]
---

**Em uma frase:** uma operação é idempotente quando repeti-la deixa o mesmo resultado que executá-la uma vez só.

#### O que preciso lembrar

- Definir um valor é idempotente: `SET status = 'pago'`. Acumular não é: `SET saldo = saldo + 10`.
- `INSERT` simples, repetido, pode duplicar. `UPSERT` atualiza o que existe e inclui o que falta.
- O UPSERT depende de uma chave que identifique cada linha sem repetição.
- O UPSERT não enxerga exclusões: a linha apagada na origem não chega na carga e continua no destino.
- Transação e idempotência se completam: uma evita a metade, a outra permite repetir.

#### No dia a dia

- Antes de agendar uma carga, perguntar: se rodar duas vezes, o que acontece?
- Usar a data de referência da carga, e não "hoje", para a repetição tratar os mesmos dados.
- Ao pedir uma carga para a IA, dizer que ela precisa poder ser repetida, e qual é a chave.

**Um exemplo:** a carga falha depois de gravar metade das linhas, e o Airflow tenta de novo. Com `INSERT`, a primeira metade pode duplicar. Com `UPSERT`, ela é reescrita por cima e o restante é incluído.

**E quando a origem apaga linhas?**

- **Com log na origem:** é o melhor cenário. O log informa o que foi apagado, e faço a exclusão lógica no destino.
- **Sem log:** apago o dia no destino e carrego de novo, de preferência na mesma transação.
- **Exclusão em data antiga:** o filtro da carga não alcança. Sem log, resta comparar de tempos em tempos as chaves da origem com as do destino.

#### Ligações

- *depende de* → **Chave única:** sem ela, não há como saber se a linha já existe.
- *permite* → **Reprocessamento:** rodar de novo sem medo, depois de uma falha ou correção.
- *aparece também em* → **[Agente](agente.md):** ele pode repetir uma ação por conta própria.
- *permite* → **[Qualidade de dados](qualidade-de-dados.md):** corrigir e recarregar sem duplicar.
