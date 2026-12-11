#!/usr/bin/env bash
# confere.sh — Kit "Apareça no Google e no ChatGPT" (ARCKHÉ AI, arckhe, licença MIT)
#
# Confere de fora, sem login e sem API, o que dá para checar automaticamente num site:
#   página: resposta HTTP, title, meta description, H1 único, noindex, canonical, JSON-LD (e os tipos)
#   site:   robots.txt, sitemap, robôs de busca/IA liberados ou bloqueados, llms.txt
#
# Uso:   bash confere.sh https://seusite.com.br [https://seusite.com.br/outra-pagina]
# Precisa só de: bash 4+, curl e grep.
#
# Importante: o script lê o HTML que o servidor entrega (o mesmo que um robô que não roda
# JavaScript recebe). Se o seu site monta o título ou o H1 só no navegador, aqui vai aparecer ❌.
# Legenda: ✅ passou · ❌ falhou · ℹ️ informação ou escolha sua (não conta como falha)

if [ -z "${BASH_VERSINFO:-}" ] || [ "${BASH_VERSINFO[0]}" -lt 4 ]; then
  echo "Este script precisa do bash 4 ou mais novo (testado no Linux)."
  echo "No Mac, o bash que vem de fábrica é o 3.2: instale um bash novo (ex.: pelo Homebrew) e rode com ele."
  exit 2
fi
set -u
shopt -s extglob

