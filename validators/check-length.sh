#!/usr/bin/env bash
# Проверяет длину поста. Лимиты по умолчанию для Telegram-hook: 800-1200 знаков.
# Опционально можно передать second arg "hook|story|faq" для других лимитов.

set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <file.md> [hook|story|faq]"
  exit 2
fi

FILE="$1"
TYPE="${2:-hook}"

case "$TYPE" in
  hook)  MIN=800;  MAX=1200 ;;
  story) MIN=1500; MAX=2500 ;;
  faq)   MIN=1000; MAX=2000 ;;
  *) echo "ERROR: unknown type '$TYPE'. Use hook|story|faq." >&2; exit 2 ;;
esac

# Считаем количество символов, исключая markdown-frontmatter и пустые строки.
CONTENT=$(awk '
  BEGIN { in_fm=0; fm_done=0 }
  /^---$/ {
    if (!fm_done) {
      if (!in_fm) { in_fm=1; next }
      else { in_fm=0; fm_done=1; next }
    }
  }
  !in_fm { print }
' "$FILE")

LEN=$(echo -n "$CONTENT" | wc -m | tr -d ' ')

if [ "$LEN" -lt "$MIN" ]; then
  echo "❌ length: $LEN < $MIN (type=$TYPE)"
  exit 1
elif [ "$LEN" -gt "$MAX" ]; then
  echo "❌ length: $LEN > $MAX (type=$TYPE)"
  exit 1
else
  echo "✅ check-length: $LEN (within $MIN-$MAX, type=$TYPE)"
  exit 0
fi
