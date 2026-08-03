#!/bin/sh
LANG_CODE=$(cat .lang_code 2>/dev/null || echo en)
TIKITKO=$(cat .tikitko 2>/dev/null || echo 0)
TITLE=$(cat .title 2>/dev/null || echo "")
DESCRIPTION=$(cat .description 2>/dev/null || echo "")
INPUT="$TRUNK_STAGING_DIR/index.html"
TMP="$INPUT.tmp"

json_escape() {
    printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'
}
NAME=$(json_escape "$TITLE")
DESC=$(json_escape "$DESCRIPTION")

THEME_COLOR=$(sed -n 's/.*<meta name="theme-color" content="\([^"]*\)".*/\1/p' "$INPUT" | head -n1)
[ -n "$THEME_COLOR" ] || THEME_COLOR="#242424"

cat > "$TRUNK_STAGING_DIR/manifest.json" <<EOF
{
    "name": "$NAME",
    "short_name": "$NAME",
    "lang": "$LANG_CODE",
    "icons": [
        {
          "purpose": "maskable",
          "sizes": "512x512",
          "src": "icon512_maskable.png",
          "type": "image/png"
        },
        {
          "purpose": "any",
          "sizes": "512x512",
          "src": "icon512_rounded.png",
          "type": "image/png"
        }
    ],
    "start_url": "/",
    "background_color": "$THEME_COLOR",
    "display": "standalone",
    "scope": "/",
    "theme_color": "$THEME_COLOR",
    "description": "$DESC"
}
EOF

BEACON='<script defer src='\''https://beacon.tikitko.dev/script.min.js'\'' data-cf-beacon='\''{"token": "2d2ff34379204b78885fab3983f265c3"}'\''></script>'

STORAGE="https://storage.tikitko.dev"
PRECONNECT="<link rel=\"preconnect\" href=\"$STORAGE\"><link rel=\"preconnect\" href=\"$STORAGE\" crossorigin=\"anonymous\">"
BOOTSTRAP_CSS="<link rel=\"stylesheet\" href=\"$STORAGE/bootstrap-5.3.8-dist/css/bootstrap.min.css\" integrity=\"sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB\" crossorigin=\"anonymous\">"
BOOTSTRAP_ICONS="<link rel=\"stylesheet\" href=\"$STORAGE/bootstrap-icons-1.13.1/bootstrap-icons.min.css\">"
BOOTSTRAP_JS="<script src=\"$STORAGE/bootstrap-5.3.8-dist/js/bootstrap.bundle.min.js\" integrity=\"sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI\" crossorigin=\"anonymous\"></script>"
FONT_CSS="<link rel=\"stylesheet\" href=\"$STORAGE/exo2/font.css\">"

awk -v lang="$LANG_CODE" -v tikitko="$TIKITKO" -v beacon="$BEACON" \
    -v preconnect="$PRECONNECT" -v bootstrap_css="$BOOTSTRAP_CSS" \
    -v bootstrap_icons="$BOOTSTRAP_ICONS" -v bootstrap_js="$BOOTSTRAP_JS" \
    -v font_css="$FONT_CSS" '{
    sub(/<html /, "<html lang=\"" lang "\" ")
    sub(/<meta property="?og:locale"?>/, "<meta property=\"og:locale\" content=\"" lang "\">")
    if (tikitko == "1") {
        sub(/<link[^>]*bootstrap@5\.3\.8[^>]*>/, bootstrap_css)
        sub(/<link[^>]*bootstrap-icons@1\.13\.1[^>]*>/, bootstrap_icons)
        sub(/<link[^>]*fonts\.googleapis\.com\/css2[^>]*>/, font_css)
        sub(/<script[^>]*bootstrap\.bundle\.min\.js[^>]*><\/script>/, bootstrap_js)
        sub(/<link[^>]*cdn\.jsdelivr\.net[^>]*>/, preconnect)
        gsub(/<link[^>]*fonts\.(googleapis|gstatic)\.com[^>]*>/, "")
        sub(/<\/body>/, beacon "</body>")
    }
    print
}' "$INPUT" > "$TMP" && mv "$TMP" "$INPUT"
