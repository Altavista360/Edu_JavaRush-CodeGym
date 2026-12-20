## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Настройка правил безопасности с iptables
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task08

### CodeGym
## Task: Setting up security rules with iptables
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task08

### JavaRush
## Условие:
# Настройка правил безопасности с iptables
# 1. Используя iptables, настройте следующие правила:
# - Разрешите SSH (порт 22).
# - Разрешите входящий веб-трафик (порты 80 и 443).
# - Заблокируйте все остальные входящие соединения.
# 2. Проверьте и выведите текущие правила iptables.
# 3. Сохраните настройки и убедитесь, что они сохранятся при перезагрузке системы.
# Подсказка: Скрипт должен показывать список правил iptables, где порты 22, 80 и 443 разрешены, а остальные подключения заблокированы.

### JavaRush
## Требования:
# • Задача должна быть выполнена с использованием команды iptables для настройки правил безопасности.
# • Скрипт должен настраивать правила, которые позволяют входящий трафик на порты 22 (SSH), 80 (HTTP) и 443 (HTTPS).
# • Все входящие соединения на другие порты должны быть заблокированы.
# • Скрипт должен выводить текущую конфигурацию правил iptables, чтобы показать, что настройка выполнена корректно.
# • Настроенные правила должны быть сохранены таким образом, чтобы они сохранялись после перезагрузки системы.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Очистка существующих правил
# iptables -F
# iptables -X
#
# # Установка политики по умолчанию: блокировать все входящие соединения
# iptables -P INPUT DROP
# iptables -P FORWARD DROP
# iptables -P OUTPUT ACCEPT
#
# # Разрешение входящих соединений для порта SSH (22)
# ???
#
# # Разрешение входящих соединений для порта HTTP (80)
# ???
#
# # Разрешение входящих соединений для порта HTTPS (443)
# ???
#
# # Разрешение входящих соединений от localhost (для корректной работы системы)
# ???
#
# # Разрешение входящих соединений для уже установленных соединений
# ???
#
# # Вывод текущих правил iptables
# iptables -L -v
#
# # Сохранение настроек iptables (для систем с утилитой iptables-persistent)
# iptables-save > /etc/iptables/rules.v4
#
# # Для систем с утилитой iptables-persistent также необходимо сохранять IPv6 правила, если используются
# if [ -f /etc/iptables/rules.v6 ]; then
#     ip6tables-save > /etc/iptables/rules.v6
# fi

### JavaRush
#!/bin/bash

# Очистка существующих правил
iptables -F
iptables -X

# Установка политики по умолчанию: блокировать все входящие соединения
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Разрешение входящих соединений для порта SSH (22)
iptables -A INPUT -p tcp --dport 22 -m state --state NEW,ESTABLISHED -j ACCEPT

# Разрешение входящих соединений для порта HTTP (80)
iptables -A INPUT -p tcp --dport 80 -m state --state NEW,ESTABLISHED -j ACCEPT

# Разрешение входящих соединений для порта HTTPS (443)
iptables -A INPUT -p tcp --dport 443 -m state --state NEW,ESTABLISHED -j ACCEPT

# Разрешение входящих соединений от localhost (для корректной работы системы)
iptables -A INPUT -i lo -j ACCEPT

# Разрешение входящих соединений для уже установленных соединений
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# Вывод текущих правил iptables
iptables -L -v

# Сохранение настроек iptables (для систем с утилитой iptables-persistent)
iptables-save > /etc/iptables/rules.v4

# Для систем с утилитой iptables-persistent также необходимо сохранять IPv6 правила, если используются
if [ -f /etc/iptables/rules.v6 ]; then
    ip6tables-save > /etc/iptables/rules.v6
fi

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Очистка существующих правил
# iptables -F
# iptables -X
#
# # Установка политики по умолчанию: блокировать все входящие соединения
# iptables -P INPUT DROP
# iptables -P FORWARD DROP
# iptables -P OUTPUT ACCEPT
#
# # Разрешение входящих соединений для порта SSH (22)
# iptables -A INPUT -p tcp --dport 22 -m state --state NEW,ESTABLISHED -j ACCEPT
#
# # Разрешение входящих соединений для порта HTTP (80)
# iptables -A INPUT -p tcp --dport 80 -m state --state NEW,ESTABLISHED -j ACCEPT
#
# # Разрешение входящих соединений для порта HTTPS (443)
# iptables -A INPUT -p tcp --dport 443 -m state --state NEW,ESTABLISHED -j ACCEPT
#
# # Разрешение входящих соединений от localhost (для корректной работы системы)
# iptables -A INPUT -i lo -j ACCEPT
#
# # Разрешение входящих соединений для уже установленных соединений
# iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
#
# # Вывод текущих правил iptables
# iptables -L -v
#
# # Сохранение настроек iptables (для систем с утилитой iptables-persistent)
# iptables-save > /etc/iptables/rules.v4
#
# # Для систем с утилитой iptables-persistent также необходимо сохранять IPv6 правила, если используются
# if [ -f /etc/iptables/rules.v6 ]; then
#     ip6tables-save > /etc/iptables/rules.v6
# fi