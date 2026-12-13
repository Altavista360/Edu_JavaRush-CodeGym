## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Проверка доступного порта
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task17

### CodeGym
## Task: Checking an available port
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task17

### JavaRush
## Условие:
# С помощью команды `nc` проверьте, доступен ли порт 22 (SSH) для подключения на локальной машине. Если порт доступен, программа должна показать сообщение об успешном подключении.

### JavaRush
## Требования:
# • Скрипт должен использовать команду `nc` для проверки доступности порта.
# • Скрипт должен проверять доступность порта 22 (SSH) на локальной машине.
# • Проверка порта должна производиться на локальной машине (localhost).
# • В случае доступности порта, программа должна выводить сообщение об успешном подключении.
# • Если порт 22 недоступен, программа не должна генерировать ошибок и должна завершаться корректно.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Указание адреса и порта для проверки
# HOST="localhost"
# PORT=22
#
# # Проверка доступности порта с использованием nc
# if ??? $HOST $PORT 2>/dev/null; then
#   echo "Порт $PORT на $HOST доступен для подключения (SSH)."
# else
#   echo "Порт $PORT на $HOST недоступен для подключения."
# fi

### JavaRush
#!/bin/bash

# Указание адреса и порта для проверки
HOST="localhost"
PORT=22

# Проверка доступности порта с использованием nc
if ??? $HOST $PORT 2>/dev/null; then
  echo "Порт $PORT на $HOST доступен для подключения (SSH)."
else
  echo "Порт $PORT на $HOST недоступен для подключения."
fi

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Указание адреса и порта для проверки
# HOST="localhost"
# PORT=22
#
# # Проверка доступности порта с использованием nc
# if nc -zv $HOST $PORT 2>/dev/null; then
#   echo "Порт $PORT на $HOST доступен для подключения (SSH)."
# else
#   echo "Порт $PORT на $HOST недоступен для подключения."
# fi