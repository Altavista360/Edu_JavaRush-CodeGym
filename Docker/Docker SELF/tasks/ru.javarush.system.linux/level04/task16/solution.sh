## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Настройка файла SSH-конфигурации
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level04.task16

### CodeGym
## Task: Configuring the SSH configuration file
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level04.task16

### JavaRush
## Условие:
# 1. В файле `~/.ssh/config` настройте конфигурацию для локального сервера:
# - Укажите имя хоста как `mylocalserver`.
# - Укажите `HostName` как `localhost`.
# - Укажите имя пользователя.
# - Укажите путь к сгенерированному приватному ключу.
# 2. Подключитесь к локальному серверу, используя имя хоста `mylocalserver`, вместо ввода полного адреса.

### JavaRush
## Требования:
# • Файл `~/.ssh/config` должен быть создан, если он отсутствует.
# • В файл конфигурации необходимо добавить запись для `Host` с названием `mylocalserver`.
# • Значение `HostName` должно быть установлено в `localhost`.
# • Необходимо настроить параметр `User` для указания имени пользователя.
# • Параметр `IdentityFile` должен содержать путь к сгенерированному приватному ключу.
# • Файл `~/.ssh/config` должен быть правильно настроен для обеспечения успешного подключения к серверу.
# • После настройки конфигурации подключение к серверу должно быть выполнено с использованием команды `ssh mylocalserver` вместо указания полного адреса.
# • Файл `~/.ssh/config` должен иметь правильные права доступа, обычно это `600` (только для чтения и записи владельцем).

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Создание конфигурации для локального сервера в файле ~/.ssh/config
# CONFIG_FILE="$HOME/.ssh/config"
# HOST_ALIAS="mylocalserver"
# HOST_NAME="localhost"
# USER_NAME=$(whoami)
# # KEY_PATH="$HOME/.ssh/id_rsa"
#
# # Каталог ~/.ssh может отсутствовать — создаём его с правами 700
# mkdir -p "$HOME/.ssh"
# chmod 700 "$HOME/.ssh"
#
# # Приватный ключ сгенерирован в предыдущей задаче — проверяем, что он на месте
# if [ ! -f "$KEY_PATH" ]; then
#   echo "Приватный ключ $KEY_PATH не найден. Сначала сгенерируйте ключи: ssh-keygen -t rsa"
#   exit 1
# fi
#
# # Проверка существования файла конфигурации и создание, если отсутствует
# if [ ! -f "$CONFIG_FILE" ]; then
#   touch "$CONFIG_FILE"
# fi
#
# # Права доступа: 600 и для нового, и для уже существующего файла,
# # иначе ssh откажется читать конфигурацию
# chmod ??? "$CONFIG_FILE"
#
# # Добавление конфигурации для локального сервера
# echo "Настройка конфигурации SSH..."
# {
#   echo "Host $???"
#   echo "    HostName $???"
#   echo "    User $???"
#   echo "    IdentityFile $???"
# } >> "$CONFIG_FILE"
#
# # Проверка итоговых прав доступа
# ls -l "$CONFIG_FILE"
#
# # Подключение к серверу с использованием нового имени хоста
# echo "Подключение к $HOST_ALIAS..."
# if ssh "$HOST_ALIAS"; then
#   echo "Подключение к $HOST_ALIAS выполнено успешно"
# else
#   echo "Не удалось подключиться к $HOST_ALIAS (код возврата $?)"
#   exit 1
# fi

### JavaRush
#!/bin/bash

# Создание конфигурации для локального сервера в файле ~/.ssh/config
CONFIG_FILE="$HOME/.ssh/config"
HOST_ALIAS="mylocalserver"
HOST_NAME="localhost"
USER_NAME=$(whoami)
KEY_PATH="$HOME/.ssh/id_rsa"

# Каталог ~/.ssh может отсутствовать — создаём его с правами 700
mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"

# Приватный ключ сгенерирован в предыдущей задаче — проверяем, что он на месте
if [ ! -f "$KEY_PATH" ]; then
  echo "Приватный ключ $KEY_PATH не найден. Сначала сгенерируйте ключи: ssh-keygen -t rsa"
  exit 1
fi

# Проверка существования файла конфигурации и создание, если отсутствует
if [ ! -f "$CONFIG_FILE" ]; then
  touch "$CONFIG_FILE"
fi

# Права доступа: 600 и для нового, и для уже существующего файла,
# иначе ssh откажется читать конфигурацию
chmod 600 "$CONFIG_FILE"

# Добавление конфигурации для локального сервера
echo "Настройка конфигурации SSH..."
{
  echo "Host $HOST_ALIAS"
  echo "    HostName $HOST_NAME"
  echo "    User $USER_NAME"
  echo "    IdentityFile $KEY_PATH"
} >> "$CONFIG_FILE"

# Проверка итоговых прав доступа
ls -l "$CONFIG_FILE"

# Подключение к серверу с использованием нового имени хоста
echo "Подключение к $HOST_ALIAS..."
if ssh "$HOST_ALIAS"; then
  echo "Подключение к $HOST_ALIAS выполнено успешно"
else
  echo "Не удалось подключиться к $HOST_ALIAS (код возврата $?)"
  exit 1
fi

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Создание конфигурации для локального сервера в файле ~/.ssh/config
# CONFIG_FILE="$HOME/.ssh/config"
# HOST_ALIAS="mylocalserver"
# HOST_NAME="localhost"
# USER_NAME=$(whoami)
# KEY_PATH="$HOME/.ssh/id_rsa"
#
# # Каталог ~/.ssh может отсутствовать — создаём его с правами 700
# mkdir -p "$HOME/.ssh"
# chmod 700 "$HOME/.ssh"
#
# # Приватный ключ сгенерирован в предыдущей задаче — проверяем, что он на месте
# if [ ! -f "$KEY_PATH" ]; then
#   echo "Приватный ключ $KEY_PATH не найден. Сначала сгенерируйте ключи: ssh-keygen -t rsa"
#   exit 1
# fi
#
# # Проверка существования файла конфигурации и создание, если отсутствует
# if [ ! -f "$CONFIG_FILE" ]; then
#   touch "$CONFIG_FILE"
# fi
#
# # Права доступа: 600 и для нового, и для уже существующего файла,
# # иначе ssh откажется читать конфигурацию
# chmod 600 "$CONFIG_FILE"
#
# # Добавление конфигурации для локального сервера
# echo "Настройка конфигурации SSH..."
# {
#   echo "Host $HOST_ALIAS"
#   echo "    HostName $HOST_NAME"
#   echo "    User $USER_NAME"
#   echo "    IdentityFile $KEY_PATH"
# } >> "$CONFIG_FILE"
#
# # Проверка итоговых прав доступа
# ls -l "$CONFIG_FILE"
#
# # Подключение к серверу с использованием нового имени хоста
# echo "Подключение к $HOST_ALIAS..."
# if ssh "$HOST_ALIAS"; then
#   echo "Подключение к $HOST_ALIAS выполнено успешно"
# else
#   echo "Не удалось подключиться к $HOST_ALIAS (код возврата $?)"
#   exit 1
# fi