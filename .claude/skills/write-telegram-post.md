---
name: write-telegram-post
description: Написать пост для Telegram-канала Bravo по брифу из Linear.
---

# Skill — Write Telegram post (Hype)

## Контекст

Hype получает issue в Linear с брифом. Цель — black-and-white готовый черновик, который пройдёт code gates и понравится Steve + Артёму.

## Шаги

### 1. Подготовка

- Открыть issue полностью. Перечитать бриф.
- Открыть `knowledge/wiki/concepts/brand-voice.md` и `positioning.md`. Освежить.
- Открыть нужную страницу ICP-сегмента: `knowledge/wiki/entities/icp/<segment>.md`.
- Открыть `knowledge/wiki/concepts/hook-formulas.md` — выбрать подходящий тип hook'а.
- Открыть `knowledge/wiki/concepts/proof-points.md` или конкретный raw-источник из брифа.

### 2. Ресёрч (если нужен)

Если по теме нужен дополнительный контекст — использовать skill [[research-topic]] (Exa MCP). Сохранять найденное в `knowledge/raw/sources/YYYY-MM-DD-<slug>.md`.

### 3. Драфт

- Написать черновик в `drafts/YYYY-MM-DD-<linear-id>-<slug>.md`.
- **Hook в первых 2 строках** — без долгих интро.
- Длина — по брифу (для hook 800-1200, story 1500-2500, faq 1000-2000 знаков).
- **Один абзац — одна мысль.** Короткие предложения.
- **Конкретика > общие слова.** Цифры, цитаты, конкретные ситуации.
- **Обращение «ты», не «вы».**
- **CTA в конце** — по брифу.

### 4. Самопроверка

Прежде чем гнать через validators, прочитай черновик вслух (мысленно):
- Звучит ли как живой человек или как ИИ?
- Есть ли AI-tells?
- Есть ли пустые слова («современный», «удивительный», «решение»)?
- Hook цепляет в первые 2 строки?

Если что-то не так — перепиши.

### 5. Code gates

Run:
```bash
cd validators
./check-ai-tells.sh ../drafts/<file>.md
./check-length.sh ../drafts/<file>.md
./check-banned-words.sh ../drafts/<file>.md
./require-proof.sh ../drafts/<file>.md
```

Все четыре должны вернуть exit 0. Если какой-то fail — исправь и повтори.

### 6. Сдача

В issue в Linear:
- Перевести статус в `In Review`.
- Комментарий с:
  - Текстом черновика (или ссылка `drafts/<file>.md`)
  - Использованным hook-form
  - Использованным proof-point (wikilink)
  - Результатами validators (все зелёные)
- Ассайн на Steve (или на Артёма если Steve уже review'нул).

### Чего НЕ делать

- Не отдавать на ревью пост без зелёных validators.
- Не использовать слова из `knowledge/wiki/concepts/banned-words.md`.
- Не писать «999 руб всего за месяц» — пиши «999 руб/мес» (форматирование как в brand-voice).
