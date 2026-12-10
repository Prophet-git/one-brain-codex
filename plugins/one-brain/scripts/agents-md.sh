#!/bin/sh
# Deja las reglas de One Brain en el AGENTS.md global de Codex, como el instalador las deja en
# ~/.claude/CLAUDE.md. Lo corre el arranque (session-start.sh).
#
# - El bloque va entre sus marcadores (<!-- one-brain:reglas vN --> y <!-- /one-brain:reglas -->).
#   Lo demás del archivo no se toca.
# - Idempotente: si el bloque ya es el de esta versión, no escribe nada.
# - No toca el archivo si hay un marcador abierto sin cerrar, un cierre antes de la apertura o más
#   de un bloque, ni si ya tiene reglas de One Brain pegadas a mano sin marcadores (brain_context y
#   brain_save, el mismo criterio que el doctor): dos juegos de reglas pueden contradecirse.
# - Si la persona sacó el bloque después de que lo pusimos, no lo vuelve a poner: la marca
#   ${XDG_CONFIG_HOME:-~/.config}/one-brain/agents-md-escrito dice que ya se puso una vez.
# - Escribe A TRAVÉS del archivo (cat >), no con mv: un symlink a un repo de dotfiles sigue siendo
#   symlink y el archivo conserva sus permisos. Antes deja una copia en AGENTS.md.bak-onebrain.
#
# Silencioso ante cualquier fallo: nunca frena el arranque.
DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BLOQUE="$DIR/../agents-md/one-brain.md"
[ -r "$BLOQUE" ] || exit 0

# La carpeta de Codex, en el mismo orden que ob_host_config_dir (core/scripts/state-dir.sh) más
# CODEX_HOME, que es como Codex la cambia: explícita, la del programa, la que sale de dónde está
# instalado el paquete (<config>/plugins/cache/...) y, si no, la de siempre.
if [ -n "${OB_HOST_CONFIG_DIR:-}" ]; then CODEX_DIR="$OB_HOST_CONFIG_DIR"
elif [ -n "${CODEX_HOME:-}" ]; then CODEX_DIR="$CODEX_HOME"
else
  case "$DIR" in
    */plugins/cache/*) CODEX_DIR="${DIR%%/plugins/cache/*}" ;;
    *) CODEX_DIR="$HOME/.codex" ;;
  esac
fi
DESTINO="$CODEX_DIR/AGENTS.md"
MARCA_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/one-brain"
MARCA="$MARCA_DIR/agents-md-escrito"
INI='<!-- one-brain:reglas'
FIN='<!-- /one-brain:reglas -->'

n_ini=0; n_fin=0
if [ -f "$DESTINO" ]; then
  n_ini=$(grep -c -F "$INI" "$DESTINO" 2>/dev/null || true)
  n_fin=$(grep -c -F "$FIN" "$DESTINO" 2>/dev/null || true)
fi
n_ini=${n_ini:-0}; n_fin=${n_fin:-0}

TMP=$(mktemp "${TMPDIR:-/tmp}/onebrain-agents.XXXXXX") || exit 0
trap 'rm -f "$TMP"' EXIT

if [ "$n_ini" -eq 0 ] && [ "$n_fin" -eq 0 ]; then
  # No está: se pone sólo si nunca se puso (si la persona lo sacó, se respeta) y si no hay reglas
  # de One Brain pegadas a mano.
  [ -e "$MARCA" ] && exit 0
  if [ -f "$DESTINO" ] && grep -q 'brain_context' "$DESTINO" && grep -q 'brain_save' "$DESTINO"; then exit 0; fi
  mkdir -p "$CODEX_DIR" || exit 0
  if [ -s "$DESTINO" ]; then
    # Si el archivo no termina en salto de línea, se lo agrega antes del renglón en blanco.
    { cat "$DESTINO"; [ -n "$(tail -c 1 "$DESTINO")" ] && printf '\n'; printf '\n'; cat "$BLOQUE"; } > "$TMP" || exit 0
  else
    cat "$BLOQUE" > "$TMP" || exit 0
  fi
elif [ "$n_ini" -eq 1 ] && [ "$n_fin" -eq 1 ]; then
  # Está una vez: se reemplaza en su lugar. El cierre tiene que venir después de la apertura.
  awk -v ini="$INI" -v fin="$FIN" -v bloque="$BLOQUE" '
    BEGIN { estado = 0 }
    estado == 0 && index($0, ini) == 1 { while ((getline l < bloque) > 0) print l; estado = 1; next }
    estado == 1 { if (index($0, fin) == 1) estado = 2; next }
    index($0, fin) == 1 { exit 3 }
    { print }
    END { if (estado != 2) exit 3 }
  ' "$DESTINO" > "$TMP" || exit 0
else
  exit 0
fi

if [ ! -f "$DESTINO" ] || ! cmp -s "$TMP" "$DESTINO"; then
  [ -f "$DESTINO" ] && { cp "$DESTINO" "$DESTINO.bak-onebrain" || exit 0; }
  cat "$TMP" > "$DESTINO" || exit 0
fi
mkdir -p "$MARCA_DIR" && : > "$MARCA"
exit 0
