## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Проверка IPv6-адресов для сайта
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task12

### CodeGym
## Task: Checking IPv6 addresses for a website
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task12

### JavaRush
## Условие:
# Используя команду `dig`, определите AAAA-записи для домена amazon.com. Скрипт должен вывести список IPv6-адресов, связанных с этим доменом.

### JavaRush
## Требования:
# • Скрипт должен использовать команду `dig` для выполнения DNS-запросов.
# • Скрипт должен запрашивать только записи типа AAAA, относящиеся к IPv6-адресам.
# • Скрипт должен производить запрос для домена amazon.com.
# • Скрипт должен извлечь из результата команды только IPv6-адреса.
# • Скрипт должен вывести список IPv6-адресов в формате, удобном для чтения (например, каждую запись на новой строке).

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Получение AAAA-записей домена amazon.com с использованием команды dig
# # Используем команду dig с опцией +short, чтобы получить только записи IPv6 (AAAA)
# ipv6_addresses=$( ??? )
#
# # Проверка, есть ли найденные записи
# if [ -z "$ipv6_addresses" ]; then
#   echo "IPv6-адреса для домена amazon.com не найдены."
# else
#   # Выводим все найденные IPv6 адреса, каждая запись на новой строке
#   echo "Найденные IPv6-адреса для домена amazon.com:"
#   echo "$ipv6_addresses"
# fi

### JavaRush
#!/bin/bash

# Получение AAAA-записей домена amazon.com с использованием команды dig
# Используем команду dig с опцией +short, чтобы получить только записи IPv6 (AAAA)
ipv6_addresses=$(dig +short AAAA amazon.com)

# Проверка, есть ли найденные записи
if [ -z "$ipv6_addresses" ]; then
  echo "IPv6-адреса для домена amazon.com не найдены."
else
  # Выводим все найденные IPv6 адреса, каждая запись на новой строке
  echo "Найденные IPv6-адреса для домена amazon.com:"
  echo "$ipv6_addresses"
fi

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Получение AAAA-записей домена amazon.com с использованием команды dig
# # Используем команду dig с опцией +short, чтобы получить только записи IPv6 (AAAA)
# ipv6_addresses=$(dig +short AAAA amazon.com)
#
# # Проверка, есть ли найденные записи
# if [ -z "$ipv6_addresses" ]; then
#   echo "IPv6-адреса для домена amazon.com не найдены."
# else
#   # Выводим все найденные IPv6 адреса, каждая запись на новой строке
#   echo "Найденные IPv6-адреса для домена amazon.com:"
#   echo "$ipv6_addresses"
# fi