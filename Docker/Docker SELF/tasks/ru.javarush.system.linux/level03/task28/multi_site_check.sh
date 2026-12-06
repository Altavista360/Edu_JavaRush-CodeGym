## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Проверка нескольких сайтов
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level03.task28

### CodeGym
## Task: Check multiple websites
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level03.task28

### JavaRush
## Условие:
# 1. Проверяет доступность нескольких веб-сайтов (например, example.com, google.com, stackoverflow.com).
# 2. Для каждого сайта должны быть отдельные сообщения в лог-файле, например:
# # "Mon Oct 30 14:35:22 UTC 2023: example.com is reachable"
# # "Mon Oct 30 14:35:22 UTC 2023: google.com is unreachable".
# 3. Настройте cron, чтобы скрипт запускался автоматически каждые 5 минут, и проверьте, что лог-файл обновляется корректно.

### JavaRush
## Требования:
# • Скрипт должен быть написан с использованием языка bash.
# • Скрипт должен проверять доступность указанных веб-сайтов (например, example.com, google.com, stackoverflow.com).
# • Результаты должны записываться в лог-файл с указанием даты, времени, имени сайта и статуса доступности.
# • Сообщения в лог-файле должны быть в формате: "Mon Oct 30 14:35:22 UTC 2023: [имя сайта] is reachable/unreachable".
# • Скрипт должен быть настроен на автоматический запуск каждые 5 минут через планировщик задач cron.
# • Лог-файл должен обновляться корректно при каждом запуске скрипта.
# • Скрипт должен корректно обрабатывать ситуации, если лог-файл отсутствует, создавая его автоматически при необходимости.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Определяем список сайтов для проверки
# SITES=("example.com" "google.com" "stackoverflow.com")
#
# # Указываем путь к лог-файлу
# LOG_FILE="/var/log/site_status.log"
#
# # Проверяем, существует ли лог-файл, если нет - создаем его
# if [ ! -f "$LOG_FILE" ]; then
#     touch "$LOG_FILE"
# fi
#
# # Основной цикл проверки сайтов
# for SITE in "${SITES[@]}"
# do
#     # Проверяем доступность сайта с помощью команды ping
#     if ping -c 1 -W 2 "$SITE" > /dev/null 2>&1; then
#         STATUS="is reachable"
#     else
#         STATUS="is unreachable"
#     fi
#
#     # Записываем результат проверки в лог-файл с указанием даты и времени
#     ???
# done

### JavaRush
#!/bin/bash

# Определяем список сайтов для проверки
SITES=("example.com" "google.com" "stackoverflow.com")

# Указываем путь к лог-файлу
LOG_FILE="/var/log/site_status.log"

# Проверяем, существует ли лог-файл, если нет - создаем его
if [ ! -f "$LOG_FILE" ]; then
    touch "$LOG_FILE"
fi

# Основной цикл проверки сайтов
for SITE in "${SITES[@]}"
do
    # Проверяем доступность сайта с помощью команды ping
    if ping -c 1 -W 2 "$SITE" > /dev/null 2>&1; then
        STATUS="is reachable"
    else
        STATUS="is unreachable"
    fi

    # Записываем результат проверки в лог-файл с указанием даты и времени
    echo "$(date "+%a %b %d %T %Z %Y"): $SITE $STATUS" >> "$LOG_FILE"
done

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Определяем список сайтов для проверки
# SITES=("example.com" "google.com" "stackoverflow.com")
#
# # Указываем путь к лог-файлу
# LOG_FILE="/var/log/site_status.log"
#
# # Проверяем, существует ли лог-файл, если нет - создаем его
# if [ ! -f "$LOG_FILE" ]; then
#     touch "$LOG_FILE"
# fi
#
# # Основной цикл проверки сайтов
# for SITE in "${SITES[@]}"
# do
#     # Проверяем доступность сайта с помощью команды ping
#     if ping -c 1 -W 2 "$SITE" > /dev/null 2>&1; then
#         STATUS="is reachable"
#     else
#         STATUS="is unreachable"
#     fi
#
#     # Записываем результат проверки в лог-файл с указанием даты и времени
#     echo "$(date "+%a %b %d %T %Z %Y"): $SITE $STATUS" >> "$LOG_FILE"
# done