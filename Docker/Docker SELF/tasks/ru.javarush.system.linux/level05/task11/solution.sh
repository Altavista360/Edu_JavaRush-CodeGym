## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Переключение режимов работы SELinux
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task11

### CodeGym
## Task: Switching SELinux Operation Modes
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task11

### JavaRush
## Условие:
# Переключение режимов работы SELinux
# Напишите последовательность команд, которая:
# 1. Переводит SELinux в permissive-режим.
# 2. Проверяет, что SELinux действительно находится в permissive-режиме.
# 3. Переводит SELinux обратно в enforcing-режим.
# 4. Проверяет, что SELinux находится в enforcing-режиме.
# Подсказка: Скрипт должен отобразить два вывода: один в permissive-режиме и один в enforcing-режиме.

### JavaRush
## Требования:
# • Скрипт должен использовать команду `setenforce` для переключения режимов SELinux.
# • Сначала SELinux должен быть переведен в permissive-режим с помощью команды `setenforce 0`.
# • Команда `getenforce` должна быть выполнена после переключения в permissive-режим, чтобы убедиться, что SELinux находится в этом режиме.
# • После проверки permissive-режима, SELinux должен быть переведен обратно в enforcing-режим с помощью команды `setenforce 1`.
# • Команда `getenforce` должна быть выполнена после переключения в enforcing-режим, чтобы проверить, что SELinux снова находится в enforcing-режиме.
# • Скрипт должен отображать результаты двух проверок: один вывод в permissive-режиме и один вывод в enforcing-режиме.
# • Скрипт должен выполнять команды в строгой последовательности — переключение, проверка, переключение обратно, повторная проверка.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Переводим SELinux в permissive-режим
#
#
# # Проверяем, что SELinux находится в permissive-режиме
#
#
# # Переводим SELinux обратно в enforcing-режим
#
#
# # Проверяем, что SELinux находится в enforcing-режиме

### JavaRush
#!/bin/bash

# Переводим SELinux в permissive-режим
setenforce 0

# Проверяем, что SELinux находится в permissive-режиме
getenforce

# Переводим SELinux обратно в enforcing-режим
setenforce 1

# Проверяем, что SELinux находится в enforcing-режиме
getenforce

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Переводим SELinux в permissive-режим
# setenforce 0
#
# # Проверяем, что SELinux находится в permissive-режиме
# getenforce
#
# # Переводим SELinux обратно в enforcing-режим
# setenforce 1
#
# # Проверяем, что SELinux находится в enforcing-режиме
# getenforce