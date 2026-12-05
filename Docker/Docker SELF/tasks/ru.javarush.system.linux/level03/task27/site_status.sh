## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Lorem ipsum dolor sit amet, consectetur adipiscing elit
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level03.task27

### CodeGym
## Task: Automatic check every 5 minutes
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level03.task27

### JavaRush
## Условие:
# 1. Создайте bash-скрипт, который проверяет доступность указанного веб-сайта (например, example.com) и записывает результаты проверки в файл site_check.log.
# 2. Настройте cron, чтобы данный скрипт запускался автоматически каждые 5 минут.
# 3. Файл site_check.log должен обновляться с записями, содержащими дату, время и результат проверки.

### JavaRush
## Требования:
# • Скрипт для проверки доступности сайта должен быть реализован с использованием bash.
# • Скрипт должен проверять доступность указанного веб-сайта (например, example.com).
# • Скрипт должен записывать результаты проверки (включая дату и время) в файл под названием site_check.log.
# • Файл site_check.log должен содержать новые записи при каждом запуске скрипта, добавляемые в конец файла.
# • Настроить cron так, чтобы данный bash-скрипт запускался автоматически каждые 5 минут.
# • Каждая запись в site_check.log должна содержать дату, время и результат проверки (например, "доступен" или "недоступен").
# • Cron-задача должна корректно запускать скрипт без вмешательства пользователя.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Указание URL сайта
# URL="http://example.com"
#
# # Проверяем доступность сайта с помощью команды curl
# # Если код возврата равен 200 - сайт доступен
# if curl -s --head --request GET "$URL" | grep "200 OK" > /dev/null; then
#     STATUS="доступен"
# else
#     STATUS="недоступен"
# fi
#
# # Формируем строку с датой, временем и результатом проверки
# LOG_ENTRY=" ??? "
#
# # Записываем строку в лог файл
# echo "$LOG_ENTRY" >> site_check.log

### JavaRush
#!/bin/bash

# Указание URL сайта
URL="http://example.com"

# Проверяем доступность сайта с помощью команды curl
# Если код возврата равен 200 - сайт доступен
if curl -s --head --request GET "$URL" | grep "200 OK" > /dev/null; then
    STATUS="доступен"
else
    STATUS="недоступен"
fi

# Формируем строку с датой, временем и результатом проверки
LOG_ENTRY="$(date '+%Y-%m-%d %H:%M:%S') - Сайт $URL $STATUS"

# Записываем строку в лог файл
echo "$LOG_ENTRY" >> site_check.log

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Указание URL сайта
# URL="http://example.com"
#
# # Проверяем доступность сайта с помощью команды curl
# # Если код возврата равен 200 - сайт доступен
# if curl -s --head --request GET "$URL" | grep "200 OK" > /dev/null; then
#     STATUS="доступен"
# else
#     STATUS="недоступен"
# fi
#
# # Формируем строку с датой, временем и результатом проверки
# LOG_ENTRY="$(date '+%Y-%m-%d %H:%M:%S') - Сайт $URL $STATUS"
#
# # Записываем строку в лог файл
# echo "$LOG_ENTRY" >> site_check.log