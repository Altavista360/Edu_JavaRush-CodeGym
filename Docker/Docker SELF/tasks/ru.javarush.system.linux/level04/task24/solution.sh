## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Настройка доступа по ключам и проверка
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task24

### CodeGym
## Task: Setting up key-based access and verification
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task24

### JavaRush
## Условие:
# 1. Сгенерируйте SSH-ключи на клиентской машине командой `ssh-keygen`.
# 2. Скопируйте публичный ключ на сервер с помощью `ssh-copy-id your_username@127.0.0.1`.
# 3. Настройте сервер SSH на использование ключевой аутентификации, запретив аутентификацию по паролю, изменив параметр `PasswordAuthentication` на `no` в `/etc/ssh/sshd_config`. Перезапустите SSH-сервер.
# 4. Подключитесь к серверу снова через SSH, но теперь с использованием ключевой аутентификации:
# `ssh your_username@127.0.0.1`.
# Подсказка: Сообщение о доступе к серверу без запроса пароля подтвердит успешную настройку ключевой аутентификации.

### JavaRush
## Требования:
# • Пользователь должен использовать команду `ssh-keygen` для создания пары ключей (открытого и закрытого) на клиентской машине.
# • Пользователь должен использовать команду `ssh-copy-id` для копирования публичного ключа на сервер.
# • В конфигурационном файле `/etc/ssh/sshd_config` на сервере параметр `PasswordAuthentication` должен быть изменён на `no` для отключения аутентификации по паролю.
# • После изменения конфигурации пользователь обязан перезапустить SSH-сервер для применения новых настроек.
# • Пользователь должен повторно подключиться к серверу через SSH, указывая имя пользователя и адрес сервера, используя ключевую аутентификацию.
# • Отсутствие запроса пароля при подключении к серверу через SSH должно быть подтверждением успешной настройки ключевой аутентификации.
# • В задаче используется адрес `127.0.0.1`, который указывает на локальный сервер, поэтому все действия должны быть выполнены в пределах локальной машины.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Переменная для имени пользователя
# USER_NAME="your_username"
#
# # Генерация SSH-ключей
# ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa -N ""
#
# # Копирование публичного SSH-ключа на сервер
# ssh-copy-id $USER_NAME@127.0.0.1
#
# # Настройка sshd_config для отключения аутентификации по паролю
# sudo sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
# sudo sed -i 's/^PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
#
# # Перезапуск SSH-сервера
# ???
#
# # Проверка подключения по ключу
# ???

### JavaRush
#!/bin/bash

# Переменная для имени пользователя
USER_NAME="your_username"

# Генерация SSH-ключей
ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa -N ""

# Копирование публичного SSH-ключа на сервер
ssh-copy-id $USER_NAME@127.0.0.1

# Настройка sshd_config для отключения аутентификации по паролю
sudo sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo sed -i 's/^PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config

# Перезапуск SSH-сервера
sudo systemctl restart ssh

# Проверка подключения по ключу
ssh -o "PasswordAuthentication=no" $USER_NAME@127.0.0.1 echo "Подключение успешно."

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Переменная для имени пользователя
# USER_NAME="your_username"
#
# # Генерация SSH-ключей
# ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa -N ""
#
# # Копирование публичного SSH-ключа на сервер
# ssh-copy-id $USER_NAME@127.0.0.1
#
# # Настройка sshd_config для отключения аутентификации по паролю
# sudo sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
# sudo sed -i 's/^PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
#
# # Перезапуск SSH-сервера
# sudo systemctl restart ssh
#
# # Проверка подключения по ключу
# ssh -o "PasswordAuthentication=no" $USER_NAME@127.0.0.1 echo "Подключение успешно."