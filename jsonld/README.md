# Modelos JSON-LD (dados estruturados)

JSON-LD é um bloco escondido no código da página que descreve, num formato que as máquinas leem, o que a página já diz em texto: quem é a empresa, onde fica, quais as perguntas e respostas, qual o curso, qual o vídeo.

## Como usar (3 passos)

1. Abra o modelo que combina com a sua página (tabela abaixo).
2. Troque todo valor que começa com `TROQUE` pelo seu dado real. Apague os campos que você não tem (cuidado com as vírgulas: a última linha de cada bloco não leva vírgula).
3. Cole o arquivo `.html` inteiro dentro do `<head>` da página (no WordPress, Wix e similares: "código personalizado no cabeçalho" ou plugin de SEO). Depois confira em validator.schema.org.

| Arquivo | Para qual página |
|---|---|
| `organization.html` | empresa, marca ou criador sem endereço de atendimento (página inicial ou "Sobre") |
| `localbusiness.html` | negócio com endereço físico ou área de atendimento (loja, oficina, consultório) |
| `faqpage.html` | página com perguntas e respostas visíveis |
| `course.html` | página de um curso |
| `videoobject.html` | página com um vídeo próprio |
| `breadcrumblist.html` | qualquer página interna (o "caminho de migalhas": Início › Serviços › Conserto) |

Os comentários (`<!-- ... -->`) ficam fora do bloco `<script>`, porque JSON não aceita comentário. O que está dentro do `<script>` é JSON válido, conferido com `python3 -m json.tool`.

## As regras que valem para todos

- **Repita o que está na página.** Se o telefone no JSON-LD não está escrito na página, tire. Dado que não bate com o texto visível pode ser ignorado e confunde.
- **Não existe JSON-LD "para IA".** O bloco ajuda porque deixa claro o que o texto já diz, para buscadores e IAs.
- **FAQPage:** desde 07/05/2026 o Google não mostra mais o destaque de FAQ no resultado. O bloco continua válido; use só com perguntas reais e visíveis.
- Um `LocalBusiness` já é um tipo de `Organization`: use um ou outro na mesma página, não os dois para a mesma empresa.

Aprofundar: [ARCKHÉ SEO 4 — Nas IAs](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/), aula [AEO e GEO sem mito](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/aulas/aeo-geo-sem-mito/).
