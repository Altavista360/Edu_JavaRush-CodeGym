## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Установка SSH-клиента
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task13

### CodeGym
## Task: Installing an SSH client
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task13

### JavaRush
## Условие:
# Установите SSH-клиент на вашей системе. Выведите текущую версию установленного SSH-клиента.

### JavaRush
## Требования:
# • Пользователь должен установить SSH-клиент на своей системе, если он еще не установлен.
# • Пользователь должен определить текущую версию установленного SSH-клиента.
# • Программа или пользователь должны вывести текущую версию SSH-клиента на экран.
# • Требуется использовать соответствующую команду (например, `ssh -V`) для определения версии SSH-клиента.
# • Все действия, связанные с установкой и проверкой версии SSH-клиента, должны проводиться в терминале.

### JavaRush
## Черновик:
# # #!/bin/bash
#
# # Установка SSH-клиента
#
#
# # Проверяем текущую версию установленного SSH-клиента и выводим ее на экран
# echo "Текущая версия SSH-клиента:"

### JavaRush
#!/bin/bash

# Установка SSH-клиента
sudo apt-get update
sudo apt-get install -y openssh-client

# Проверяем текущую версию установленного SSH-клиента и выводим ее на экран
echo "Текущая версия SSH-клиента:"
ssh -V

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Установка SSH-клиента
# sudo apt-get update
# sudo apt-get install -y openssh-client
#
# # Проверяем текущую версию установленного SSH-клиента и выводим ее на экран
# echo "Текущая версия SSH-клиента:"
# ssh -V