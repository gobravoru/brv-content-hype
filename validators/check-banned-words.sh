#!/usr/bin/env bash
# Проверяет файл на запрещённые слова из knowledge/wiki/concepts/banned-words.md.
# Exit 0 — чисто. Exit 1 — нашли запрещённое.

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

# Извлекаем bullet-строки из banned-words.md (формат: "- «слово»").
# Поддерживаем оба формата кавычек: «» и обычные.
# macOS bash 3.2 не поддерживает mapfile — используем while read
WORDS=()
while IFS= read -r line; do
  word=$(echo "$line" | grep -oE '^[[:space:]]*-[[:space:]]*[«"][^»"]+[»"]' | sed -E 's/^[[:space:]]*-[[:space:]]*[«"]//;s/[»"]$//')
  if [ -n "$word" ]; then
    WORDS+=("$word")
  fi
done < "$BANNED"

if [ ${#WORDS[@]} -eq 0 ]; then
  echo "WARN: no banned words extracted from $BANNED — check format" >&2
fi

FOUND=0
for word in "${WORDS[@]}"; do
  if grep -i -F -- "$word" "$FILE" > /dev/null; then
    echo "❌ banned: $word"
    FOUND=1
  fi
done

if [ "$FOUND" -eq 0 ]; then
  echo "✅ check-banned-words: clean"
  exit 0
else
  exit 1
fi
