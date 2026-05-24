---
name: prepare-cover
description: Подготовить обложку для поста. Пока — заглушка, активируется когда подключим Higgsfield MCP.
---

# Skill — Prepare cover (Hype)

## Статус

⏳ **Pending.** Активируется когда подключим Higgsfield MCP.

## Текущий момент

Картинки пока **не делаем**. Все посты в Telegram выходят без обложки.

## Будущий процесс (когда активируется)

1. Прочитать тему и hook поста.
2. Сгенерировать prompt для Higgsfield по `knowledge/wiki/concepts/visual-style.md` (этой страницы пока нет — создадим вместе с активацией).
3. Сгенерировать обложку через Higgsfield MCP.
4. Сохранить в `drafts/<post-slug>/cover.png`.
5. Прикрепить к issue в Linear для ревью.
