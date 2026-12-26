## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Работа с SELinux и контекстами файлов
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task23

### CodeGym
## Task: Working with SELinux and file contexts
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task23

### JavaRush
## Условие:
# 1. Проверьте контекст безопасности каталога `/var/www/html` с помощью команды `ls -Z /var/www/html`.
# 2. Контекст должен быть установлен как `httpd_sys_content_t`. Если это не так, измените контекст с помощью команды `chcon -t httpd_sys_content_t /var/www/html`.
# 3. Проверьте, что контекст был изменён успешно. Вывод команды должен соответствовать настройке `httpd_sys_content_t`.

### JavaRush
## Требования:
# • Задача должна включать проверку контекста безопасности каталога `/var/www/html` с использованием команды `ls -Z`.
# • Команда `ls -Z` должна отобразить текущий контекст безопасности каталога `/var/www/html`.
# • Если текущий контекст отличается от `httpd_sys_content_t`, задача должна предусмотреть использование команды `chcon -t httpd_sys_content_t` для его изменения.
# • Команда `chcon` должна использовать параметр `-t` для указания нужного типа контекста `httpd_sys_content_t`.
# • После изменения контекста необходимо выполнить повторную проверку с помощью команды `ls -Z /var/www/html`, чтобы убедиться, что изменения применены.
# • Вывод команды `ls -Z` должен подтвердить, что контекст безопасности был успешно изменён на `httpd_sys_content_t`.
# • Задача предполагает, что SELinux активирован, и заданные команды выполняются в этой системе.
# • В задаче должны быть соблюдены правильный порядок действий: проверка текущего контекста, изменение (при необходимости), повторная проверка.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Проверка текущего контекста безопасности каталога /var/www/html.
# # Флаг -d показывает сам каталог: без него ls -Z выводит контексты файлов внутри него
# echo "Проверяем текущий контекст безопасности каталога /var/www/html"
# ???
#
# # Для сравнения берём тип контекста самого каталога. В выводе ls -Zd контекст стоит
# # первым полем и имеет вид пользователь:роль:тип:уровень,
# # например system_u:object_r:httpd_sys_content_t:s0 — тип в нём третья часть
# current_context=$(??? | awk '{split($1, ctx, ":"); print ctx[3]}')
#
# # Ожидаемый контекст безопасности
# expected_context="httpd_sys_content_t"
#
# # Сравниваем текущий контекст с ожидаемым
# if [ "$current_context" != "$expected_context" ]; then
#     echo "Контекст отличается от ожидаемого, текущий: $current_context. Изменяем контекст на $expected_context."
#
#     # Изменение контекста безопасности на httpd_sys_content_t
#     chcon -t $expected_context ???
#
#     # Повторная проверка, чтобы убедиться, что контекст был успешно изменен
#     # и сверка результата с ожидаемым контекстом
#     echo "Контекст изменён. Повторная проверка:"
#     ???
# else
#     echo "Контекст соответствует ожидаемому: $expected_context."
# fi
#
# # Итоговая сверка выполняется всегда: скрипт должен сам сказать, совпал ли контекст
# final_context=$(??? | awk '{split($1, ctx, ":"); print ctx[3]}')
# if [ "$final_context" = "$expected_context" ]; then
#
# else
#
# fi

### JavaRush
#!/bin/bash

# Проверка текущего контекста безопасности каталога /var/www/html.
# Флаг -d показывает сам каталог: без него ls -Z выводит контексты файлов внутри него
echo "Проверяем текущий контекст безопасности каталога /var/www/html"
ls -Zd /var/www/html

# Для сравнения берём тип контекста самого каталога. В выводе ls -Zd контекст стоит
# первым полем и имеет вид пользователь:роль:тип:уровень,
# например system_u:object_r:httpd_sys_content_t:s0 — тип в нём третья часть
current_context=$(ls -Zd /var/www/html | awk '{split($1, ctx, ":"); print ctx[3]}')

# Ожидаемый контекст безопасности
expected_context="httpd_sys_content_t"

# Сравниваем текущий контекст с ожидаемым
if [ "$current_context" != "$expected_context" ]; then
    echo "Контекст отличается от ожидаемого, текущий: $current_context. Изменяем контекст на $expected_context."

    # Изменение контекста безопасности на httpd_sys_content_t
    chcon -t $expected_context /var/www/html

    # Повторная проверка, чтобы убедиться, что контекст был успешно изменен
    echo "Контекст изменён. Повторная проверка:"
    ls -Zd /var/www/html
else
    echo "Контекст соответствует ожидаемому: $expected_context."
fi

# Итоговая сверка выполняется всегда: одного вывода на экран мало, скрипт сам говорит,
# совпал контекст с ожидаемым или нет
final_context=$(ls -Zd /var/www/html | awk '{split($1, ctx, ":"); print ctx[3]}')
if [ "$final_context" = "$expected_context" ]; then
    echo "Проверка пройдена: контекст $final_context соответствует $expected_context."
else
    echo "Проверка не пройдена: контекст $final_context, ожидался $expected_context." >&2
    exit 1
fi

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Проверка текущего контекста безопасности каталога /var/www/html.
# # Флаг -d показывает сам каталог: без него ls -Z выводит контексты файлов внутри него
# echo "Проверяем текущий контекст безопасности каталога /var/www/html"
# ls -Zd /var/www/html
#
# # Для сравнения берём тип контекста самого каталога. В выводе ls -Zd контекст стоит
# # первым полем и имеет вид пользователь:роль:тип:уровень,
# # например system_u:object_r:httpd_sys_content_t:s0 — тип в нём третья часть
# current_context=$(ls -Zd /var/www/html | awk '{split($1, ctx, ":"); print ctx[3]}')
#
# # Ожидаемый контекст безопасности
# expected_context="httpd_sys_content_t"
#
# # Сравниваем текущий контекст с ожидаемым
# if [ "$current_context" != "$expected_context" ]; then
#     echo "Контекст отличается от ожидаемого, текущий: $current_context. Изменяем контекст на $expected_context."
#
#     # Изменение контекста безопасности на httpd_sys_content_t
#     chcon -t $expected_context /var/www/html
#
#     # Повторная проверка, чтобы убедиться, что контекст был успешно изменен
#     echo "Контекст изменён. Повторная проверка:"
#     ls -Zd /var/www/html
# else
#     echo "Контекст соответствует ожидаемому: $expected_context."
# fi
#
# # Итоговая сверка выполняется всегда: одного вывода на экран мало, скрипт сам говорит,
# # совпал контекст с ожидаемым или нет
# final_context=$(ls -Zd /var/www/html | awk '{split($1, ctx, ":"); print ctx[3]}')
# if [ "$final_context" = "$expected_context" ]; then
#     echo "Проверка пройдена: контекст $final_context соответствует $expected_context."
# else
#     echo "Проверка не пройдена: контекст $final_context, ожидался $expected_context." >&2
#     exit 1
# fi