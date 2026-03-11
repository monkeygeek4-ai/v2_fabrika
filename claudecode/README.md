# Фабрика Контента — Claude Code версия

AI-система для создания контента через [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

## Быстрый старт

### 1. Установи Claude Code

```bash
npm i -g @anthropic-ai/claude-code
```

### 2. Перейди в папку

```bash
cd claudecode/
```

### 3. Запусти

```bash
claude
```

Claude Code автоматически подхватит `CLAUDE.md` и все скиллы.

### 4. Напиши "начать"

Фабрика задаст 3 вопроса, настроит систему под тебя и сгенерирует первые посты.

## Структура

```
claudecode/
├── CLAUDE.md        ← инструкции агента (читается автоматически)
├── RESOURCES.md     ← ресурсы и ссылки
├── SKILLS-MAP.md    ← карта всех скиллов
├── skills/          ← 30 скиллов для генерации контента
├── docs/            ← документация и гайды
├── agents/          ← аналитика (критики)
├── brand/           ← (создаётся при онбординге) твой профиль и стиль
└── learning/        ← (создаётся автоматически) паттерны обучения
```

## Скиллы

Все 30 скиллов подключаются автоматически. Просто напиши что нужно:

- "Напиши 5 постов для Threads"
- "Сценарий для YouTube"
- "Карусель про [тему]"
- "Распакуй меня"

Полный список: см. `SKILLS-MAP.md`

## Поддержка

- Бот: [@galsonproAIbot](https://t.me/galsonproAIbot?start=support)
- Канал: [@galsonproai](https://t.me/galsonproai)
- База знаний: [fabrika.galson.pro](https://fabrika.galson.pro)
