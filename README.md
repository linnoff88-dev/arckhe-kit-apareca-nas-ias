# Kit Apareça no Google e no ChatGPT

[![Kit Apareça no Google e no ChatGPT](capa/capa.png)](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/)

**Deixe o seu site fácil de achar no Google e fácil de ler para o ChatGPT, o Gemini, o Perplexity e o Claude, sem ser programador.** Kit grátis do ARCKHÉ AI, com checklist, modelos prontos e um script que confere o seu site sozinho.

🎬 Vídeo: https://www.youtube.com/watch?v=sadAWdoaq0Q

📖 Guia: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/

🇧🇷 Português · [🇺🇸 English](README.en.md) · [🇪🇸 Español](README.es.md)

## O que é

Um kit gratuito do ARCKHÉ AI para quem tem um site e quer ser encontrado quando alguém procura no Google ou pergunta ao ChatGPT, ao Gemini, ao Perplexity ou ao Claude. Ele tira os obstáculos que impedem esses robôs de entrar, ler e entender quem você é: um checklist de 15 itens (cada um com como conferir e como corrigir), um script que confere sozinho 10 desses itens e marca ✅ ou ❌, e modelos prontos para corrigir. Não precisa programar; para rodar o script, basta um computador com Linux. O kit não garante que uma IA vai citar você: quem decide são elas.

## Para quem é

Para quem tem um site e quer ser encontrado: dono de pequeno negócio, criador de conteúdo, freelancer, profissional liberal. Não precisa saber programar. Se você consegue editar o seu site (WordPress, Wix, Shopify, Hostinger ou outro), consegue usar o kit.

## O que tem no kit

| Arquivo | Para que serve |
|---|---|
| [`checklist.md`](checklist.md) | 15 itens, cada um com "como conferir" (1 clique ou 1 comando) e "como corrigir" |
| [`ferramentas/confere.sh`](ferramentas/confere.sh) | script que confere sozinho os itens checáveis e imprime um relatório ✅/❌ |
| [`robots/robots.txt`](robots/robots.txt) | modelo comentado: libera busca e leitura das IAs, e deixa o treino como escolha sua |
| [`jsonld/`](jsonld/) | 6 modelos de dados estruturados prontos e válidos: Organization, LocalBusiness, FAQPage, Course, VideoObject, BreadcrumbList |
| [`prompts/faq-perguntas-das-ias.md`](prompts/faq-perguntas-das-ias.md) | prompt para o ChatGPT ou o Claude listar as perguntas que as pessoas fazem às IAs sobre o seu negócio e montar o FAQ + JSON-LD |
| [`planilha/antes-depois.csv`](planilha/antes-depois.csv) | planilha para anotar cada item antes e depois |
| [`caso-arckhe-club.md`](caso-arckhe-club.md) | o script rodado de verdade no arckhe, com a saída completa |

## Como usar em 5 passos

1. **Baixe o kit.** Botão verde "Code" → "Download ZIP" no GitHub, ou `git clone https://github.com/linnoff88-dev/arckhe-kit-apareca-nas-ias`.
2. **Confira o seu site.** No terminal (testado no Linux; precisa de bash 4 ou mais novo, curl e grep): `bash ferramentas/confere.sh https://seusite.com.br`. Anote o resultado na coluna "antes" da planilha.
3. **Corrija o que deu ❌.** Siga o `checklist.md`: cada item diz onde mexer. Use o `robots/robots.txt` e os modelos da pasta `jsonld/`.
4. **Faça o FAQ.** Cole o prompt de `prompts/faq-perguntas-das-ias.md` no seu assistente de IA, com os seus dados reais, e publique as perguntas e respostas no site.
5. **Confira de novo e avise os buscadores.** Rode o script outra vez, anote o "depois", verifique o site no Google Search Console e no Bing Webmaster Tools e envie o sitemap.

## O processo, do início ao fim

🧠 = você faz · ⚙️ = o script faz

| # | Passo | Comando ou onde | Quem |
|---|---|---|---|
| 1 | Baixar o kit | `git clone https://github.com/linnoff88-dev/arckhe-kit-apareca-nas-ias` | 🧠 |
| 2 | Medir o "antes" | `bash ferramentas/confere.sh https://seusite.com.br` | ⚙️ |
| 3 | Anotar o "antes" | `planilha/antes-depois.csv` | 🧠 |
| 4 | Conferir os itens que o script não vê (Search Console, Bing, velocidade, Sobre, FAQ, links) | `checklist.md` itens 11 a 15 | 🧠 |
| 5 | Ajustar o robots.txt | `robots/robots.txt` → raiz do site | 🧠 |
| 6 | Colar os dados estruturados | `jsonld/*.html` → `<head>` da página | 🧠 |
| 7 | Montar o FAQ com as perguntas reais | `prompts/faq-perguntas-das-ias.md` no seu assistente de IA | 🧠 |
| 8 | Verificar o site e enviar o sitemap | Google Search Console e Bing Webmaster Tools | 🧠 |
| 9 | Medir o "depois" | `bash ferramentas/confere.sh https://seusite.com.br` | ⚙️ |
| 10 | Anotar o "depois" e repetir uma vez por mês | `planilha/antes-depois.csv` | 🧠 |

## O que o kit não promete

O kit tira os obstáculos: o robô consegue entrar, ler e entender quem você é. **Ele não garante que uma IA vai citar o seu site**; quem decide o que citar são elas. O `llms.txt` aparece no checklist como opcional porque é uma proposta, não um padrão oficial. O script lê o HTML que o servidor entrega; o que só aparece depois que a página roda no navegador pode não ser visto por ele nem por alguns robôs.

## Cursos e kits relacionados

Para aprofundar, de graça, no ARCKHÉ AI:

- **Formação ARCKHÉ SEO 4 — Nas IAs (AEO, GEO):** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/
- **ARCKHÉ SEO fundação** (robots, sitemap, Search Console, canônico): https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/
- **ARCKHÉ SEO na prática (vídeos):** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/arckhe-seo-pratica/videos/
- **Kit Quanto Cobrar:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Kit Prompt Fotógrafo:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Desafio 30 Dias:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Kit Sem Aparecer:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Atende Leads:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/

Tudo aberto e gratuito em [arckhe](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias).

## Licença

MIT, © 2026 ARCKHÉ AI. Use, adapte e compartilhe à vontade. Veja [LICENSE](LICENSE).
