# Kit Apareça no Google e no ChatGPT

[![Kit Apareça no Google e no ChatGPT](capa/capa.png)](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/es/)

**Haz que tu sitio sea fácil de encontrar en Google y fácil de leer para ChatGPT, Gemini, Perplexity y Claude, sin ser programador.** Kit gratuito de ARCKHÉ AI, con checklist, plantillas listas y un script que revisa tu sitio por sí solo.

🎬 Video: https://www.youtube.com/watch?v=sadAWdoaq0Q

📖 Guía: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/es/

[🇧🇷 Português](README.md) · [🇺🇸 English](README.en.md) · 🇪🇸 Español

## Qué es

Un kit gratuito de ARCKHÉ AI para quien tiene un sitio web y quiere ser encontrado cuando alguien busca en Google o le pregunta a ChatGPT, a Gemini, a Perplexity o a Claude. Elimina los obstáculos que impiden que estos robots entren, lean y entiendan quién eres: un checklist de 15 puntos (cada uno con cómo verificarlo y cómo corregirlo), un script que verifica por sí solo 10 de esos puntos y marca ✅ o ❌, y plantillas listas para corregir. No necesitas programar; para ejecutar el script, basta con una computadora con Linux. El kit no garantiza que una IA te vaya a citar: son ellas las que deciden.

## Para quién es

Para quien tiene un sitio web y quiere que lo encuentren: dueños de pequeños negocios, creadores de contenido, freelancers y profesionales independientes. No necesitas saber programar. Si puedes editar tu sitio (WordPress, Wix, Shopify, Hostinger u otro), puedes usar el kit.

## Qué incluye el kit

| Archivo | Para qué sirve |
|---|---|
| [`checklist.md`](checklist.md) | 15 ítems, cada uno con "cómo comprobarlo" (1 clic o 1 comando) y "cómo corregirlo" |
| [`ferramentas/confere.sh`](ferramentas/confere.sh) | script que revisa por sí solo los ítems comprobables e imprime un informe ✅/❌ |
| [`robots/robots.txt`](robots/robots.txt) | plantilla comentada: permite la búsqueda y la lectura de las IA, y deja el entrenamiento a tu elección |
| [`jsonld/`](jsonld/) | 6 plantillas de datos estructurados listas y válidas: Organization, LocalBusiness, FAQPage, Course, VideoObject, BreadcrumbList |
| [`prompts/faq-perguntas-das-ias.md`](prompts/faq-perguntas-das-ias.md) | prompt para que ChatGPT o Claude enumere las preguntas que la gente hace a las IA sobre tu negocio y arme el FAQ + JSON-LD |
| [`planilha/antes-depois.csv`](planilha/antes-depois.csv) | hoja de cálculo para anotar cada ítem antes y después |
| [`caso-arckhe-club.md`](caso-arckhe-club.md) | el script ejecutado de verdad en arckhe, con la salida completa |

## Cómo usarlo en 5 pasos

1. **Descarga el kit.** Botón verde "Code" → "Download ZIP" en GitHub, o `git clone https://github.com/linnoff88-dev/arckhe-kit-apareca-nas-ias`.
2. **Revisa tu sitio.** En la terminal (probado en Linux; necesita bash 4 o más nuevo, curl y grep): `bash ferramentas/confere.sh https://seusite.com.br`. Anota el resultado en la columna "antes" de la hoja de cálculo.
3. **Corrige lo que dio ❌.** Sigue el `checklist.md`: cada ítem indica dónde hacer el cambio. Usa el `robots/robots.txt` y las plantillas de la carpeta `jsonld/`.
4. **Crea el FAQ.** Pega el prompt de `prompts/faq-perguntas-das-ias.md` en tu asistente de IA, con tus datos reales, y publica las preguntas y respuestas en el sitio.
5. **Revisa de nuevo y avisa a los buscadores.** Ejecuta el script otra vez, anota el "después", verifica el sitio en Google Search Console y en Bing Webmaster Tools y envía el sitemap.

## El proceso, de principio a fin

🧠 = lo haces tú · ⚙️ = lo hace el script

| # | Paso | Comando o dónde | Quién |
|---|---|---|---|
| 1 | Descargar el kit | `git clone https://github.com/linnoff88-dev/arckhe-kit-apareca-nas-ias` | 🧠 |
| 2 | Medir el "antes" | `bash ferramentas/confere.sh https://seusite.com.br` | ⚙️ |
| 3 | Anotar el "antes" | `planilha/antes-depois.csv` | 🧠 |
| 4 | Revisar los ítems que el script no ve (Search Console, Bing, velocidad, Acerca de, FAQ, enlaces) | `checklist.md` ítems 11 a 15 | 🧠 |
| 5 | Ajustar el robots.txt | `robots/robots.txt` → raíz del sitio | 🧠 |
| 6 | Pegar los datos estructurados | `jsonld/*.html` → `<head>` de la página | 🧠 |
| 7 | Armar el FAQ con las preguntas reales | `prompts/faq-perguntas-das-ias.md` en tu asistente de IA | 🧠 |
| 8 | Verificar el sitio y enviar el sitemap | Google Search Console y Bing Webmaster Tools | 🧠 |
| 9 | Medir el "después" | `bash ferramentas/confere.sh https://seusite.com.br` | ⚙️ |
| 10 | Anotar el "después" y repetir una vez al mes | `planilha/antes-depois.csv` | 🧠 |

## Lo que el kit no promete

El kit quita los obstáculos: el robot puede entrar, leer y entender quién eres. **No garantiza que una IA vaya a citar tu sitio**; quienes deciden qué citar son ellas. El `llms.txt` aparece en el checklist como opcional porque es una propuesta, no un estándar oficial. El script lee el HTML que entrega el servidor; lo que solo aparece después de que la página se ejecuta en el navegador puede no ser visto por él ni por algunos robots.

## Cursos y kits relacionados

Para profundizar, gratis, en ARCKHÉ AI:

- **Formação ARCKHÉ SEO 4 — Nas IAs (AEO, GEO):** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/
- **ARCKHÉ SEO fundação** (robots, sitemap, Search Console, canónico): https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/
- **ARCKHÉ SEO na prática (vídeos):** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/arckhe-seo-pratica/videos/
- **Kit Quanto Cobrar:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Kit Prompt Fotógrafo:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Desafio 30 Dias:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Kit Sem Aparecer:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Atende Leads:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/

Todo abierto y gratuito en [arckhe](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias).

## Licencia

MIT, © 2026 ARCKHÉ AI. Úsalo, adáptalo y compártelo libremente. Consulta [LICENSE](LICENSE).
