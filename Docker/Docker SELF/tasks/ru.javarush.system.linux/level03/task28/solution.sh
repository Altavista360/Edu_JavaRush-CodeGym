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
# # Добавление задания в crontab для выполнения скрипта каждые 5 минут
# (crontab -l 2>/dev/null; echo "*/7 * * * * /multi_site_check.sh") | crontab -

### JavaRush
#!/bin/bash

# Добавление задания в crontab для выполнения скрипта каждые 5 минут
(crontab -l 2>/dev/null; echo "*/5 * * * * /multi_site_check.sh") | crontab -

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # # Добавление задания в crontab для выполнения скрипта каждые 5 минут
(crontab -l 2>/dev/null; echo "*/5 * * * * /multi_site_check.sh") | crontab -