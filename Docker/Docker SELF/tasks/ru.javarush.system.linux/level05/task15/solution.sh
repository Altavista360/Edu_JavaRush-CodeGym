## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Установка прав по умолчанию на директорию
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task15

### CodeGym
## Task: Setting default permissions for a directory
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task15

### JavaRush
## Условие:
# Создайте каталог `acl_test_dir`. Настройте с помощью `setfacl` такие права, чтобы для всех новых файлов в этом каталоге пользователь с именем `user1` автоматически получал права на чтение и запись. Создайте внутри каталога новый файл и убедитесь, что у него установлены указанные права.

### JavaRush
## Требования:
# • Каталог с именем `acl_test_dir` должен быть создан с помощью команды `mkdir`.
# • Команда `setfacl` должна быть использована для установки прав по умолчанию на каталог `acl_test_dir`, чтобы пользователь `user1` автоматически получал права на чтение и запись для всех новых файлов.
# • После настройки ACL необходимо создать новый файл внутри каталога `acl_test_dir`.
# • Созданный файл должен автоматически получить права на чтение и запись для пользователя `user1`, как указано в задаче.
# • Команда `getfacl` должна быть использована для проверки того, что у нового файла права пользователя `user1` соответствуют условиям задачи.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Создание каталога acl_test_dir
#
#
# # Установка прав ACL по умолчанию, чтобы пользователь user1 получал права rw на новые файлы
#
#
# # Создание нового файла test_file.txt внутри каталог
#
#
# # Вывод текущих прав ACL нового файла для проверки

### JavaRush
#!/bin/bash

# Создание каталога acl_test_dir
mkdir acl_test_dir

# Установка прав ACL по умолчанию, чтобы пользователь user1 получал права rw на новые файлы
setfacl -m d:u:user1:rw acl_test_dir

# Создание нового файла test_file.txt внутри каталог
touch acl_test_dir/test_file.txt

# Вывод текущих прав ACL нового файла для проверки
getfacl acl_test_dir/test_file.txt

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Создание каталога acl_test_dir
# mkdir acl_test_dir
#
# # Установка прав ACL по умолчанию, чтобы пользователь user1 получал права rw на новые файлы
# setfacl -m d:u:user1:rw acl_test_dir
#
# # Создание нового файла test_file.txt внутри каталог
# touch acl_test_dir/test_file.txt
#
# # Вывод текущих прав ACL нового файла для проверки
# getfacl acl_test_dir/test_file.txt