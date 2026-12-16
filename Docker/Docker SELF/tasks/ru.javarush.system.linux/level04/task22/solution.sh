## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Подключение к SSH-серверу
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task22

### CodeGym
## Task: Connecting to the SSH server
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task22

### JavaRush
## Условие:
# 1. На той же машине, где вы запустили SSH-сервер, подключитесь к нему с помощью команды `ssh your_username@127.0.0.1`.
# 2. Введите пароль текущего пользователя для успешного входа.
# Подсказка: После выполнения команды, вы должны видеть приглашение терминала, подтверждающее успешное подключение.

### JavaRush
## Требования:
# • Перед выполнением задачи необходимо, чтобы SSH-сервер был установлен и запущен на целевой машине.
# • Для подключения к SSH-серверу необходимо использовать команду `ssh`.
# • В команде `ssh` необходимо указать имя пользователя и адрес сервера в формате `your_username@127.0.0.1`.
# • Подключение должно осуществляться на той же машине, где запущен SSH-сервер, с использованием IP-адреса `127.0.0.1`.
# • Для успешного входа требуется ввести пароль вашего текущего пользователя.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Устанавливаем SSH-сервер, если он не установлен
# sudo apt update
# sudo apt install -y openssh-server
#
# # Включаем и запускаем SSH-сервер
# ???
# ???
#
# # Проверяем статус SSH-сервера, чтобы убедиться, что он работает
# ???
#
# # Получаем имя текущего пользователя
# ???
#
# # Подключение к локальному SSH-серверу
# echo "Подключение к SSH-серверу на 127.0.0.1 от имени пользователя $CURRENT_USER..."
# ssh "$CURRENT_USER@127.0.0.1"

### JavaRush
#!/bin/bash

# Устанавливаем SSH-сервер, если он не установлен
sudo apt update
sudo apt install -y openssh-server

# Включаем и запускаем SSH-сервер
sudo systemctl enable ssh
sudo systemctl start ssh

# Проверяем статус SSH-сервера, чтобы убедиться, что он работает
sudo systemctl status ssh

# Получаем имя текущего пользователя
CURRENT_USER=$(whoami)

# Подключение к локальному SSH-серверу
echo "Подключение к SSH-серверу на 127.0.0.1 от имени пользователя $USER..."
ssh "$CURRENT_USER@127.0.0.1"

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Устанавливаем SSH-сервер, если он не установлен
# sudo apt update
# sudo apt install -y openssh-server
#
# # Включаем и запускаем SSH-сервер
# sudo systemctl enable ssh
# sudo systemctl start ssh
#
# # Проверяем статус SSH-сервера, чтобы убедиться, что он работает
# sudo systemctl status ssh
#
# # Получаем имя текущего пользователя
# CURRENT_USER=$(whoami)
#
# # Подключение к локальному SSH-серверу
# echo "Подключение к SSH-серверу на 127.0.0.1 от имени пользователя $USER..."
# ssh "$CURRENT_USER@127.0.0.1"