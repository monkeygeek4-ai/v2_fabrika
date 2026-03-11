# Карта скиллов — Content Factory v2.0

## Как работает

```
Твой запрос → Claude подбирает скилл → Загружает методику → Добавляет твой голос → Контент
```

---

## Все скиллы

### Форматы — генерация контента под площадку

| Скилл | Что делает | Подключает |
|-------|-----------|------------|
| `threads/` | Посты для Threads / X | + selling-meanings, storytelling, headlines |
| `youtube/` | Сценарии для YouTube | + storytelling, selling-meanings |
| `reels/` | Reels / Shorts / TikTok | + selling-meanings, nano-banana |
| `carousel/` | Карусели для Instagram | + nano-banana |
| `telegram/` | Посты для Telegram-каналов | + selling-meanings, storytelling |
| `seo-blog-writer/` | SEO-статьи для блога | + copywriting |

### Усилители — методики для улучшения контента

| Скилл | Что делает |
|-------|-----------|
| `storytelling/` | Истории, кейсы, 3-актная структура, 18 триггеров |
| `selling-meanings/` | Продающие смыслы, CTA, формулы (PAS, AIDA) |
| `copywriting/` | Метод скользкой горки Халилова |
| `editing/` | Инфостиль Ильяхова + убеждение |
| `headlines/` | Заголовки и хуки, формулы внимания |

### Стратегия — понять себя, клиента, продукт

| Скилл | Что делает |
|-------|-----------|
| `personal-unpacking/` | Распаковка личности эксперта |
| `customer-research/` | Распаковка смыслов ЦА (8 столбиков по Сердитову) |
| `offer/` | Ядро оффера: формулы, психология, ценообразование |
| `launch/` | Система запусков PLF × Тимочко |

### Генерация — картинки, видео, аватары

| Скилл | Что делает |
|-------|-----------|
| `nano-banana/` | AI-картинки (промпты для генерации) |
| `nano-banana-pro-prompts/` | Библиотека готовых промптов для картинок |
| `heygen/` | AI-аватары + озвучка |
| `veo-video/` | AI-видео (Veo 3.1) |
| `timelapse-creator/` | AI-таймлапсы |

### Утилиты

| Скилл | Что делает |
|-------|-----------|
| `prompt-engineer/` | Создание и улучшение промптов |
| `swipefile/` | Разбор чужого контента |
| `learning-processor/` | Обучение из транскриптов |
| `agent-architect/` | Создание AI-агентов |
| `skill-creator/` | Создание новых скиллов |

---

## Граф связей

```
              ЗАПРОС ПОЛЬЗОВАТЕЛЯ
                      │
              ┌───────▼───────┐
              │   CLAUDE.md   │ ← маршрутизация
              └───────┬───────┘
                      │
       ┌──────────────┼──────────────┐
       ▼              ▼              ▼
   ФОРМАТЫ       СТРАТЕГИЯ      ГЕНЕРАЦИЯ
   threads       personal-      nano-banana
   youtube        unpacking     heygen
   reels         customer-      veo-video
   carousel       research
   telegram      offer
   seo-blog      launch
       │
       ▼
   УСИЛИТЕЛИ
   storytelling
   selling-meanings
   copywriting
   editing
   headlines
       │
       ▼
   ┌────────┐
   │ BRAND/ │ ← всегда загружается
   └────────┘
```

---

## Доступны отдельно (не включены в базовый конструктор)

| Скилл | Описание |
|-------|----------|
| warmup-engine | Стратегия прогрева аудитории |
| product-packager | Упаковка инфопродукта |
| product-ladder | Продуктовая линейка |
| funnel-architecture | Архитектура воронок продаж |
| sales-call-system | Скрипты продающих созвонов |
| traffic-engine | Трафик и лидогенерация |
| course-design | Проектирование инфопродукта |
| launch-blueprint | Мета-blueprint запуска |

---

*Skills Map v2.0 — Content Factory*
