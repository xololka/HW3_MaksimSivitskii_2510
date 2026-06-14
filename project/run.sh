#!/bin/bash

set -e

COMMAND=$1

DATA_DIR="$(pwd)/data"
LOCAL_DATA_DIR="$(pwd)/local_data"

case "$COMMAND" in

  build_generator)
    echo "Сборка образа генератора..."
    docker build -t generator ./generator
    echo "Образ generator собран."
    ;;

  run_generator)
    echo "Запуск генератора..."
    mkdir -p "$DATA_DIR"
    docker run --rm \
      -v "$DATA_DIR":/data \
      generator
    echo "Файл data/data.csv создан."
    ;;

  create_local_data)
    echo "Создание локальных данных (без Docker)..."
    mkdir -p "$LOCAL_DATA_DIR"
    python3 generator/generate.py "$LOCAL_DATA_DIR"
    echo "Файл local_data/data.csv создан."
    ;;

  build_reporter)
    echo "Сборка образа аналитика..."
    docker build -t reporter ./reporter
    echo "Образ reporter собран."
    ;;

  run_reporter)
    echo "Запуск аналитика..."
    mkdir -p "$DATA_DIR"
    docker run --rm \
      -v "$DATA_DIR":/data \
      reporter
    echo "Отчёт сохранён: data/report.html"
    ;;

  *)
    echo "Использование: ./run.sh <команда>"
    echo ""
    echo "Команды:"
    echo "  build_generator   — собрать образ генератора"
    echo "  run_generator     — запустить генератор (создаёт data/data.csv)"
    echo "  create_local_data — создать data.csv локально в local_data/ (без Docker)"
    echo "  build_reporter    — собрать образ аналитика"
    echo "  run_reporter      — запустить аналитика (создаёт data/report.html)"
    exit 1
    ;;

esac
