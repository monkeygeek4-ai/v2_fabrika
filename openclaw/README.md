# Фабрика Контента — OpenClaw версия

AI-система для создания контента через [OpenClaw](https://openclaw.ai).

## Быстрый старт

### 1. Установи OpenClaw

```bash
npm i -g openclaw
```

### 2. Настрой конфиг

Скопируй шаблон и подставь свои ключи:

```bash
cp openclaw.json ~/.openclaw/openclaw.json
```

Отредактируй `~/.openclaw/openclaw.json`:
- `ВСТАВЬ_СВОЙ_ANTHROPIC_API_KEY` → твой ключ от [console.anthropic.com](https://console.anthropic.com)
- `ВСТАВЬ_ТОКЕН_TELEGRAM_БОТА` → токен от [@BotFather](https://t.me/BotFather)
- `ВСТАВЬ_CHAT_ID` → ID чата с ботом

### 3. Запусти

```bash
cd openclaw/
openclaw gateway start
```

### 4. Напиши боту "начать"

Фабрика задаст 3 вопроса, настроит систему под тебя и сгенерирует первые посты.

## Структура

```
openclaw/
├── SOUL.md          ← душа агента (инструкции)
├── openclaw.json    ← шаблон конфига
├── skills/          ← 30 скиллов для генерации контента
├── brand/           ← (создаётся при онбординге) твой профиль и стиль
└── learning/        ← (создаётся автоматически) паттерны обучения
```

## Скиллы

Все 30 скиллов подключаются автоматически. Просто напиши что нужно:

- "Напиши 5 постов для Threads"
- "Сценарий для YouTube"
- "Карусель про [тему]"
- "Распакуй меня"

Полный список: см. таблицу в SOUL.md

## Поддержка

- Бот: [@galsonproAIbot](https://t.me/galsonproAIbot?start=support)
- Канал: [@galsonproai](https://t.me/galsonproai)
- База знаний: [fabrika.galson.pro](https://fabrika.galson.pro)
