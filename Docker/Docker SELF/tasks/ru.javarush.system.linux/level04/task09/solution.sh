## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Проверка доступности сайта с помощью nslookup
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task09

### CodeGym
## Task: Check the availability of a website using nslookup
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task09

### JavaRush
## Условие:
# Используя команду `nslookup`, найдите IP-адрес сайта google.com. Скрипт должен вывести адрес DNS-сервера и IP-адрес, связанный с доменом google.com.

### JavaRush
## Требования:
# • Скрипт должен применять инструмент `nslookup` для выполнения запроса DNS.
# • Скрипт должен найти и отобразить IP-адрес, связанный с доменом google.com.
# • Скрипт должен отобразить адрес DNS-сервера, который отвечает на запрос.
# • Скрипт должен выполнять запрос исключительно к домену google.com.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Выполняем запрос к домену google.com с помощью команды nslookup
# # Результат команды сохраняем в переменную
# ???
#
# # Выводим адрес DNS-сервера
# echo "DNS-сервер:"
# echo "$result" | grep "Server:" | awk '{print $2}'
#
# # Выводим IP-адреса, связанные с доменом google.com
# echo "IP-адреса домена google.com:"
# echo "$result" | grep "Address:" | grep -v "#53" | awk '{print $2}'

### JavaRush
#!/bin/bash

# Выполняем запрос к домену google.com с помощью команды nslookup
# Результат команды сохраняем в переменную
result=$(nslookup google.com)

# Выводим адрес DNS-сервера
echo "DNS-сервер:"
echo "$result" | grep "Server:" | awk '{print $2}'

# Выводим IP-адреса, связанные с доменом google.com
echo "IP-адреса домена google.com:"
echo "$result" | grep "Address:" | grep -v "#53" | awk '{print $2}'

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Выполняем запрос к домену google.com с помощью команды nslookup
# # Результат команды сохраняем в переменную
# result=$(nslookup google.com)
#
# # Выводим адрес DNS-сервера
# echo "DNS-сервер:"
# echo "$result" | grep "Server:" | awk '{print $2}'
#
# # Выводим IP-адреса, связанные с доменом google.com
# echo "IP-адреса домена google.com:"
# echo "$result" | grep "Address:" | grep -v "#53" | awk '{print $2}'