## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Проверка текущих ACL прав
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task13

### CodeGym
## Task: Checking current ACL permissions
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task13

### JavaRush
## Условие:
# Выберите или создайте любой файл, например `testfile.txt`. Используя команду `getfacl`, выведите список текущих прав доступа для этого файла.

### JavaRush
## Требования:
# • Пользователь должен выбрать существующий файл или создать новый файл, например, с именем `testfile.txt`.
# • Задача должна включать использование команды `getfacl` для получения информации о текущих ACL правах доступа файла.
# • Результатом выполнения команды `getfacl` должно быть отображение списка текущих прав доступа для заданного файла.
# • Команда `getfacl` должна быть выполнена с указанием корректного пути к выбранному или созданному файлу.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Создаем файл testfile.txt, если он не существует
#
#
# # Устанавливаем ACL права по умолчанию (необязательно, если файл создан только что)
#
#
# # Выводим текущие ACL права файла testfile.txt

### JavaRush
#!/bin/bash

# Создаем файл testfile.txt, если он не существует
touch testfile.txt

# Устанавливаем ACL права по умолчанию (необязательно, если файл создан только что)
setfacl -m u:$(whoami):rw testfile.txt

# Выводим текущие ACL права файла testfile.txt
getfacl testfile.txt

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Создаем файл testfile.txt, если он не существует
# touch testfile.txt
#
# # Устанавливаем ACL права по умолчанию (необязательно, если файл создан только что)
# setfacl -m u:$(whoami):rw testfile.txt
#
# # Выводим текущие ACL права файла testfile.txt
# getfacl testfile.txt