if [[ $# -lt 1 || $1 == "-h" || $1 == "--help" ]]; then
  echo "Uso: bash confere.sh https://seusite.com.br [outra-url ...]"
  exit 2
fi
command -v curl >/dev/null || { echo "Precisa do curl instalado."; exit 2; }

UA_NAVEGADOR="Mozilla/5.0 (compatible; confere-arckhe/1.0; +https://linnoff88-dev.github.io/arckhe-kit-apareca-nas-ias)"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

TOTAL_OK=0; TOTAL_FALHA=0; TOTAL_INFO=0
ok()    { echo "  ✅ $*"; ((TOTAL_OK++)); }
falha() { echo "  ❌ $*"; ((TOTAL_FALHA++)); }
info()  { echo "  ℹ️  $*"; ((TOTAL_INFO++)); }

# baixa $1 para o arquivo $2 com o user-agent $3; imprime "codigo tipo"
baixa() {
  local r
  r=$(curl -sL --max-time 25 --connect-timeout 10 -A "${3:-$UA_NAVEGADOR}" -o "$2" \
        -w '%{http_code} %{content_type}' "$1" 2>/dev/null) || true
  [[ -z $r ]] && r="000 -"
  [[ -f $2 ]] || : > "$2"
  echo "$r"
}

# o corpo parece HTML? (servidor que devolve a página inicial no lugar de robots.txt/llms.txt)
parece_html() { grep -qiE '<(!doctype|html|head|body)[ >]' "$1"; }

apara() { local s=$1; s=${s##+([[:space:]])}; s=${s%%+([[:space:]])}; printf '%s' "$s"; }

# tira as tags de um trecho de HTML
sem_tags() {
  local s=$1
  while [[ $s == *"<"*">"* ]]; do s="${s%%<*}${s#*>}"; done
  apara "$s"
}

# ---------- robots.txt: grupo que vale para cada robô (regras do RFC 9309, simplificadas) ----------
# imprime: "liberado|bloqueado <grupo>"  (grupo = proprio | * | nenhum)
avalia_robo() {
  local robo=${1,,} caminho=$2 arq=$3
  local linha chave valor tok em_ua=0 casa=0 estrela=0 tem_proprio=0
  local -a regras_proprio=() regras_estrela=()
  while IFS= read -r linha || [[ -n $linha ]]; do
    linha=${linha%$'\r'}; linha=${linha%%#*}
    [[ $linha == *:* ]] || continue
    chave=$(apara "${linha%%:*}"); chave=${chave,,}
    valor=$(apara "${linha#*:}")
    case $chave in
      user-agent)
        if (( ! em_ua )); then casa=0; estrela=0; fi
        em_ua=1
        tok=${valor,,}; tok=${tok%%/*}; tok=$(apara "$tok")
        if [[ $tok == "$robo" ]]; then casa=1; tem_proprio=1; fi
        [[ $tok == "*" ]] && estrela=1
        ;;
      allow|disallow)
        em_ua=0
        (( casa ))    && regras_proprio+=("$chave $valor")
        (( estrela )) && regras_estrela+=("$chave $valor")
        ;;
      sitemap) ;;
      *) em_ua=0 ;;
    esac
  done < "$arq"

  local -a regras; local grupo
  if (( tem_proprio )); then regras=("${regras_proprio[@]}"); grupo="proprio"
  elif (( ${#regras_estrela[@]} )); then regras=("${regras_estrela[@]}"); grupo="*"
  else echo "liberado nenhum"; return; fi

  # a regra mais longa que casa com o caminho vence; empate = allow
  local r tipo v padrao melhor=-1 decisao="allow"
  for r in "${regras[@]}"; do
    tipo=${r%% *}; v=${r#* }
    [[ $r == "$tipo" ]] && v=""
    [[ -z $v ]] && continue
    padrao=${v//\\/\\\\}; padrao=${padrao//\?/\\?}; padrao=${padrao//\[/\\[}
    if [[ $padrao == *'$' ]]; then padrao=${padrao%'$'}; else padrao="${padrao}*"; fi
    # shellcheck disable=SC2053
    if [[ $caminho == $padrao ]]; then
      if (( ${#v} > melhor )) || { (( ${#v} == melhor )) && [[ $tipo == allow ]]; }; then
        melhor=${#v}; decisao=$tipo
      fi
    fi
  done
  if [[ $decisao == disallow ]]; then echo "bloqueado $grupo"; else echo "liberado $grupo"; fi
}

# ---------------------------------- página ----------------------------------
confere_pagina() {
  local url=$1 arq="$TMP/pagina.html" r codigo tipo
  echo
  echo "📄 Página: $url"
  r=$(baixa "$url" "$arq"); codigo=${r%% *}; tipo=${r#* }
  if [[ $codigo == 200 ]]; then ok "responde 200 ($tipo)"
  else falha "respondeu $codigo (esperado 200)"; return; fi

  # title
  local t
  t=$(grep -oiE '<title[^>]*>[^<]*' "$arq" | grep -m1 .)
  t=$(apara "${t#*>}")
  if [[ -n $t ]]; then
    if (( ${#t} > 65 )); then ok "title (${#t} caracteres; acima de ~65 pode ser cortado): \"$t\""
    else ok "title (${#t} caracteres): \"$t\""; fi
  else falha "title vazio ou ausente"; fi

  # meta description (name antes ou depois de content, aspas simples ou duplas)
  local metas tag d
  metas=$(grep -oiE '<meta[^>]*>' "$arq")
  tag=$(grep -m1 -iE "name=[\"']?description[\"' />]" <<<"$metas")
  d=$(grep -oiE "content=(\"[^\"]*\"|'[^']*')" <<<"$tag" | grep -m1 .)
  d=${d#*=}; (( ${#d} >= 2 )) && d=${d:1:${#d}-2}; d=$(apara "$d")
  if [[ -n $d ]] && (( ${#d} > 160 )); then ok "meta description (${#d} caracteres; acima de ~160 pode ser cortada): \"${d:0:160}…\""
  elif [[ -n $d ]]; then ok "meta description (${#d} caracteres): \"$d\""
  else falha "meta description ausente"; fi

  # noindex
  local rob
  rob=$(grep -m1 -iE "name=[\"']?robots[\"' />]" <<<"$metas")
  if grep -qi 'noindex' <<<"$rob"; then falha "meta robots com noindex: o Google não vai indexar esta página"
  else ok "sem noindex na página"; fi

  # H1
  local n h1
  n=$(grep -oiE '<h1[[:space:]>]' "$arq" | grep -c .)
  h1=$(grep -oiE '<h1[^>]*>[^<]*(<[^/][^>]*>[^<]*|</[^h][^>]*>[^<]*){0,8}</h1>' "$arq" | grep -m1 .)
  h1=$(sem_tags "$h1")
  if (( n == 1 )); then ok "um H1 só: \"${h1:0:120}\""
  elif (( n == 0 )); then falha "nenhum H1 no HTML que o servidor entrega"
  else falha "$n H1 na página (o ideal é um só). Primeiro: \"${h1:0:120}\""; fi

  # canonical
  local can
  can=$(grep -oiE '<link[^>]*>' "$arq" | grep -m1 -iE "rel=[\"']?canonical")
  can=$(grep -oiE "href=(\"[^\"]*\"|'[^']*')" <<<"$can" | grep -m1 .)
  can=${can#*=}; (( ${#can} >= 2 )) && can=${can:1:${#can}-2}
  if [[ -n $can ]]; then ok "canonical: $can"
  else falha "sem link canonical (diz ao Google qual endereço é o oficial)"; fi

  # JSON-LD
  local blocos nb tipos tp lista=""
  blocos=$(grep -oiE "<script[^>]*application/ld\+json[^>]*>[^<]*" "$arq")
  nb=$(grep -c . <<<"$blocos")
  [[ -z $blocos ]] && nb=0
  if (( nb > 0 )); then
    declare -A vistos=()
    tipos=$(grep -oE '"@type"[[:space:]]*:[[:space:]]*("[^"]*"|\[[^]]*\])' <<<"$blocos" | grep -oE '"[A-Za-z]+"')
    while IFS= read -r tp; do
      [[ -z $tp ]] && continue; tp=${tp//\"/}
      [[ -n ${vistos[$tp]:-} ]] && continue
      vistos[$tp]=1; lista+="${lista:+, }$tp"
    done <<<"$tipos"
    ok "JSON-LD: $nb bloco(s); tipos: ${lista:-não identificados}"
  else
    falha "nenhum dado estruturado JSON-LD na página"
  fi
}

# ---------------------------------- site ----------------------------------
confere_site() {
  local origem=$1 caminho=$2 arq="$TMP/robots.txt" r codigo tipo tem_robots=0
  echo
  echo "🌐 Site: $origem"

  r=$(baixa "$origem/robots.txt" "$arq"); codigo=${r%% *}; tipo=${r#* }
  if [[ $codigo == 200 ]] && ! parece_html "$arq"; then ok "robots.txt existe ($origem/robots.txt)"; tem_robots=1
  elif [[ $codigo == 200 ]]; then falha "robots.txt responde, mas devolve uma página HTML (não é um robots.txt de verdade)"; : > "$arq"
  else falha "robots.txt não encontrado (HTTP $codigo)"; : > "$arq"; fi

  # sitemap: o que o robots.txt aponta; se não houver, /sitemap.xml
  local sm lista_sm=() s sarq="$TMP/sitemap.xml" achou=0 nloc
  while IFS= read -r sm; do
    sm=$(apara "${sm#*:}"); sm=${sm%$'\r'}; [[ -n $sm ]] && lista_sm+=("$sm")
  done < <(grep -iE '^[[:space:]]*sitemap[[:space:]]*:' "$arq")
  if (( ${#lista_sm[@]} == 0 )); then lista_sm=("$origem/sitemap.xml"); fi
  for s in "${lista_sm[@]}"; do
    r=$(baixa "$s" "$sarq"); codigo=${r%% *}
    if [[ $codigo == 200 ]] && grep -qiE '<(urlset|sitemapindex)' "$sarq"; then
      nloc=$(grep -oi '<loc>' "$sarq" | grep -c .)
      ok "sitemap válido: $s ($nloc endereço(s) listados)"; achou=1; break
    fi
  done
  (( achou )) || falha "sitemap não encontrado ou inválido (tentei: ${lista_sm[*]})"
  if (( tem_robots )) && ! grep -qiE '^[[:space:]]*sitemap[[:space:]]*:' "$arq"; then
    info "o robots.txt não tem a linha Sitemap: (recomendado acrescentar)"
  fi

  # robôs: busca e leitura a pedido (bloquear = sumir das respostas)
  echo "  — Robôs de busca e de leitura a pedido (bloquear = sumir das respostas):"
  local robo res est grupo
  for robo in Googlebot Bingbot OAI-SearchBot ChatGPT-User PerplexityBot Perplexity-User Claude-SearchBot Claude-User; do
    res=$(avalia_robo "$robo" "$caminho" "$arq"); est=${res%% *}; grupo=${res#* }
    case $grupo in proprio) grupo="regra própria";; "*") grupo="regra geral *";; *) grupo="sem regra";; esac
    if [[ $est == liberado ]]; then ok "$robo liberado em $caminho ($grupo)"
    else falha "$robo BLOQUEADO em $caminho ($grupo)"; fi
  done

  # robôs de treino: escolha de negócio, não falha
  echo "  — Robôs de treino (liberar ou não é escolha sua; bloquear não tira você da busca):"
  for robo in GPTBot ClaudeBot Google-Extended; do
    res=$(avalia_robo "$robo" "$caminho" "$arq"); est=${res%% *}; grupo=${res#* }
    case $grupo in proprio) grupo="regra própria";; "*") grupo="regra geral *";; *) grupo="sem regra";; esac
    info "$robo: $est ($grupo)"
  done

  # CDN / firewall: o robots.txt pede, a CDN impõe. Teste simples, só indício.
  echo "  — A porta de verdade (CDN/firewall), teste rápido com o nome do robô:"
  local ua cod
  for ua in "OAI-SearchBot/1.3" "PerplexityBot/1.0" "ChatGPT-User/1.0"; do
    cod=$(curl -sL -o /dev/null --max-time 20 -A "Mozilla/5.0 (compatible; $ua)" -w '%{http_code}' "$origem$caminho" 2>/dev/null)
    [[ -z $cod ]] && cod=000
    if [[ $cod =~ ^(200|301|302|304|307|308)$ ]]; then info "fingindo ser ${ua%%/*}: HTTP $cod (indício: a CDN não barra pelo nome)"
    else info "fingindo ser ${ua%%/*}: HTTP $cod (possível bloqueio na CDN/firewall; confira o painel)"; fi
  done
  echo "     (é só indício: o robô de verdade vem de IPs próprios, e a CDN pode tratá-lo diferente)"

  # llms.txt: proposta, não padrão oficial
  local larq="$TMP/llms.txt"
  r=$(baixa "$origem/llms.txt" "$larq"); codigo=${r%% *}
  if [[ $codigo == 200 ]] && ! parece_html "$larq" && [[ -s $larq ]]; then
    info "llms.txt existe (opcional: é uma proposta, não um padrão oficial; nenhuma IA promete ler)"
  else
    info "llms.txt não existe (opcional: é uma proposta, não um padrão oficial; não conta como falha)"
  fi
}

# ---------------------------------- principal ----------------------------------
echo "confere.sh — Kit Apareça no Google e no ChatGPT (ARCKHÉ AI)"
echo "Data: $(date '+%d/%m/%Y %H:%M %Z')"

primeira=1
for URL in "$@"; do
  [[ $URL =~ ^https?:// ]] || URL="https://$URL"
  if [[ $URL =~ ^(https?://[^/?#]+)(.*)$ ]]; then
    ORIGEM=${BASH_REMATCH[1]}; resto=${BASH_REMATCH[2]}
  else echo "URL inválida: $URL"; exit 2; fi
  CAMINHO=${resto%%#*}; [[ -z $CAMINHO ]] && CAMINHO="/"
  if (( primeira )); then confere_site "$ORIGEM" "$CAMINHO"; primeira=0; fi
  confere_pagina "$URL"
done

echo
echo "Resumo: ✅ $TOTAL_OK · ❌ $TOTAL_FALHA · ℹ️  $TOTAL_INFO (informativo)"
echo "Não dá para checar por aqui: Search Console, Bing Webmaster, velocidade, página Sobre, FAQ e links internos. Veja o checklist.md."
(( TOTAL_FALHA == 0 ))
