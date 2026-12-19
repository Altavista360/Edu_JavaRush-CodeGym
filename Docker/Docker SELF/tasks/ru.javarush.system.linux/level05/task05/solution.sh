## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Установка и базовая настройка UFW
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task05

### CodeGym
## Task: Installing and basic configuration of UFW
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task05

### JavaRush
## Условие:
# 1. Установите UFW на вашем сервере.
# 2. Включите UFW.
# 3. Проверьте текущий статус UFW.
# Подсказка: Скрипт должен выводить статус "active" после включения UFW.

### JavaRush
## Требования:
# • Скрипт должен обеспечивать установку UFW на сервер с помощью соответствующей команды пакетного менеджера (например, `apt-get install ufw`).
# • После установки UFW, скрипт должен включить брандмауэр с помощью команды `ufw enable`.
# • Скрипт должен проверить текущий статус UFW с помощью команды `ufw status`.
# • Скрипт должен выводить на экран информацию о статусе UFW, которая подтверждает, что он активен (должен отображаться статус "active").
# • Весь процесс (установка, включение и проверка статуса) должен быть автоматизирован в виде последовательности команд в скрипте.
# • Скрипт должен быть выполнен от имени пользователя с административными правами (например, с использованием `sudo` для выполнения команд).

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Установка UFW с использованием пакетного менеджера
# sudo apt-get update  # Обновляем список пакетов
# sudo apt-get install -y ufw  # Устанавливаем UFW
#
# # Включение UFW
# echo "y" | ???
#
# # Проверка статуса UFW
# ???

### JavaRush
#!/bin/bash

# Установка UFW с использованием пакетного менеджера
sudo apt-get update  # Обновляем список пакетов
sudo apt-get install -y ufw  # Устанавливаем UFW

# Включение UFW
echo "y" | sudo ufw enable

# Проверка статуса UFW
sudo ufw status

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Установка UFW с использованием пакетного менеджера
# sudo apt-get update  # Обновляем список пакетов
# sudo apt-get install -y ufw  # Устанавливаем UFW
#
# # Включение UFW
# echo "y" | sudo ufw enable
#
# # Проверка статуса UFW
# sudo ufw status