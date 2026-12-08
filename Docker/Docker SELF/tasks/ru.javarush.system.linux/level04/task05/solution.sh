## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Просмотр таблицы маршрутизации
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task05

### CodeGym
## Task: Viewing the routing table
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task05

### JavaRush
## Условие:
# Используя команду `ip route`, выведите текущую таблицу маршрутизации и сохраните результат в текстовом файле `routing_table.txt`.

### JavaRush
## Требования:
# • Скрипт должен использовать команду `ip route` для получения информации о текущей таблице маршрутизации.
# • Результат выполнения команды `ip route` должен быть сохранён в текстовый файл с именем `routing_table.txt`.
# • Файл `routing_table.txt` должен содержать всю полученную информацию в текстовом формате без изменений.
# • Файл `routing_table.txt` должен быть сохранён в текущей рабочей директории, из которой была запущена команда.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Получение информации о текущей таблице маршрутизации и сохранение в файл routing_table.txt

### JavaRush
#!/bin/bash

# Получение информации о текущей таблице маршрутизации и сохранение в файл routing_table.txt
ip route > routing_table.txt

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Получение информации о текущей таблице маршрутизации и сохранение в файл routing_table.txt
# ip route > routing_table.txt