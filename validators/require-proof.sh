#!/usr/bin/env bash
# Проверяет наличие proof-point: цитата, метрика или ссылка на источник.

set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <file.md>"
  exit 2
fi

FILE="$1"
CONTENT=$(cat "$FILE")

HAS_QUOTE=0
HAS_METRIC=0
HAS_SOURCELINK=0

# Цитата 30+ знаков в кавычках «...»
if echo "$CONTENT" | grep -qoE '«[^»]{30,}»'; then HAS_QUOTE=1; fi

# Метрика: число + единица
if echo "$CONTENT" | grep -qiE '[0-9]+[[:space:]]*(руб|%|мин|клиент|тренер|записи|раз|тренировк)'; then HAS_METRIC=1; fi

# Wikilink на источник
if echo "$CONTENT" | grep -qE '\[\[(interviews|sources)/'; then HAS_SOURCELINK=1; fi

SUM=$((HAS_QUOTE + HAS_METRIC + HAS_SOURCELINK))

if [ "$SUM" -eq 0 ]; then
  echo "❌ require-proof: no quote, metric, or source link found"
  exit 1
else
  echo "✅ require-proof: quote=$HAS_QUOTE metric=$HAS_METRIC sourcelink=$HAS_SOURCELINK"
  exit 0
fi
