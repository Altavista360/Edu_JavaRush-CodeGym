## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Удаление всех ACL прав
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task16

### CodeGym
## Task: Removing all ACL permissions
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task16

### JavaRush
## Условие:
# Создайте файл `acl_reset.txt` и задайте для него индивидуальные права для нескольких пользователей (например, `user1` и `user2`) с помощью команды `setfacl`. Затем удалите все установленные ACL права этим пользователям с помощью команды `setfacl -b`. Проверьте итоговые права файла с помощью команды `getfacl`.

### JavaRush
## Требования:
# • Необходимо создать файл с именем `acl_reset.txt`.
# • Следует настроить индивидуальные права доступа для нескольких пользователей (например, `user1` и `user2`) с помощью команды `setfacl`.
# • Нужно удалить все установленные ACL права с помощью команды `setfacl -b`.
# • После удаления ACL прав необходимо проверить текущие права доступа к файлу с помощью команды `getfacl`.
# • В задаче обязательно использование данных команд для задания, удаления и проверки прав ACL.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Создаем файл acl_reset.txt
#
#
# # Устанавливаем ACL права для пользователей user1 и user2
# # Даем пользователям права на чтение и запись
#
#
# # Удаляем все ACL права для файла acl_reset.txt
#
#
# # Проверяем текущие права файла с помощью команды getfacl

### JavaRush
#!/bin/bash

# Создаем файл acl_reset.txt
touch acl_reset.txt

# Устанавливаем ACL права для пользователей user1 и user2
# Даем пользователям права на чтение и запись
setfacl -m u:user1:rw acl_reset.txt
setfacl -m u:user2:rw acl_reset.txt

# Удаляем все ACL права для файла acl_reset.txt
setfacl -b acl_reset.txt

# Проверяем текущие права файла с помощью команды getfacl
getfacl acl_reset.txt

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Создаем файл acl_reset.txt
# touch acl_reset.txt
#
# # Устанавливаем ACL права для пользователей user1 и user2
# # Даем пользователям права на чтение и запись
# setfacl -m u:user1:rw acl_reset.txt
# setfacl -m u:user2:rw acl_reset.txt
#
# # Удаляем все ACL права для файла acl_reset.txt
# setfacl -b acl_reset.txt
#
# # Проверяем текущие права файла с помощью команды getfacl
# getfacl acl_reset.txt