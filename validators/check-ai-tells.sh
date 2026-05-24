#!/usr/bin/env bash
# Проверяет файл на AI-tell фразы (типовые обороты ИИ-генерации).
# Источник истины — секция "AI-tells" в knowledge/wiki/concepts/banned-words.md.

set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <file.md>"
  exit 2
fi

FILE="$1"
BANNED="knowledge/wiki/concepts/banned-words.md"

if [ ! -f "$BANNED" ]; then
  echo "ERROR: banned-words.md not found at $BANNED" >&2
  exit 2
fi

# Извлекаем bullet'ы только из секции "## AI-tells" — до следующего "## ".
# macOS bash 3.2 не поддерживает mapfile — используем while read
WORDS=()
while IFS= read -r line; do
  word=$(echo "$line" | grep -oE '^[[:space:]]*-[[:space:]]*[«"][^»"]+[»"]' | sed -E 's/^[[:space:]]*-[[:space:]]*[«"]//;s/[»"]$//')
  if [ -n "$word" ]; then
    WORDS+=("$word")
  fi
done < <(
  awk '
    /^## AI-tells/ { in_section=1; next }
    /^## / && in_section { in_section=0 }
    in_section
  ' "$BANNED"
)

if [ ${#WORDS[@]} -eq 0 ]; then
  echo "WARN: no AI-tells extracted — check banned-words.md AI-tells section" >&2
fi

FOUND=0
for word in "${WORDS[@]}"; do
  if grep -i -F -- "$word" "$FILE" > /dev/null; then
    echo "❌ AI-tell: $word"
    FOUND=1
  fi
done

if [ "$FOUND" -eq 0 ]; then
  echo "✅ check-ai-tells: clean"
  exit 0
else
  exit 1
fi
