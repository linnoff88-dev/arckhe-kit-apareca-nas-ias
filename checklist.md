# Checklist: 15 itens para o seu site ser encontrado pelo Google e lido pelas IAs

Cada item tem **como conferir** (1 clique no navegador ou 1 comando) e **como corrigir**.
Troque `seusite.com.br` pelo endereço do seu site.

Os itens marcados com ⚙️ o script `ferramentas/confere.sh` confere sozinho:

```bash
bash ferramentas/confere.sh https://seusite.com.br
```

Anote o "antes" e o "depois" de cada item na planilha `planilha/antes-depois.csv`.

> **Antes de começar, a verdade:** nenhum item desta lista garante que o ChatGPT, o Gemini, o Perplexity ou o Claude vão citar o seu site. Quem decide o que citar são eles. O que a lista faz é tirar os obstáculos: o robô consegue entrar, ler e entender quem você é. Sem isso, a chance é zero.

---

## 1. Título da página (title) ⚙️

O título é o texto azul que aparece no resultado do Google e o nome da aba do navegador.

- **Como conferir:** passe o mouse sobre a aba do navegador, ou rode `bash ferramentas/confere.sh https://seusite.com.br`.
- **Como corrigir:** cada página com um título próprio, de até ~65 caracteres, dizendo o que é e de quem é. Exemplo: `Conserto de bicicleta em Pelotas | Oficina do Zé`. No WordPress, Wix ou similar, o campo chama "Título SEO" ou "Título da página".

## 2. Descrição da página (meta description) ⚙️

É o texto cinza que o Google pode mostrar embaixo do título.

- **Como conferir:** no navegador, clique com o botão direito na página → "Exibir código-fonte" → procure (Ctrl+F) por `description`.
- **Como corrigir:** uma frase de até ~160 caracteres que diz o que a pessoa encontra ali. Campo "Descrição SEO" ou "Meta descrição" no seu construtor de sites.

## 3. Um H1 só por página ⚙️

O H1 é o título principal escrito na página. Robôs usam para entender o assunto.

- **Como conferir:** no código-fonte (Ctrl+U), procure `<h1`. Tem que aparecer uma vez.
- **Como corrigir:** deixe só o título principal como "Título 1" (H1). Os outros viram "Título 2" (H2) ou "Título 3" (H3). Atenção: se o H1 só aparece depois que a página carrega no navegador, alguns robôs não o veem. O script lê o mesmo HTML que eles recebem.

## 4. sitemap.xml ⚙️

O sitemap é a lista de todas as páginas do site, feita para os robôs.

- **Como conferir:** abra `https://seusite.com.br/sitemap.xml`. Tem que aparecer uma lista de endereços, não uma página de erro.
- **Como corrigir:** quase todo construtor de sites gera sozinho (no WordPress, plugins de SEO fazem isso). Acrescente a linha `Sitemap: https://seusite.com.br/sitemap.xml` no robots.txt. Aprofundar: aula [Sitemaps com data real e hreflang](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/aulas/sitemaps-hreflang/).

## 5. robots.txt existe e não fecha a porta ⚙️

O robots.txt é o aviso na porta do site dizendo quais robôs podem entrar e onde.

- **Como conferir:** abra `https://seusite.com.br/robots.txt`. Se aparecer `Disallow: /` embaixo de `User-agent: *`, você está pedindo para **todos** os robôs não entrarem.
- **Como corrigir:** use o modelo comentado `robots/robots.txt` deste kit.

## 6. Robôs de busca e de leitura das IAs liberados ⚙️

Cada IA tem robôs com finalidades diferentes:

| Finalidade | Robôs | Se bloquear |
|---|---|---|
| Busca (aparecer e ser citado) | Googlebot, Bingbot, OAI-SearchBot, PerplexityBot, Claude-SearchBot | você some das respostas de busca daquela IA |
| Leitura a pedido de alguém | ChatGPT-User, Perplexity-User, Claude-User | a IA não consegue ler a sua página nem quando o cliente cola o link |
| Treino de modelos futuros | GPTBot, ClaudeBot, Google-Extended | você fica fora do treino; em geral **não** some da busca |

- **Como conferir:** o script mostra cada robô como liberado ou bloqueado.
- **Como corrigir:** libere busca e leitura a pedido. Treino é **escolha sua de negócio**, não erro; anote o motivo num comentário no robots.txt. O Google-Extended é só uma palavra no robots.txt: ele não muda nada na Busca do Google. Aprofundar: aula [robots.txt por finalidade](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/aulas/robots-por-finalidade/).

## 7. A CDN ou o firewall concordam com o robots.txt ⚙️ (indício)

O robots.txt **pede**; quem **impõe** é a CDN ou o firewall (o serviço que fica na frente do site, como a Cloudflare). Ela pode barrar robôs de IA mesmo com o robots.txt liberando.

- **Como conferir:** o script finge ser três robôs e mostra o código da resposta (200 é bom; 403 é sinal de bloqueio). É só indício. A conferência de verdade é no painel da sua CDN, na parte de "bots" ou "robôs de IA".
- **Como corrigir:** no painel da CDN, deixe liberados os robôs de busca e de leitura a pedido. Aprofundar: aula [O Bing importa duas vezes; os robôs de IA no log](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/aulas/bing-e-robos-no-log/).

