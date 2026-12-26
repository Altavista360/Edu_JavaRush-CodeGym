## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Настройка брандмауэра с UFW
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task21

### CodeGym
## Task: Firewall setup with UFW
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task21

### JavaRush
## Условие:
# 1. Проверьте, установлен ли UFW на вашей системе. Если он не установлен, установите его.
# 2. Включите UFW, если он ещё выключен.
# 3. Настройте UFW так, чтобы доступ был разрешён только к SSH (порт 22) и HTTP (порт 80).
# 4. Проверьте статус UFW и убедитесь, что правила настроены корректно. Скрипт должен выводить активное состояние и разрешенные порты.

### JavaRush
## Требования:
# • Скрипт должен проверить, установлен ли UFW на системе. Если UFW отсутствует, скрипт должен установить его.
# • Скрипт должен включить UFW, если он находится в выключенном состоянии.
# • Скрипт должен настроить разрешение входящих соединений только для портов 22 (SSH) и 80 (HTTP).
# • Скрипт должен вывести статус UFW, включая информацию об активности брандмауэра.
# • Скрипт должен отобразить список разрешённых портов и убедиться, что только 22 и 80 порты разрешены к доступу.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Проверка, установлен ли UFW, и установка при отсутствии
# if ! command -v ufw > /dev/null 2>&1; then
#     sudo apt update
#     sudo apt install -y ufw
# fi
#
# # Сброс существующих правил
#
#
# # Запрет всех входящих соединений по умолчанию
#
#
# # Разрешение SSH (порт 22)
#
#
# # Разрешение HTTP (порт 80)
#
#
# # Включение UFW, если он выключен
#
#
# # Вывод статуса UFW и списка разрешённых портов

### JavaRush
#!/bin/bash

# Проверка, установлен ли UFW, и установка при отсутствии
if ! command -v ufw > /dev/null 2>&1; then
    sudo apt update
    sudo apt install -y ufw
fi

# Сброс существующих правил
sudo ufw --force reset

# Запрет всех входящих соединений по умолчанию
sudo ufw default deny incoming

# Разрешение SSH (порт 22)
sudo ufw allow 22

# Разрешение HTTP (порт 80)
sudo ufw allow 80

# Включение UFW, если он выключен
if ! sudo ufw status | grep -q "Status: active"; then
    sudo ufw --force enable
fi

# Вывод статуса UFW и списка разрешённых портов
sudo ufw status verbose

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Проверка, установлен ли UFW, и установка при отсутствии
# if ! command -v ufw > /dev/null 2>&1; then
#     sudo apt update
#     sudo apt install -y ufw
# fi
#
# # Сброс существующих правил
# sudo ufw --force reset
#
# # Запрет всех входящих соединений по умолчанию
# sudo ufw default deny incoming
#
# # Разрешение SSH (порт 22)
# sudo ufw allow 22
#
# # Разрешение HTTP (порт 80)
# sudo ufw allow 80
#
# # Включение UFW, если он выключен
# if ! sudo ufw status | grep -q "Status: active"; then
#     sudo ufw --force enable
# fi
#
# # Вывод статуса UFW и списка разрешённых портов
# sudo ufw status verbose