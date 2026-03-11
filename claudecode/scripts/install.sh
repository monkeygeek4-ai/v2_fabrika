#!/bin/bash
set -e

# ╔═══════════════════════════════════════════════════╗
# ║  Фабрика Контента v2.0 — Установщик              ║
# ║  Одна команда → готовая система контента          ║
# ╚═══════════════════════════════════════════════════╝

BLUE='\033[0;34m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'
BOLD='\033[1m'

echo ""
echo -e "${BLUE}╔═══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║${NC}  ${BOLD}Фабрика Контента${NC} v2.0                    ${BLUE}║${NC}"
echo -e "${BLUE}║${NC}  AI-система контента в твоём голосе       ${BLUE}║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════╝${NC}"
echo ""

# ─── 1. Проверка зависимостей ───

echo -e "${YELLOW}[1/4]${NC} Проверяю зависимости..."

MISSING=0

# Node.js
if command -v node &>/dev/null; then
    NODE_V=$(node -v)
    NODE_MAJOR=$(echo "$NODE_V" | sed 's/v//' | cut -d. -f1)
    if [ "$NODE_MAJOR" -ge 18 ]; then
        echo -e "  ${GREEN}✓${NC} Node.js $NODE_V"
    else
        echo -e "  ${RED}✗${NC} Node.js $NODE_V — нужна версия 18+"
        MISSING=1
    fi
else
    echo -e "  ${RED}✗${NC} Node.js не найден"
    echo ""
    echo -e "  Установи: ${CYAN}https://nodejs.org${NC} (LTS версия)"
    echo -e "  Или:      ${CYAN}brew install node${NC} (macOS)"
    MISSING=1
fi

# Claude Code CLI
if command -v claude &>/dev/null; then
    CLAUDE_V=$(claude --version 2>/dev/null || echo "installed")
    echo -e "  ${GREEN}✓${NC} Claude Code ($CLAUDE_V)"
else
    echo -e "  ${RED}✗${NC} Claude Code не найден"
    echo ""
    echo -e "  Установи: ${CYAN}npm install -g @anthropic-ai/claude-code${NC}"
    echo -e "  Нужна подписка Claude Max ($100/мес): ${CYAN}https://claude.ai${NC}"
    MISSING=1
fi

# Git
if command -v git &>/dev/null; then
    echo -e "  ${GREEN}✓${NC} Git $(git --version | cut -d' ' -f3)"
else
    echo -e "  ${RED}✗${NC} Git не найден"
    echo -e "  Установи: ${CYAN}https://git-scm.com${NC}"
    MISSING=1
fi

if [ "$MISSING" -eq 1 ]; then
    echo ""
    echo -e "${RED}Установи недостающие зависимости и запусти снова.${NC}"
    exit 1
fi

echo ""

# ─── 2. Клонирование или обнаружение репо ───

echo -e "${YELLOW}[2/4]${NC} Настраиваю проект..."

# Определяем: мы уже в репо конструктора или нет?
if [ -f "CLAUDE.md" ] && [ -f "VERSION" ] && [ -d "skills" ]; then
    FACTORY_DIR="$(pwd)"
    echo -e "  ${GREEN}✓${NC} Уже в Фабрике: $FACTORY_DIR"
else
    # Спрашиваем куда ставить
    DEFAULT_DIR="$HOME/content-factory"
    echo -ne "  Куда установить? [${DEFAULT_DIR}]: "
    read -r INSTALL_DIR
    INSTALL_DIR="${INSTALL_DIR:-$DEFAULT_DIR}"

    if [ -d "$INSTALL_DIR" ] && [ -f "$INSTALL_DIR/CLAUDE.md" ]; then
        FACTORY_DIR="$INSTALL_DIR"
        echo -e "  ${GREEN}✓${NC} Фабрика уже установлена: $FACTORY_DIR"
    elif [ -d "$INSTALL_DIR" ] && [ "$(ls -A "$INSTALL_DIR" 2>/dev/null)" ]; then
        echo -e "  ${RED}✗${NC} Папка $INSTALL_DIR уже существует и не пуста"
        echo -e "  Удали её или выбери другой путь"
        exit 1
    else
        echo -ne "  Клонирую репо... "
        if git clone https://github.com/maximgalson/content-factory.git "$INSTALL_DIR" 2>/dev/null; then
            echo -e "${GREEN}ок${NC}"
        else
            echo -e "${RED}ошибка${NC}"
            echo ""
            echo -e "  Не удалось склонировать. Варианты:"
            echo -e "  1. У тебя нет доступа → напиши ${CYAN}@galsonproAIbot${NC} команду /start"
            echo -e "  2. Приватный репо → убедись что GitHub username добавлен"
            echo -e "  3. Нет интернета → проверь подключение"
            exit 1
        fi
        FACTORY_DIR="$INSTALL_DIR"
    fi

    cd "$FACTORY_DIR"
fi

echo ""

# ─── 3. Создание проекта пользователя ───

echo -e "${YELLOW}[3/4]${NC} Создаю твой проект..."

# Проверяем есть ли уже проект (не _template и не example-*)
EXISTING=$(ls -d projects/*/ 2>/dev/null | grep -v '_template' | grep -v 'example-' | head -1)

if [ -n "$EXISTING" ]; then
    PROJECT_NAME=$(basename "$EXISTING")
    echo -e "  ${GREEN}✓${NC} Проект уже есть: projects/${PROJECT_NAME}"
else
    echo -ne "  Как назвать проект? (латиницей, например: my-brand): "
    read -r PROJECT_NAME

    if [ -z "$PROJECT_NAME" ]; then
        PROJECT_NAME="my-project"
    fi

    # Очищаем имя
    PROJECT_NAME=$(echo "$PROJECT_NAME" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9-]/-/g' | sed 's/--*/-/g' | sed 's/^-//' | sed 's/-$//')

    if [ -d "projects/$PROJECT_NAME" ]; then
        echo -e "  ${GREEN}✓${NC} Проект projects/${PROJECT_NAME} уже существует"
    else
        cp -r projects/_template "projects/$PROJECT_NAME"
        echo -e "  ${GREEN}✓${NC} Создан: projects/${PROJECT_NAME}"
    fi
fi

echo ""

# ─── 4. Готово ───

echo -e "${YELLOW}[4/4]${NC} Всё готово!"
echo ""
echo -e "${GREEN}══════════════════════════════════════════════${NC}"
echo ""
echo -e "  ${BOLD}Фабрика установлена!${NC}"
echo ""
echo -e "  Запускай Claude Code:"
echo ""
echo -e "    ${CYAN}cd ${FACTORY_DIR}${NC}"
echo -e "    ${CYAN}claude${NC}"
echo ""
echo -e "  Напиши ${BOLD}\"начать\"${NC} — Claude настроит систему под тебя"
echo -e "  за 5 минут и сгенерирует первые посты."
echo ""
echo -e "  ${BOLD}Что дальше:${NC}"
echo -e "  • \"напиши 5 постов для Threads\""
echo -e "  • \"сценарий для YouTube про [тема]\""
echo -e "  • \"карусель про [тема]\""
echo -e "  • \"распакуй меня\" — вытянет твои уникальные истории"
echo ""
echo -e "  Помощь: ${CYAN}@galsonproAIbot${NC} → /start → Поддержка"
echo -e "  Документация: ${CYAN}docs/setup-guide.md${NC}"
echo ""
echo -e "${GREEN}══════════════════════════════════════════════${NC}"
echo ""
