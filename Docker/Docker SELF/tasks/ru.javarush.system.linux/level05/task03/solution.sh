## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Настройка ограниченного доступа
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task03

### CodeGym
## Task: Setting up restricted access
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task03

### JavaRush
## Условие:
# Настройка ограниченного доступа
# 1. Создайте группу `developers`.
# 2. Добавьте двух пользователей `dev1` и `dev2` в эту группу.
# 3. Создайте директорию `/shared_folder` и назначьте ей владельца-группу `developers`.
# 4. Настройте права доступа таким образом, чтобы только члены группы `developers` могли читать, записывать и выполнять файлы в этой директории.

### JavaRush
## Требования:
# • Скрипт должен создавать группу с именем `developers`.
# • Скрипт должен создавать двух пользователей: `dev1` и `dev2`.
# • Скрипт должен добавлять пользователей `dev1` и `dev2` в группу `developers`.
# • Скрипт должен создавать директорию `/shared_folder`.
# • Скрипт должен установить владельцем группы директории `/shared_folder` группу `developers`.
# • Скрипт должен настроить права доступа к директории `/shared_folder` таким образом, чтобы только члены группы `developers` могли читать, записывать и выполнять файлы в этой директории.

### JavaRush
## Черновик:
# # #!/bin/bash
#
# # Создаем группу developers
#
#
# # Создаем пользователей dev1 и dev2
#
#
#
# # Создаем директорию /shared_folder
#
#
# # Назначаем владельцев директории /shared_folder: группа — developers,
# # а у пользователя-владельца не должно быть доступа в обход группы
#
#
# # Настраиваем права доступа к директории /shared_folder:
# # читать, записывать и выполнять может только группа developers

### JavaRush
#!/bin/bash

# Создаем группу developers
groupadd developers

# Создаем пользователей dev1 и dev2
useradd -m -G developers dev1
useradd -m -G developers dev2

# Создаем директорию /shared_folder
mkdir -p /shared_folder

# Назначаем владельцев директории /shared_folder: группа — developers,
# а у пользователя-владельца не должно быть доступа в обход группы.
# Пользователем-владельцем явно ставим root: если каталог уже был и принадлежал
# кому-то вне группы, прежний владелец не сохранит к нему доступ
chown root:developers /shared_folder

# Настраиваем права доступа к директории /shared_folder:
# читать, записывать и выполнять может только группа developers.
# 070 — у владельца-пользователя и у остальных прав нет, у группы rwx
chmod 070 /shared_folder

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Создаем группу developers
# groupadd developers
#
# # Создаем пользователей dev1 и dev2
# useradd -m -G developers dev1
# useradd -m -G developers dev2
#
# # Создаем директорию /shared_folder
# mkdir -p /shared_folder
#
# # Назначаем владельцев директории /shared_folder: группа — developers,
# # а у пользователя-владельца не должно быть доступа в обход группы.
# # Пользователем-владельцем явно ставим root: если каталог уже был и принадлежал
# # кому-то вне группы, прежний владелец не сохранит к нему доступ
# chown root:developers /shared_folder
#
# # Настраиваем права доступа к директории /shared_folder:
# # читать, записывать и выполнять может только группа developers.
# # 070 — у владельца-пользователя и у остальных прав нет, у группы rwx
# chmod 070 /shared_folder