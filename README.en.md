# Kit Apareça no Google e no ChatGPT

[![Kit Apareça no Google e no ChatGPT](capa/capa.png)](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/en/)

**Make your website easy to find on Google and easy for ChatGPT, Gemini, Perplexity and Claude to read, without being a programmer.** A free kit from ARCKHÉ AI, with a checklist, ready-to-use templates and a script that checks your website for you.

🎬 Video: https://www.youtube.com/watch?v=sadAWdoaq0Q

📖 Guide: https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/en/

[🇧🇷 Português](README.md) · 🇺🇸 English · [🇪🇸 Español](README.es.md)

## What it is

A free kit from ARCKHÉ AI for anyone who has a website and wants to be found when someone searches on Google or asks ChatGPT, Gemini, Perplexity, or Claude. It removes the obstacles that keep these bots from getting in, reading, and understanding who you are: a 15-item checklist (each with how to check it and how to fix it), a script that automatically checks 10 of those items and marks them ✅ or ❌, and ready-made templates to fix them. No programming required; to run the script, all you need is a computer with Linux. The kit does not guarantee that an AI will cite you: that decision is up to them.

## Who it's for

For anyone who has a website and wants to be found: small business owners, content creators, freelancers, independent professionals. You don't need to know how to code. If you can edit your website (WordPress, Wix, Shopify, Hostinger or another), you can use the kit.

## What's in the kit

| File | What it's for |
|---|---|
| [`checklist.md`](checklist.md) | 15 items, each with "how to check" (1 click or 1 command) and "how to fix" |
| [`ferramentas/confere.sh`](ferramentas/confere.sh) | script that automatically checks the checkable items and prints a ✅/❌ report |
| [`robots/robots.txt`](robots/robots.txt) | commented template: allows AI search and reading, and leaves training up to you |
| [`jsonld/`](jsonld/) | 6 ready-to-use, valid structured data templates: Organization, LocalBusiness, FAQPage, Course, VideoObject, BreadcrumbList |
| [`prompts/faq-perguntas-das-ias.md`](prompts/faq-perguntas-das-ias.md) | prompt for ChatGPT or Claude to list the questions people ask AIs about your business and build the FAQ + JSON-LD |
| [`planilha/antes-depois.csv`](planilha/antes-depois.csv) | spreadsheet to record each item before and after |
| [`caso-arckhe-club.md`](caso-arckhe-club.md) | the script actually run on arckhe, with the full output |

## How to use it in 5 steps

1. **Download the kit.** Green "Code" button → "Download ZIP" on GitHub, or `git clone https://github.com/linnoff88-dev/arckhe-kit-apareca-nas-ias`.
2. **Check your website.** In the terminal (tested on Linux; needs bash 4 or newer, curl and grep): `bash ferramentas/confere.sh https://seusite.com.br`. Record the result in the "before" column of the spreadsheet.
3. **Fix whatever got ❌.** Follow `checklist.md`: each item tells you where to make changes. Use `robots/robots.txt` and the templates in the `jsonld/` folder.
4. **Build the FAQ.** Paste the prompt from `prompts/faq-perguntas-das-ias.md` into your AI assistant, with your real information, and publish the questions and answers on your website.
5. **Check again and notify the search engines.** Run the script again, record the "after", verify your website in Google Search Console and Bing Webmaster Tools, and submit the sitemap.

## The process, from start to finish

🧠 = you do it · ⚙️ = the script does it

| # | Step | Command or where | Who |
|---|---|---|---|
| 1 | Download the kit | `git clone https://github.com/linnoff88-dev/arckhe-kit-apareca-nas-ias` | 🧠 |
| 2 | Measure the "before" | `bash ferramentas/confere.sh https://seusite.com.br` | ⚙️ |
| 3 | Record the "before" | `planilha/antes-depois.csv` | 🧠 |
| 4 | Check the items the script can't see (Search Console, Bing, speed, About, FAQ, links) | `checklist.md` items 11 to 15 | 🧠 |
| 5 | Adjust robots.txt | `robots/robots.txt` → site root | 🧠 |
| 6 | Paste the structured data | `jsonld/*.html` → the page's `<head>` | 🧠 |
| 7 | Build the FAQ with real questions | `prompts/faq-perguntas-das-ias.md` in your AI assistant | 🧠 |
| 8 | Verify the website and submit the sitemap | Google Search Console and Bing Webmaster Tools | 🧠 |
| 9 | Measure the "after" | `bash ferramentas/confere.sh https://seusite.com.br` | ⚙️ |
| 10 | Record the "after" and repeat once a month | `planilha/antes-depois.csv` | 🧠 |

## What the kit doesn't promise

The kit removes the obstacles: the bot can get in, read and understand who you are. **It doesn't guarantee that an AI will cite your website**; the AIs decide what to cite. `llms.txt` appears in the checklist as optional because it's a proposal, not an official standard. The script reads the HTML the server delivers; anything that only appears after the page runs in the browser may not be seen by it or by some bots.

## Related courses and kits

To go deeper, for free, at ARCKHÉ AI:

- **Formação ARCKHÉ SEO 4 — Nas IAs (AEO, GEO):** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-ias-v72/
- **ARCKHÉ SEO fundação** (robots, sitemap, Search Console, canonical): https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/formacao-arckhe-seo-fundacao-v72/
- **ARCKHÉ SEO na prática (videos):** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/arckhe-seo-pratica/videos/
- **Kit Quanto Cobrar:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Kit Prompt Fotógrafo:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Desafio 30 Dias:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Kit Sem Aparecer:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/
- **Atende Leads:** https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias/guia/

Everything is open and free at [arckhe](https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias).

## License

MIT, © 2026 ARCKHÉ AI. Use, adapt and share freely. See [LICENSE](LICENSE).
