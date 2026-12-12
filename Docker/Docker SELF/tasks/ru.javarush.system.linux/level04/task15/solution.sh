## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Генерация SSH-ключей и настройка аутентификации
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task15

### CodeGym
## Task: Generating SSH keys and setting up authentication
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task15

### JavaRush
## Условие:
# 1. Сгенерируйте SSH-ключи на вашей локальной машине.
# 2. Скопируйте публичный ключ на локальный сервер (используя `ssh-copy-id` или вручную добавив ключ в файл `~/.ssh/authorized_keys`).
# 3. Подключитесь к локальному серверу через SSH без использования пароля.

### JavaRush
## Требования:
# • Пользователь должен сгенерировать пару SSH-ключей (публичный и приватный ключ) с помощью команды `ssh-keygen`.
# • После генерации ключей на локальной машине должен быть создан файл с публичным ключом (обычно `~/.ssh/id_rsa.pub`).
# • Публичный ключ должен быть скопирован на удалённый сервер. Это может быть выполнено с помощью команды `ssh-copy-id` или вручную добавлением ключа в файл `~/.ssh/authorized_keys` на удалённом сервере.
# • Если на удалённом сервере папка `~/.ssh` отсутствует, она должна быть создана с корректными правами доступа.
# • Файл `~/.ssh/authorized_keys` и папка `~/.ssh` на сервере должны иметь корректные права доступа. Например, папка `.ssh` должна иметь права `700`, а файл `authorized_keys` — `600`.
# • После копирования ключа пользователь должен иметь возможность подключиться к серверу через SSH (с использованием приватного ключа) без ввода пароля.
# • При копировании ключа с помощью команды `ssh-copy-id` существующие ключи в файле `authorized_keys` не должны быть удалены.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Указываем переменные для локального пользователя и удалённого сервера
# REMOTE_USER="username"       # Замените 'username' на имя пользователя на сервере
# REMOTE_HOST="192.168.1.1"    # Замените '192.168.1.1' на IP-адрес или хост сервера
#
# # 1. Генерация SSH-ключей на локальной машине
# if [ ! -f ~/.ssh/id_rsa ]; then
#     echo "Генерация SSH-ключей..."
#     ???
#     echo "SSH-ключи созданы."
# else
#     echo "SSH-ключи уже существуют, пропускаем генерацию."
# fi
#
# # 2. Создание папки `.ssh` на сервере, если её нет
# ssh $REMOTE_USER@$REMOTE_HOST "mkdir -p ~/.ssh && chmod 700 ~/.ssh"
#
# # 3. Копирование публичного ключа на сервер
# cat ~/.ssh/id_rsa.pub | ssh $REMOTE_USER@$REMOTE_HOST "cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
#
# # 4. Подключение к серверу для проверки
# ssh -o PasswordAuthentication=no $REMOTE_USER@$REMOTE_HOST "echo 'Подключение без пароля успешно!'"

### JavaRush
#!/bin/bash

# Указываем переменные для локального пользователя и удалённого сервера
REMOTE_USER="username"       # Замените 'username' на имя пользователя на сервере
REMOTE_HOST="192.168.1.1"    # Замените '192.168.1.1' на IP-адрес или хост сервера

# 1. Генерация SSH-ключей на локальной машине
if [ ! -f ~/.ssh/id_rsa ]; then
    echo "Генерация SSH-ключей..."
    ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa -N "" -q
    echo "SSH-ключи созданы."
else
    echo "SSH-ключи уже существуют, пропускаем генерацию."
fi

# 2. Создание папки `.ssh` на сервере, если её нет
ssh $REMOTE_USER@$REMOTE_HOST "mkdir -p ~/.ssh && chmod 700 ~/.ssh"

# 3. Копирование публичного ключа на сервер
cat ~/.ssh/id_rsa.pub | ssh $REMOTE_USER@$REMOTE_HOST "cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"

# 4. Подключение к серверу для проверки
ssh -o PasswordAuthentication=no $REMOTE_USER@$REMOTE_HOST "echo 'Подключение без пароля успешно!'"

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Указываем переменные для локального пользователя и удалённого сервера
# REMOTE_USER="username"       # Замените 'username' на имя пользователя на сервере
# REMOTE_HOST="192.168.1.1"    # Замените '192.168.1.1' на IP-адрес или хост сервера
#
# # 1. Генерация SSH-ключей на локальной машине
# if [ ! -f ~/.ssh/id_rsa ]; then
#     echo "Генерация SSH-ключей..."
#     ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa -N "" -q
#     echo "SSH-ключи созданы."
# else
#     echo "SSH-ключи уже существуют, пропускаем генерацию."
# fi
#
# # 2. Создание папки `.ssh` на сервере, если её нет
# ssh $REMOTE_USER@$REMOTE_HOST "mkdir -p ~/.ssh && chmod 700 ~/.ssh"
#
# # 3. Копирование публичного ключа на сервер
# cat ~/.ssh/id_rsa.pub | ssh $REMOTE_USER@$REMOTE_HOST "cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
#
# # 4. Подключение к серверу для проверки
# ssh -o PasswordAuthentication=no $REMOTE_USER@$REMOTE_HOST "echo 'Подключение без пароля успешно!'"