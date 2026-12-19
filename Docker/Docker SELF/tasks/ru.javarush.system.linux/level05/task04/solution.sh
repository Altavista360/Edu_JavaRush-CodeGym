## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Настройка базового брандмауэра
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task04

### CodeGym
## Task: Setting up a basic firewall
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task04

### JavaRush
## Условие:
# Настройка базового брандмауэра
# 1. Установите брандмауэр `ufw` (если он ещё не установлен).
# 2. Включите брандмауэр.
# 3. Разрешите только SSH (порт 22) и HTTP (порт 80) трафик.
# 4. Запретите все остальные подключения.
# 5. Выведите на экран список текущих правил брандмауэра.

### JavaRush
## Требования:
# • Скрипт должен выполнить установку `ufw`, если он еще не установлен.
# • Скрипт должен включить брандмауэр с использованием команды `ufw enable`.
# • Скрипт должен настроить правило для разрешения SSH-трафика (порт 22).
# • Скрипт должен настроить правило для разрешения HTTP-трафика (порт 80).
# • Скрипт должен выполнить настройку `ufw`, запрещающую все остальные подключения, кроме явно разрешенных.
# • Скрипт должен вывести на экран текущие правила брандмауэра с использованием команды `ufw status`.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Проверка, установлен ли ufw, и установка, если отсутствует
# if ! command -v ufw > /dev/null 2>&1; then
#     sudo apt update
#     sudo apt install -y ufw
# fi
#
# # Включение брандмауэра
#
#
# # Разрешение трафика для SSH (порт 22): входящие и исходящие соединения
#
#
# # Разрешение трафика для HTTP (порт 80): входящие и исходящие соединения
#
#
# # Запрет всех остальных подключений — и входящих, и исходящих
#
#
# # Вывод текущих правил брандмауэра

### JavaRush
#!/bin/bash

# Проверка, установлен ли ufw, и установка, если отсутствует
if ! command -v ufw > /dev/null 2>&1; then
    sudo apt update
    sudo apt install -y ufw
fi

# Включение брандмауэра
sudo ufw --force enable

# Разрешение трафика для SSH (порт 22): входящие и исходящие соединения
sudo ufw allow 22
sudo ufw allow out 22

# Разрешение трафика для HTTP (порт 80): входящие и исходящие соединения
sudo ufw allow 80
sudo ufw allow out 80

# Запрет всех остальных подключений — и входящих, и исходящих
sudo ufw default deny incoming
sudo ufw default deny outgoing

# Вывод текущих правил брандмауэра
sudo ufw status verbose

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Проверка, установлен ли ufw, и установка, если отсутствует
# if ! command -v ufw > /dev/null 2>&1; then
#     sudo apt update
#     sudo apt install -y ufw
# fi
#
# # Включение брандмауэра
# sudo ufw --force enable
#
# # Разрешение трафика для SSH (порт 22): входящие и исходящие соединения
# sudo ufw allow 22
# sudo ufw allow out 22
#
# # Разрешение трафика для HTTP (порт 80): входящие и исходящие соединения
# sudo ufw allow 80
# sudo ufw allow out 80
#
# # Запрет всех остальных подключений — и входящих, и исходящих
# sudo ufw default deny incoming
# sudo ufw default deny outgoing
#
# # Вывод текущих правил брандмауэра
# sudo ufw status verbose