## 8. Página não pede para ficar fora do Google (noindex) ⚙️

- **Como conferir:** no código-fonte, procure `noindex`. Se aparecer numa página que você quer no Google, ela está pedindo para ficar de fora.
- **Como corrigir:** desmarque "ocultar dos mecanismos de busca" ou "não indexar" na configuração da página (no WordPress também existe em Configurações → Leitura). Aprofundar: aula [Página rasa sai do índice](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/aulas/pagina-rasa/).

## 9. Endereço oficial (canonical) ⚙️

O canonical diz qual é o endereço oficial quando a mesma página abre por mais de um (com e sem `www`, por exemplo).

- **Como conferir:** o script mostra o canonical. No código-fonte, procure `canonical`.
- **Como corrigir:** escolha um só (com ou sem `www`) e faça o outro redirecionar. Aprofundar: aula [Um canônico só](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/aulas/canonico/).

## 10. Dados estruturados JSON-LD ⚙️

São um bloco escondido no código que diz, num formato que as máquinas leem, "isto é uma empresa, com este nome, este endereço, este telefone".

- **Como conferir:** o script lista os tipos encontrados (Organization, LocalBusiness etc.). Ou cole o endereço no "Teste de pesquisa aprimorada" do Google ou no validador do schema.org (validator.schema.org).
- **Como corrigir:** use os modelos da pasta `jsonld/`. Regra de ouro: **o JSON-LD tem que repetir o que está escrito na página**, nunca prometer o que não está. Não existe marcação "especial para IA"; o bloco ajuda porque deixa claro o que o texto já diz.

## 11. Perguntas frequentes (FAQ) com respostas de verdade

- **Como conferir:** a sua página responde, em texto visível, as perguntas que as pessoas fazem sobre o seu negócio (preço, prazo, onde fica, como funciona)?
- **Como corrigir:** use o prompt `prompts/faq-perguntas-das-ias.md` para listar as perguntas e montar as respostas **com os seus dados reais**. O FAQ serve para quem lê e para a IA entender. Atenção: desde 07/05/2026 o Google não mostra mais o destaque especial de FAQ no resultado; o `FAQPage` em JSON-LD continua válido, mas não dá vitrine. Não invente perguntas só para "pontuar".

## 12. Página "Sobre": quem é a empresa ou a pessoa

As IAs precisam saber quem está por trás do site para confiar e para não confundir você com outro negócio de nome parecido.

- **Como conferir:** existe uma página `/sobre` (ou "Quem somos") com nome completo, cidade, desde quando, o que faz, contato e links das redes oficiais?
- **Como corrigir:** escreva essa página e ligue a ela o JSON-LD `Organization` ou `LocalBusiness` com o campo `sameAs` (links das suas redes). Aprofundar: aula [Colisão de nome e entidade desatualizada nas IAs](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/aulas/colisao-de-nome/).

## 13. Google Search Console e Bing Webmaster Tools verificados

São os painéis gratuitos onde o Google e o Bing mostram se o seu site está no índice e com quais buscas aparece. O Bing importa duas vezes: ele alimenta parte das buscas de assistentes de IA.

- **Como conferir:** entre em search.google.com/search-console e em bing.com/webmasters. O seu site aparece como "verificado"? O sitemap foi enviado?
- **Como corrigir:** adicione o site, verifique (o painel ensina o passo), envie o sitemap. No Bing dá para importar direto do Search Console. Aprofundar: aulas [Search Console e Bing Webmaster](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/aulas/search-console-bing/) e [Painéis oficiais](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/aulas/paineis-oficiais/).

## 14. Velocidade

Página lenta perde gente e perde robô.

- **Como conferir:** abra pagespeed.web.dev, cole o endereço e veja o resultado para celular.
- **Como corrigir:** comece pelas imagens (diminua o tamanho antes de subir, use formato WebP), tire plugins e vídeos que carregam sozinhos e que você não usa.

## 15. Links internos e llms.txt

**Links internos:** cada página importante recebe link de outras páginas do seu site, com um texto que diz o assunto ("veja nossos preços de conserto", não "clique aqui").

- **Como conferir:** a partir da página inicial, você chega em qualquer página importante em até 3 cliques?
- **Como corrigir:** ligue as páginas de serviço à página inicial, ao "Sobre" e entre si.

**llms.txt (opcional) ⚙️:** é um arquivo de texto na raiz do site (`/llms.txt`) com um resumo do site para IAs. **É uma proposta, não um padrão oficial**: nenhuma das grandes IAs promete ler, e o guia do Google diz que não é preciso criar arquivos especiais para IA. É barato fazer; não espere milagre. O script mostra se existe, sem contar como falha. Aprofundar: aula [AEO e GEO sem mito](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/aulas/aeo-geo-sem-mito/).

---

## Depois: medir se as IAs citam

Rode o script de novo, preencha o "depois" na planilha e, uma vez por mês, faça as mesmas perguntas às IAs e anote se o seu site aparece. Como fazer isso sem API: aula [Medir citação sem API: a bateria de perguntas congeladas](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/aulas/bateria-de-perguntas/).
