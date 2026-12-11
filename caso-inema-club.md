# Caso real medido: arckhe ("antes")

Medição feita em **06/12/2026, 23:41 (horário de Brasília)**, com o próprio script do kit, sem mexer em nada no portal antes.

**Comando exato:**

```bash
bash ferramentas/confere.sh https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/nossa-historia/
```

**Páginas conferidas:**

- Página inicial: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias
- Página interna: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/nossa-historia/

A saída completa, sem edição, está em [`caso/saida-arckhe-club-2026-12-06.txt`](caso/saida-arckhe-club-2026-12-06.txt) e copiada abaixo.

## Resultado em uma linha

**✅ 24 · ❌ 0 · ℹ️ 7 (informativo).** O script não achou nenhuma falha nos itens que ele consegue checar.

## O que passou (✅ 24)

- **Site (10):** robots.txt existe; sitemap válido (o sitemap principal, https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/sitemap.xml, lista 99 endereços; o robots.txt aponta dois sitemaps e o script lê o primeiro que responde); 8 robôs de busca e de leitura a pedido liberados (Googlebot, Bingbot, OAI-SearchBot, ChatGPT-User, PerplexityBot, Perplexity-User, Claude-SearchBot, Claude-User).
- **Página inicial (7):** responde 200; title com 56 caracteres; meta description com 134 caracteres; sem noindex; um H1 só; canonical `https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/`; 2 blocos JSON-LD (tipos: EducationalOrganization, PostalAddress, Country, WebPage, Organization, OfferCatalog, Person, WebSite).
- **Página "Nossa história" (7):** responde 200; title com 79 caracteres; meta description com 239 caracteres; sem noindex; um H1 só; canonical próprio; 2 blocos JSON-LD (mesmos tipos, com Article no lugar de WebSite).

## O que falhou (❌ 0)

Nenhum item checável falhou.

## O que o script marcou como atenção ou informação

- **Title da página "Nossa história" com 79 caracteres:** o script avisa que acima de ~65 pode ser cortado na página de resultados. Passou, com aviso.
- **Meta description da página "Nossa história" com 239 caracteres:** o script avisa que acima de ~160 pode ser cortada. Passou, com aviso.
- **H1 da página inicial:** o texto lido no HTML é "ARCKHÉ AI Portal ARCKHÉ AI" (é o que o servidor entrega; o script não julga se o texto é bom).
- **Robôs de treino (escolha do dono do site, não conta como falha):** GPTBot e Google-Extended liberados pela regra geral `*`; ClaudeBot liberado por regra própria.
- **Teste de porta (CDN):** fingindo ser OAI-SearchBot, PerplexityBot e ChatGPT-User, a página respondeu 200. É só indício de que a CDN não barra pelo nome.
- **llms.txt:** existe. É opcional (proposta, não padrão oficial).

## O que este script não mede (fica para o checklist)

Search Console, Bing Webmaster, velocidade, página "Sobre", FAQ visível e links internos não são checados pelo script. Este caso não diz nada sobre eles, e nada aqui garante que o arckhe seja citado pelas IAs: o script mostra só que a porta está aberta e que a página se apresenta bem.

## Saída completa (copiada sem edição)

```text
confere.sh — Kit Apareça no Google e no ChatGPT (ARCKHÉ AI)
Data: 06/12/2026 23:41 -03

🌐 Site: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias
  ✅ robots.txt existe (https://arckhe/robots.txt)
  ✅ sitemap válido: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/sitemap.xml (99 endereço(s) listados)
  — Robôs de busca e de leitura a pedido (bloquear = sumir das respostas):
  ✅ Googlebot liberado em / (regra própria)
  ✅ Bingbot liberado em / (regra própria)
  ✅ OAI-SearchBot liberado em / (regra própria)
  ✅ ChatGPT-User liberado em / (regra geral *)
  ✅ PerplexityBot liberado em / (regra própria)
  ✅ Perplexity-User liberado em / (regra geral *)
  ✅ Claude-SearchBot liberado em / (regra própria)
  ✅ Claude-User liberado em / (regra geral *)
  — Robôs de treino (liberar ou não é escolha sua; bloquear não tira você da busca):
  ℹ️  GPTBot: liberado (regra geral *)
  ℹ️  ClaudeBot: liberado (regra própria)
  ℹ️  Google-Extended: liberado (regra geral *)
  — A porta de verdade (CDN/firewall), teste rápido com o nome do robô:
  ℹ️  fingindo ser OAI-SearchBot: HTTP 200 (indício: a CDN não barra pelo nome)
  ℹ️  fingindo ser PerplexityBot: HTTP 200 (indício: a CDN não barra pelo nome)
  ℹ️  fingindo ser ChatGPT-User: HTTP 200 (indício: a CDN não barra pelo nome)
     (é só indício: o robô de verdade vem de IPs próprios, e a CDN pode tratá-lo diferente)
  ℹ️  llms.txt existe (opcional: é uma proposta, não um padrão oficial; nenhuma IA promete ler)

📄 Página: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias
  ✅ responde 200 (text/html; charset=utf-8)
  ✅ title (56 caracteres): "Aprender Inteligência Artificial na prática | ARCKHÉ AI"
  ✅ meta description (134 caracteres): "Plataforma brasileira de formação prática em inteligência artificial, agentes e automação, com cursos, projetos, trilhas e comunidade."
  ✅ sem noindex na página
  ✅ um H1 só: "ARCKHÉ AI Portal ARCKHÉ AI"
  ✅ canonical: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/
  ✅ JSON-LD: 2 bloco(s); tipos: EducationalOrganization, PostalAddress, Country, WebPage, Organization, OfferCatalog, Person, WebSite

📄 Página: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/nossa-historia/
  ✅ responde 200 (text/html; charset=utf-8)
  ✅ title (79 caracteres; acima de ~65 pode ser cortado): "Nossa história: 30 anos ensinando tecnologia de graça — ARCKHÉ AI | ARCKHÉ AI"
  ✅ meta description (239 caracteres; acima de ~160 pode ser cortada): "De 1990 ao ARCKHÉ AI: redes de computadores no interior do RS, palestras gratuitas em escolas desde 1998, o Road Show pelo estado, o portal ARCKHÉ AI de aventuras …"
  ✅ sem noindex na página
  ✅ um H1 só: "Nossa história: 30 anos ensinando tecnologia de graça"
  ✅ canonical: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/nossa-historia/
  ✅ JSON-LD: 2 bloco(s); tipos: EducationalOrganization, PostalAddress, Country, WebPage, Organization, OfferCatalog, Person, Article

Resumo: ✅ 24 · ❌ 0 · ℹ️  7 (informativo)
Não dá para checar por aqui: Search Console, Bing Webmaster, velocidade, página Sobre, FAQ e links internos. Veja o checklist.md.
```
