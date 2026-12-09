## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Анализ активных соединений
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task07

### CodeGym
## Task: Analyzing Active Connections
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task07

### JavaRush
## Условие:
# Используя команду `netstat` или `ss`, выполните следующие действия:
# 1. Отобразите все текущие активные соединения TCP и UDP.
# 2. Сохраните вывод команды в файл `active_connections.txt`.
# 3. Проанализируйте вывод, найдите первое установленное (ESTABLISHED) соединение и определите его локальный и удалённый адреса.

### JavaRush
## Требования:
# • Задача должна быть выполнена с использованием одной из этих утилит для анализа сетевых соединений.
# • Необходимо сформировать команду, которая выводит информацию обо всех активных соединениях протоколов TCP и UDP.
# • Вывод команды `netstat` или `ss` должен быть записан в файл с именем `active_connections.txt`.
# • Требуется ознакомиться с содержимым файла `active_connections.txt`.
# • Необходимо найти первую строку, где указано состояние соединения "ESTABLISHED".
# • Из найденной строки "ESTABLISHED" следует определить локальный и удалённый адреса.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Используем команду `ss` для отображения всех активных соединений TCP и UDP
# # и сохраняем вывод в файл `active_connections.txt`.
# ss -tuna > active_connections.txt
#
# # Анализируем файл `active_connections.txt`, чтобы найти первое соединение в состоянии ESTABLISHED.
# # `ss` печатает это состояние сокращённо — ESTAB, а `netstat` — полностью, ESTABLISHED,
# # поэтому ищем оба написания и берём первую подходящую строку.
# first_established=$(grep -E 'ESTAB(LISHED)?' active_connections.txt | head -n 1)
#
# # Если установленное соединение найдено, извлекаем локальный и удалённый адреса.
# if [[ -n "$first_established" ]]; then
#   # Разбираем строку, чтобы получить локальный и удалённый адреса.
#   # Формат строки зависит от версии `ss`; предполагаем стандартный формат.
#   local_address=$(echo "$first_established" | awk '{print $5}')
#   remote_address=$(echo "$first_established" | awk '{print $6}')
#
#   # Выводим результаты анализа.
#   echo "Первое установленное соединение:"
#   ???
#   ???
# else
#   echo "Соединений в состоянии ESTABLISHED не найдено."
# fi

### JavaRush
#!/bin/bash

# Используем команду `ss` для отображения всех активных соединений TCP и UDP
# и сохраняем вывод в файл `active_connections.txt`.
ss -tuna > active_connections.txt

# Анализируем файл `active_connections.txt`, чтобы найти первое соединение в состоянии ESTABLISHED.
# `ss` печатает это состояние сокращённо — ESTAB, а `netstat` — полностью, ESTABLISHED,
# поэтому ищем оба написания и берём первую подходящую строку.
first_established=$(grep -E 'ESTAB(LISHED)?' active_connections.txt | head -n 1)

# Если установленное соединение найдено, извлекаем локальный и удалённый адреса.
if [[ -n "$first_established" ]]; then
  # Разбираем строку, чтобы получить локальный и удалённый адреса.
  # Формат строки зависит от версии `ss`; предполагаем стандартный формат.
  local_address=$(echo "$first_established" | awk '{print $5}')
  remote_address=$(echo "$first_established" | awk '{print $6}')

  # Выводим результаты анализа.
  echo "Первое установленное соединение:"
  echo "Локальный адрес: $local_address"
  echo "Удалённый адрес: $remote_address"
else
  echo "Соединений в состоянии ESTABLISHED не найдено."
fi

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Используем команду `ss` для отображения всех активных соединений TCP и UDP
# # и сохраняем вывод в файл `active_connections.txt`.
# ss -tuna > active_connections.txt
#
# # Анализируем файл `active_connections.txt`, чтобы найти первое соединение в состоянии ESTABLISHED.
# # `ss` печатает это состояние сокращённо — ESTAB, а `netstat` — полностью, ESTABLISHED,
# # поэтому ищем оба написания и берём первую подходящую строку.
# first_established=$(grep -E 'ESTAB(LISHED)?' active_connections.txt | head -n 1)
#
# # Если установленное соединение найдено, извлекаем локальный и удалённый адреса.
# if [[ -n "$first_established" ]]; then
#   # Разбираем строку, чтобы получить локальный и удалённый адреса.
#   # Формат строки зависит от версии `ss`; предполагаем стандартный формат.
#   local_address=$(echo "$first_established" | awk '{print $5}')
#   remote_address=$(echo "$first_established" | awk '{print $6}')
#
#   # Выводим результаты анализа.
#   echo "Первое установленное соединение:"
#   echo "Локальный адрес: $local_address"
#   echo "Удалённый адрес: $remote_address"
# else
#   echo "Соединений в состоянии ESTABLISHED не найдено."
# fi