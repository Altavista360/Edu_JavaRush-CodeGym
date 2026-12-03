## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Архивация каталогов с использованием `cron`
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level03.task23

### CodeGym
## Task: Archiving directories using `cron`
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level03.task23

### JavaRush
## Условие:
# 1. Напишите скрипт `backup.sh`, который создаёт архив с текущей датой в формате `backup_YYYY-MM-DD.tar.gz` из каталога `/tmp/my_data` и сохраняет его в `/tmp/backups`.
# 2. С помощью `crontab` настройте выполнение скрипта ежедневно в 01:00 ночи.

### JavaRush
## Требования:
# • Скрипт должен быть назван backup.sh и располагаться в доступном для выполнения месте.
# • Скрипт backup.sh должен создавать архив с именем формата backup_YYYY-MM-DD.tar.gz.
# • Архив должен создаваться из содержимого каталога /tmp/my_data.
# • Архив должен сохраняться в каталоге /tmp/backups.
# • Дата в имени архива должна соответствовать текущей системной дате.
# • Необходимо настроить задание с помощью команды crontab.
# • Скрипт должен запускаться ежедневно.
# • Скрипт должен запускаться в 01:00 ночи.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Добавление задания в crontab для выполнения скрипта ежедневно в 01:00
# ???

### JavaRush
#!/bin/bash

# Добавление задания в crontab для выполнения скрипта ежедневно в 01:00
(crontab -l 2>/dev/null; echo "0 1 * * * backup.sh") | crontab -

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Добавление задания в crontab для выполнения скрипта ежедневно в 01:00
# (crontab -l 2>/dev/null; echo "0 1 * * * backup.sh") | crontab -