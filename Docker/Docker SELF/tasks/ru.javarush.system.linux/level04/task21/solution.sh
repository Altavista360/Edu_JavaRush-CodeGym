## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Установка и настройка SSH-сервера
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task21

### CodeGym
## Task: Installing and configuring the SSH server
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task21

### JavaRush
## Условие:
# 1. Установите SSH-сервер на вашей системе.
# 2. Убедитесь, что сервер запущен, с помощью команды `sudo systemctl status ssh`.
# 3. Перезапустите SSH-сервер командой `sudo systemctl restart ssh`.
# Подсказка: Скрипт должен показывать статус SSH-сервера как "active (running)" на шаге проверки.

### JavaRush
## Требования:
# • Скрипт должен использовать команду `sudo systemctl status ssh` для проверки текущего состояния SSH-сервера.
# • Скрипт должен корректно перезапустить SSH-сервер с помощью команды `sudo systemctl restart ssh`.
# • На шаге проверки повинно быть подтверждено, что статус SSH-сервера отображается как "active (running)".
# • В задаче используется стандартная команда управления сервисами через `systemctl`.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Установка SSH-сервера
# sudo apt update
# sudo apt install -y openssh-server
#
# # Проверка статуса SSH-сервера
# ??? | grep "Active: active (running)" > /dev/null
#
# if [ $? -eq 0 ]; then
#   echo "SSH-сервер активен."
# else
#   echo "Запуск SSH-сервера..."
#   ???
# fi
#
# # Перезапуск SSH-сервера
# ???
#
# # Финальная проверка
# ??? | grep "Active: active (running)" > /dev/null && echo "SSH-сервер успешно работает." || echo "Ошибка: SSH-сервер не запущен."

### JavaRush
#!/bin/bash

# Установка SSH-сервера
sudo apt update
sudo apt install -y openssh-server

# Проверка статуса SSH-сервера
sudo systemctl status ssh | grep "Active: active (running)" > /dev/null

if [ $? -eq 0 ]; then
  echo "SSH-сервер активен."
else
  echo "Запуск SSH-сервера..."
  sudo systemctl start ssh
fi

# Перезапуск SSH-сервера
sudo systemctl restart ssh

# Финальная проверка
sudo systemctl status ssh | grep "Active: active (running)" > /dev/null && echo "SSH-сервер успешно работает." || echo "Ошибка: SSH-сервер не запущен."

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Установка SSH-сервера
# sudo apt update
# sudo apt install -y openssh-server
#
# # Проверка статуса SSH-сервера
# sudo systemctl status ssh | grep "Active: active (running)" > /dev/null
#
# if [ $? -eq 0 ]; then
#   echo "SSH-сервер активен."
# else
#   echo "Запуск SSH-сервера..."
#   sudo systemctl start ssh
# fi
#
# # Перезапуск SSH-сервера
# sudo systemctl restart ssh
#
# # Финальная проверка
# sudo systemctl status ssh | grep "Active: active (running)" > /dev/null && echo "SSH-сервер успешно работает." || echo "Ошибка: SSH-сервер не запущен."