# Validators — code gates для Hype

Bash-скрипты, через которые проходит каждый черновик поста перед отправкой на ревью.

## Принцип

Style guide в markdown агенты нарушают, bash-скрипт — нет. Все 4 скрипта должны возвращать exit 0, иначе пост на ревью не идёт.

## Скрипты

| Скрипт | Что проверяет | Источник правил |
|---|---|---|
| `check-banned-words.sh` | Запрещённые слова и обороты | `knowledge/wiki/concepts/banned-words.md` |
| `check-ai-tells.sh` | AI-tell фразы (отдельная семантическая группа) | секция `## AI-tells` в `banned-words.md` |
| `check-length.sh` | Длина в зависимости от типа (hook/story/faq) | hardcoded в скрипте, лимиты в [[brand-voice]] |
| `require-proof.sh` | Цитата / метрика / wikilink на источник | эвристика в скрипте |

## Запуск

Из корня репо `brv-content-hype`:

```bash
cd validators
./check-banned-words.sh ../drafts/<file>.md
./check-ai-tells.sh ../drafts/<file>.md
./check-length.sh ../drafts/<file>.md hook
./require-proof.sh ../drafts/<file>.md
```

## Доработка

Если ловим новый AI-tell или нарушение, которого валидаторы не поймали:
1. Если правило про слова/обороты — добавить в `banned-words.md` (PR с approve Артёма).
2. Если эвристика более сложная — обновить соответствующий скрипт.
3. Перезапустить validators на проблемном файле, убедиться что теперь fail.

## TODO

- [ ] Сделать `validators/run-all.sh` для одной команды
- [ ] Подружить с git pre-commit hook когда автоматизируем (после ручной обкатки)
