## Authors: JavaRush's team, CodeGym's team, Altavista360
## Version: 1.0.0

### JavaRush
## Задача: Проверка текущего режима SELinux
## Ссылка: https://javarush.com/tasks/ru.javarush.system.linux.level05.task09

### CodeGym
## Task: Checking the current SELinux mode
## Link: https://codegym.cc/tasks/en.codegym.system.linux.level05.task09

### JavaRush
## Условие:
# Выполните команду, которая выводит текущий режим работы SELinux (Enforcing, Permissive или Disabled).
# Подсказка: Скрипт должен вывести одно слово, которое обозначает режим.

### JavaRush
## Требования:
# • Скрипт должен использовать команду `getenforce` для получения текущего режима работы SELinux.
# • Скрипт должен выводить исключительно одно слово, обозначающее режим работы SELinux: `Enforcing`, `Permissive` или `Disabled`.
# • Результат выполнения команды `getenforce` должен быть выведен без каких-либо дополнительных данных или текста.
# • Для решения задачи допускается использование только встроенных команд Linux без обращения к внешним библиотекам или инструментам.
# • Команда или скрипт должны работать только на системе, где SELinux установлен и активен; поведение на машинах без SELinux не охватывается задачей.

### JavaRush
## Черновик:
# #!/bin/bash
#
# # Вывод текущего режима работы SELinux

### JavaRush
#!/bin/bash

# Вывод текущего режима работы SELinux
getenforce

### JavaRush
## Правильное решение:
## Author: JavaRush's team
# #!/bin/bash
#
# # Вывод текущего режима работы SELinux
# getenforce