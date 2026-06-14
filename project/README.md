# Docker Analytics Project

## Структура проекта

```
project/
├── generator/
│   ├── Dockerfile
│   └── generate.py       # Генерирует data.csv (тематика: товары магазина)
├── reporter/
│   ├── Dockerfile
│   ├── package.json
│   └── report.js         # Читает data.csv, создаёт report.html
├── data/                 # Общая папка (монтируется в контейнеры)
├── local_data/           # Для локальной отладки
└── run.sh                # Главный скрипт управления
```

## Использование

```bash
chmod +x run.sh

# 1. Собрать и запустить генератор
./run.sh build_generator
./run.sh run_generator        # создаёт data/data.csv

# 2. Собрать и запустить аналитика
./run.sh build_reporter
./run.sh run_reporter          # создаёт data/report.html

# 3. Локальная отладка (без Docker)
./run.sh create_local_data    # создаёт local_data/data.csv
```

## Проверка результата

Откройте `data/report.html` в браузере или через онлайн HTML-просмотрщик.

## Тематика данных

Товары магазина: название, цена, количество, категория.
