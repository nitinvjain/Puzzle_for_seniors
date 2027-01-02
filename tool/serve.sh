#!/usr/bin/env bash
#
# Build the site and serve it locally, laid out exactly as it is deployed.
#
# Two things make a Flutter web build refuse to start when you open it by
# hand, and this script exists because both of them cost an afternoon:
#
#   1. A Flutter web build cannot run from a file:// URL. The page needs an
#      HTTP origin before it is allowed to fetch main.dart.js and the
#      CanvasKit wasm. Double-clicking build/web/index.html does not fail --
#      it sits on the loading screen for as long as you are willing to wait.
#
#   2. The deployed app lives at /play/, so it is built with
#      --base-href "/play/" and looks for its own files there. Served from
#      anywhere else it finds nothing, and hangs in the same silent way.
#      A relative base href is not a way out: the Flutter CLI rejects any
#      value that does not start and end with a slash.
#
# So this assembles the same tree the Pages workflow assembles -- the
# landing page at the root, the app under /play/ -- and serves it over
# HTTP. If it works here it will work deployed.
#
#   tool/serve.sh                 build everything, serve on :8000
#   tool/serve.sh --app           just the app, at the root, faster
#   tool/serve.sh --no-build      re-serve what was built last time
#   tool/serve.sh --port 9000     somewhere else
#
# Keep this in step with .github/workflows/web.yml; they do the same job
# and drifting apart is how "works on my machine" starts.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/build/local-site"     # under build/, so .gitignore already has it
PORT=8000
BUILD=1
APP_ONLY=0

while [ $# -gt 0 ]; do
  case "$1" in
    --app|--app-only) APP_ONLY=1; shift ;;
    --no-build)       BUILD=0; shift ;;
    --port)           PORT="${2:?--port needs a number}"; shift 2 ;;
    -h|--help)        sed -n '3,30p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "serve.sh: unknown argument '$1' (try --help)" >&2; exit 2 ;;
  esac
done

# --- what we need ----------------------------------------------------------
if [ "$BUILD" = 1 ] && ! command -v flutter >/dev/null 2>&1; then
  echo "serve.sh: flutter is not on PATH. Add it, or use --no-build to serve the last build." >&2
  exit 1
fi

PY=""
for c in python3 python; do
  command -v "$c" >/dev/null 2>&1 && { PY="$c"; break; }
done
[ -n "$PY" ] || { echo "serve.sh: need python3 to serve. Install it, or run 'flutter run -d chrome' instead." >&2; exit 1; }

# --- a free port -----------------------------------------------------------
free_port() {
  "$PY" - "$1" <<'EOF'
import socket, sys
p = int(sys.argv[1])
for _ in range(50):
    s = socket.socket()
    try:
        s.bind(('127.0.0.1', p)); s.close(); print(p); break
    except OSError:
        s.close(); p += 1
else:
    sys.exit(1)
EOF
}
NEWPORT="$(free_port "$PORT")" || { echo "serve.sh: no free port near $PORT." >&2; exit 1; }
[ "$NEWPORT" = "$PORT" ] || echo "serve.sh: port $PORT is busy, using $NEWPORT."
PORT="$NEWPORT"

cd "$ROOT"

# --- build and assemble ----------------------------------------------------
if [ "$BUILD" = 1 ]; then
  if [ "$APP_ONLY" = 1 ]; then
    echo "==> flutter build web  (base href /, app only)"
    flutter build web --release
  else
    echo "==> flutter build web  (base href /play/, as deployed)"
    flutter build web --release --base-href "/play/"
  fi
fi

[ -f build/web/index.html ] || {
  echo "serve.sh: build/web is empty. Drop --no-build, or run flutter build web first." >&2
  exit 1; }

# The commonest way to waste ten minutes here is to serve a build whose base
# href disagrees with where it is being served from: the page loads, the
# loading screen appears, and nothing else ever happens. That is silent, so
# say it out loud instead.
WANT="/play/"; [ "$APP_ONLY" = 1 ] && WANT="/"
HAVE="$(sed -n 's/.*<base href="\([^"]*\)">.*/\1/p' build/web/index.html | head -1)"
if [ -n "$HAVE" ] && [ "$HAVE" != "$WANT" ]; then
  echo "serve.sh: build/web was built for base href '$HAVE', but this layout serves it at '$WANT'." >&2
  echo "          Served as is, it would sit on the loading screen forever. Rebuild with:" >&2
  if [ "$APP_ONLY" = 1 ]; then
    echo "            flutter build web --release" >&2
  else
    echo "            flutter build web --release --base-href \"/play/\"" >&2
  fi
  exit 1
fi

rm -rf "$OUT"; mkdir -p "$OUT"
if [ "$APP_ONLY" = 1 ]; then
  cp -r build/web/. "$OUT"/
else
  cp -r site/. "$OUT"/
  mkdir -p "$OUT/play"
  cp -r build/web/. "$OUT/play"/
  # the same three assertions the workflow makes, so a half-built tree is
  # caught here rather than looked at for ten minutes
  [ -f "$OUT/index.html" ]            || { echo "serve.sh: landing page missing." >&2; exit 1; }
  [ -f "$OUT/play/flutter_bootstrap.js" ] || { echo "serve.sh: app build missing." >&2; exit 1; }
  [ -f "$OUT/CNAME" ]                 || echo "serve.sh: note, site/CNAME is missing (only matters when deployed)."
fi

# --- serve -----------------------------------------------------------------
URL="http://localhost:$PORT/"
echo
echo "    फुरसतगंज is at  $URL"
[ "$APP_ONLY" = 1 ] || echo "    the app itself at  ${URL}play/"
echo "    Ctrl-C to stop."
echo

# Open a browser if there is an obvious way to, but never fail over it.
( sleep 1
  if command -v xdg-open >/dev/null 2>&1; then xdg-open "$URL" >/dev/null 2>&1 || true
  elif command -v open  >/dev/null 2>&1; then open "$URL"      >/dev/null 2>&1 || true
  fi ) &

exec "$PY" -m http.server "$PORT" --bind 127.0.0.1 --directory "$OUT"
