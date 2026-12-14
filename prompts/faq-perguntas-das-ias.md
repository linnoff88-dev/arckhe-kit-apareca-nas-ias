# Prompt: as perguntas que as pessoas fazem às IAs sobre o seu negócio → FAQ + JSON-LD

**Para que serve:** descobrir o que as pessoas perguntam ao ChatGPT, ao Gemini, ao Perplexity ou ao Claude quando procuram um negócio como o seu, e transformar isso num FAQ de verdade para a sua página, com o bloco JSON-LD pronto.

**Como usar (4 passos):**

1. Preencha a parte "MEUS DADOS" abaixo com informação **real** (preço, prazo, cidade, horário, o que você não faz).
2. Copie o prompt inteiro e cole no ChatGPT, no Claude ou em outro assistente de IA.
3. Leia as perguntas que ele propõe e **risque as que ninguém faria de verdade**. Confira cada resposta: se tiver algo que você não disse, corrija ou apague.
4. Publique as perguntas e respostas **em texto visível** na página e cole o JSON-LD no `<head>` da mesma página.

> O FAQ serve primeiro a quem lê. O Google não mostra mais o destaque especial de FAQ no resultado (desde 07/05/2026), e nenhum FAQ garante que uma IA vai citar você. Ele deixa claro o que você responde, e isso ajuda gente e máquina.

---

## O prompt (copie daqui para baixo)

```text
Você vai me ajudar a montar a seção de perguntas frequentes (FAQ) do meu site.

MEUS DADOS (são os únicos fatos que você pode usar):
- Nome do negócio: [preencha]
- O que faço, em uma frase: [preencha]
- Cidade / região que atendo (ou "só on-line"): [preencha]
- Para quem é: [preencha]
- Preços ou faixas de preço: [preencha, ou "não divulgo"]
- Prazos: [preencha]
- Horários e formas de contato: [preencha]
- Formas de pagamento: [preencha]
- O que eu NÃO faço (para evitar engano): [preencha]
- Diferenciais que eu consigo provar (anos de mercado, número de clientes, garantia): [preencha]
- Perguntas que meus clientes já me fazem por WhatsApp, telefone ou e-mail: [cole aqui as reais]
- Endereço da página onde o FAQ vai ficar: [https://...]

TAREFA:
1. Liste as 15 perguntas mais prováveis que uma pessoa faria a um assistente de IA
   (ChatGPT, Gemini, Perplexity, Claude) quando procura um negócio como o meu.
   Escreva do jeito que a pessoa fala, em português do dia a dia.
   Agrupe em: antes de comprar (preço, prazo, onde), na hora de decidir
   (comparação, confiança, garantia) e depois (suporte, troca, uso).
   Marque com [JÁ ME PERGUNTARAM] as que vieram da minha lista de perguntas reais.
2. Escolha as 8 mais úteis e responda cada uma em 2 a 4 frases, começando pela
   resposta direta (sim/não/o número) e depois o detalhe.
3. REGRAS DURAS:
   - Use SOMENTE os fatos de "MEUS DADOS". Se uma resposta precisar de um dado que
     eu não dei, escreva [FALTA: o que falta] no lugar e não invente.
   - Nada de promessas que eu não fiz, nada de "o melhor da cidade", nada de número inventado.
   - Não crie pergunta artificial só para encaixar palavra-chave.
4. Monte o bloco JSON-LD do tipo FAQPage (schema.org) com as MESMAS 8 perguntas e
   respostas, com o texto idêntico ao do FAQ, dentro de
   <script type="application/ld+json"> ... </script>. O JSON tem que ser válido.
5. No fim, liste:
   - as respostas que ficaram com [FALTA], para eu completar;
   - 3 perguntas que pedem uma página própria no site (assunto grande demais para um FAQ).

Entregue em três partes: (A) lista das 15 perguntas, (B) FAQ com as 8 respostas
pronto para colar na página, (C) o bloco JSON-LD.
```

---

## Depois de colar no site

- Rode `bash ferramentas/confere.sh https://seusite.com.br/pagina-do-faq` e veja se aparece `FAQPage` na linha do JSON-LD.
- Cole a página em validator.schema.org para conferir o bloco.
- Guarde as 15 perguntas: elas viram a sua lista para testar, uma vez por mês, se as IAs citam o seu site. Como fazer isso sem API: aula [Medir citação sem API](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/aulas/bateria-de-perguntas/).
