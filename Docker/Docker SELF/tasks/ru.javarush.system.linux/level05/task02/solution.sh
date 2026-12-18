## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Назначение прав и ограничений
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task02

### CodeGym
## Task: Assigning permissions and restrictions
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task02

### JavaRush
## Условие:
# Назначение прав и ограничений
# 1. Создайте нового пользователя с именем `testuser`.
# 2. Назначьте ему пароль длиной не менее 8 символов.
# 3. Создайте файл `secure_file.txt` в домашней директории этого пользователя.
# 4. Установите права доступа таким образом, чтобы только владелец мог читать и записывать в этот файл.

### JavaRush
## Требования:
# • Необходимо создать нового пользователя с именем `testuser` с использованием соответствующей команды.
# • Пароль для пользователя `testuser` должен быть установлен длиной не менее 8 символов.
# • Файл с именем `secure_file.txt` должен быть создан в домашней директории пользователя `testuser`.
# • Для файла `secure_file.txt` необходимо установить такие права доступа, чтобы только его владелец (пользователь `testuser`) мог читать и записывать в этот файл.
# • Для выполнения задачи следует использовать соответствующие команды управления пользователями и правами доступа, такие как `adduser`, `passwd`, `chmod`, и т.д.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Создаем пользователя testuser
#
#
# # Устанавливаем пароль для пользователя testuser длиной не менее 8 символов
#
#
# # Создаем файл secure_file.txt в домашней директории пользователя testuser
#
#
# # Устанавливаем права доступа, чтобы только владелец файла мог читать и записывать его

### JavaRush
#!/bin/bash

# Создаем пользователя testuser
sudo adduser testuser --disabled-password --gecos ""

# Устанавливаем пароль для пользователя testuser длиной не менее 8 символов
echo "testuser:secure123" | sudo chpasswd

# Создаем файл secure_file.txt в домашней директории пользователя testuser
sudo -u testuser touch /home/testuser/secure_file.txt

# Устанавливаем права доступа, чтобы только владелец файла мог читать и записывать его
sudo chmod 600 /home/testuser/secure_file.txt

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Создаем пользователя testuser
# sudo adduser testuser --disabled-password --gecos ""
#
# # Устанавливаем пароль для пользователя testuser длиной не менее 8 символов
# echo "testuser:secure123" | sudo chpasswd
#
# # Создаем файл secure_file.txt в домашней директории пользователя testuser
# sudo -u testuser touch /home/testuser/secure_file.txt
#
# # Устанавливаем права доступа, чтобы только владелец файла мог читать и записывать его
# sudo chmod 600 /home/testuser/secure_file.txt